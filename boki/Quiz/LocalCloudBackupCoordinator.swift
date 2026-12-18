import Foundation
import Combine
import UIKit
import FirebaseAuth
import FirebaseCore
import FirebaseDatabase

@MainActor
final class LocalCloudBackupCoordinator: ObservableObject {
    static let shared = LocalCloudBackupCoordinator()
    static let path = "localSectionBackups"
    static let legacyPath = "localBackupsV1"
    /// Enable only after the owner-only server rules have passed the rollout checks.
    nonisolated static var isEnabled: Bool { Bundle.main.object(forInfoDictionaryKey: "LocalCloudBackupEnabled") as? Bool == true }
    @Published private(set) var messages: [LocalBackupSection: String] = [:]
    @Published private(set) var cloud: [LocalBackupSection: LocalBackupEnvelope] = [:]
    @Published private(set) var isBusy = false
    @Published private(set) var restorePending = false
    @Published private(set) var userID: String?
    private var started = false
    private var connected = false
    private var generation = UUID()
    private var authHandle: AuthStateDidChangeListenerHandle?
    private var connectionHandle: DatabaseHandle?
    private var observations = Set<AnyCancellable>()
    private var worker: Task<Void, Never>?
    private var scheduled: Task<Void, Never>?
    private var blocked = Set<LocalBackupSection>()
    private let disk: LocalBackupDiskStore

    private struct Receipt: Codable { let revision: String; let checksum: String }

    private init() {
        let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        disk = LocalBackupDiskStore(directory: support.appendingPathComponent("BokiQuizCloudRecovery", isDirectory: true))
        disk.validateContent = LocalCloudBackupContent.validate
    }

    /// Before AuthManager, feature stores or views are constructed.
    func prepareColdStart() throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        if let restored = try disk.applyPendingRestore(userID: uid) {
            acknowledge(restored)
        }
    }

    func start() {
        guard !started else { return }
        started = true
        configure(Auth.auth().currentUser?.uid)
        authHandle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            Task { @MainActor in self?.configure(user?.uid) }
        }
        guard Self.isEnabled else { return }
        // Private Firestore backup connectivity is independent of the legacy RTDB.
        connected = true
        schedule()
        NotificationCenter.default.publisher(for: UserDefaults.didChangeNotification)
            .merge(with: NotificationCenter.default.publisher(for: Notification.Name("boki.localBackupChanged")))
            .sink { [weak self] _ in Task { @MainActor in self?.schedule() } }.store(in: &observations)
        NotificationCenter.default.publisher(for: OtomoWeekExperiment.didSave)
            .sink { [weak self] note in
                guard let owner = note.object as? String else { return }
                Task { @MainActor in guard self?.userID == owner else { return }; self?.schedule() }
            }.store(in: &observations)
        NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)
            .merge(with: NotificationCenter.default.publisher(for: UIApplication.didEnterBackgroundNotification))
            .sink { [weak self] _ in Task { @MainActor in self?.schedule(immediate: true) } }.store(in: &observations)
        // Also catches defaults updates from wrappers that do not post notifications.
        Timer.publish(every: 30, on: .main, in: .common).autoconnect()
            .sink { [weak self] _ in
                guard UIApplication.shared.applicationState == .active else { return }
                self?.schedule(immediate: true)
            }.store(in: &observations)
    }

    private func configure(_ uid: String?) {
        guard uid == Auth.auth().currentUser?.uid else { return }
        guard uid != userID else { return }
        generation = UUID()
        worker?.cancel(); worker = nil
        scheduled?.cancel(); scheduled = nil
        userID = uid; cloud = [:]; messages = [:]; blocked = []; isBusy = false
        restorePending = uid.map { disk.hasPendingRestore(userID: $0) } ?? false
        GlossaryBookmarkStore.shared.configure(userID: uid)
        schedule()
    }

    private func active(_ uid: String, _ request: UUID) -> Bool {
        uid == userID && uid == Auth.auth().currentUser?.uid && generation == request && !Task.isCancelled
    }
    private func receiptKey(_ uid: String, _ section: LocalBackupSection) -> String {
        "localBackupReceipt.v1.\(uid).\(section.rawValue)"
    }
    private func receipt(_ uid: String, _ section: LocalBackupSection) -> Receipt? {
        disk.defaults.data(forKey: receiptKey(uid, section)).flatMap { try? JSONDecoder().decode(Receipt.self, from: $0) }
    }
    private func acknowledge(_ envelope: LocalBackupEnvelope) {
        let value = Receipt(revision: envelope.revision, checksum: envelope.checksum)
        if let data = try? JSONEncoder().encode(value) {
            disk.defaults.set(data, forKey: receiptKey(envelope.userID, envelope.section))
        }
    }

    private func schedule(immediate: Bool = false) {
        guard Self.isEnabled, started, connected, let userID, !restorePending,
              !disk.defaults.bool(forKey: "localBackup.disabled.v1.\(userID)") else { return }
        // Coalesce without indefinitely postponing a frequently changing adventure.
        guard scheduled == nil else { return }
        scheduled = Task { [weak self] in
            if !immediate { try? await Task.sleep(nanoseconds: 10_000_000_000) }
            guard !Task.isCancelled, let self else { return }
            self.scheduled = nil
            self.saveChanges()
        }
    }

    func saveChanges() {
        guard Self.isEnabled, connected, let uid = userID, !restorePending, worker == nil, !isBusy,
              !disk.defaults.bool(forKey: "localBackup.disabled.v1.\(uid)") else { return }
        let request = generation
        isBusy = true
        worker = Task { [weak self] in
            guard let self else { return }
            defer {
                if self.generation == request { self.worker = nil; self.isBusy = false }
            }
            for section in LocalBackupSection.allCases where !self.blocked.contains(section) {
                guard self.active(uid, request), self.connected else { return }
                do {
                    guard let local = try self.disk.capture(section: section, userID: uid) else { continue }
                    let receipt = self.receipt(uid, section)
                    if receipt?.checksum == local.digest { continue }
                    // Do not send anything until a durable copy of the original exists.
                    try self.disk.preserve(local, section: section, userID: uid, name: "before-migration")
                    let proposed = try LocalBackupEnvelope(userID: uid, section: section, payload: local)
                    let saved = try await Self.upload(proposed, expected: receipt?.revision)
                    guard self.active(uid, request) else { return }
                    self.acknowledge(saved)
                    self.cloud[section] = saved
                    self.messages[section] = "クラウドに保存済み"
                } catch {
                    guard self.active(uid, request) else { return }
                    self.messages[section] = error.localizedDescription
                    // Only conflicts/invalid content need user action. Network errors retry on the next pass.
                    if let error = error as? LocalBackupError {
                        switch error { case .conflict, .invalid, .tooLarge: self.blocked.insert(section); default: break }
                    }
                }
            }
        }
    }

    private static func legacyEnvelope(owner: String, section: LocalBackupSection) async throws -> LocalBackupEnvelope? {
        guard Auth.auth().currentUser?.uid == owner, !Task.isCancelled else { throw LocalBackupError.accountChanged }
        let snapshot = try await Database.database().reference().child(legacyPath).child(owner).child(section.rawValue).getData()
        guard Auth.auth().currentUser?.uid == owner, !Task.isCancelled else { throw LocalBackupError.accountChanged }
        return try LocalBackupEnvelope.decode(snapshot.value, userID: owner, section: section)
    }
    private static func upload(_ proposed: LocalBackupEnvelope, expected: String?) async throws -> LocalBackupEnvelope {
        try await LocalBackupREST.upload(proposed, expected: expected) {
            try await legacyEnvelope(owner: proposed.userID, section: proposed.section)
        }
    }

    /// Read only on demand; ordinary play downloads no backup on every frame/answer.
    func refresh() async {
        guard Self.isEnabled, let uid = userID, !isBusy else { return }
        let request = generation
        isBusy = true
        defer { if generation == request { isBusy = false } }
        for section in LocalBackupSection.allCases {
            guard active(uid, request) else { return }
            do {
                let remote = try await LocalBackupREST.fetch(owner: uid, section: section) {
                    try await Self.legacyEnvelope(owner: uid, section: section)
                }
                guard active(uid, request) else { return }
                let value = remote.envelope
                if let value { try disk.validateContent(value.payload, section) }
                cloud[section] = value
                messages[section] = value == nil ? "クラウド保存はまだありません" : "クラウドの保存を確認しました"
            } catch {
                guard active(uid, request) else { return }
                cloud[section] = nil
                messages[section] = "確認できませんでした。\(error.localizedDescription)"
            }
        }
    }

    func stageRestore(_ envelope: LocalBackupEnvelope) throws {
        guard Self.isEnabled, let uid = userID, uid == Auth.auth().currentUser?.uid, uid == envelope.userID,
              !isBusy else { throw LocalBackupError.accountChanged }
        // Execution queues belong to the original installation; do not replay them on another device.
        guard LearningStatsOutbox.pending(userID: uid).isEmpty,
              !AuthManager.shared.hasPendingProgressionRewards(userID: uid) else { throw LocalBackupError.pendingWork }
        try disk.stageRestore(envelope, userID: uid)
        restorePending = true
        scheduled?.cancel(); scheduled = nil
    }

    func saveLocalReplacing(_ reviewed: LocalBackupEnvelope) async throws {
        guard Self.isEnabled, let uid = userID, uid == Auth.auth().currentUser?.uid, uid == reviewed.userID,
              !isBusy, !restorePending else { throw LocalBackupError.accountChanged }
        let request = generation
        isBusy = true
        defer { if generation == request { isBusy = false } }
        guard let local = try disk.capture(section: reviewed.section, userID: uid) else { throw LocalBackupError.invalid }
        // Preserve the reviewed remote copy as well as the original local copy.
        try disk.preserve(reviewed.payload, section: reviewed.section, userID: uid, name: "cloud-before-replace-\(UUID().uuidString)")
        let proposed = try LocalBackupEnvelope(userID: uid, section: reviewed.section, payload: local)
        let saved = try await Self.upload(proposed, expected: reviewed.revision)
        guard active(uid, request) else { throw LocalBackupError.accountChanged }
        acknowledge(saved)
        cloud[reviewed.section] = saved
        messages[reviewed.section] = "クラウドに保存済み"
        blocked.remove(reviewed.section)
    }

    func cancelPendingRestore() throws {
        guard let uid = Auth.auth().currentUser?.uid else { throw LocalBackupError.accountChanged }
        try disk.cancelPendingRestore(userID: uid)
        restorePending = false
        schedule()
    }

    func assignLegacyGlossary(expectedUserID: String) throws {
        guard let uid = userID, uid == expectedUserID, uid == Auth.auth().currentUser?.uid else { throw LocalBackupError.accountChanged }
        GlossaryBookmarkStore.shared.assignLegacyBookmarks(userID: uid)
        schedule()
    }

    func pauseForAccountDeletion(userID: String) {
        disk.defaults.set(true, forKey: "localBackup.disabled.v1.\(userID)")
        generation = UUID()
        worker?.cancel(); worker = nil
        scheduled?.cancel(); scheduled = nil
        isBusy = false
    }

    func accountDeleted(userID: String) throws {
        pauseForAccountDeletion(userID: userID)
        try disk.removeAccount(userID: userID)
        OtomoWeekExperiment.shared.removeAccount(userID: userID)
        if self.userID == userID {
            generation = UUID(); self.userID = nil
            cloud = [:]; messages = [:]; blocked = []; restorePending = false
        }
    }

    func accountDeletionFailed(userID: String) {
        disk.defaults.removeObject(forKey: "localBackup.disabled.v1.\(userID)")
        schedule()
    }
}

enum LocalBackupREST {
    struct Remote {
        let envelope: LocalBackupEnvelope?
        let updateTime: String?
        var fromLegacy = false
    }
    enum Failure: LocalizedError {
        case unavailable
        var errorDescription: String? { "クラウドの記録を確認できませんでした。通信状態を確認して、もう一度お試しください。" }
    }
    static func name(project: String, owner: String, section: LocalBackupSection) -> String {
        "projects/\(project)/databases/(default)/documents/localSectionBackups/\(owner)/sections/\(section.rawValue)"
    }
    static func fields(_ envelope: LocalBackupEnvelope) -> [String: Any] {
        let values = envelope.remoteValue
        var result: [String: Any] = [:]
        for key in ["userID", "section", "revision", "encoding", "payload", "checksum"] { result[key] = ["stringValue": values[key]!] }
        result["schema"] = ["integerValue": String(envelope.schema)]
        result["savedAt"] = ["doubleValue": envelope.savedAt]
        return result
    }
    static func decode(_ document: [String: Any], owner: String, section: LocalBackupSection) throws -> Remote {
        guard let values = document["fields"] as? [String: [String: Any]],
              Set(values.keys) == Set(["userID", "section", "revision", "encoding", "payload", "checksum", "schema", "savedAt"]),
              let schemaText = values["schema"]?["integerValue"] as? String, let schema = Int(schemaText),
              let savedAt = (values["savedAt"]?["doubleValue"] as? NSNumber)?.doubleValue,
              let updateTime = document["updateTime"] as? String, !updateTime.isEmpty else { throw LocalBackupError.invalid }
        var plain: [String: Any] = ["schema": schema, "savedAt": savedAt]
        for key in ["userID", "section", "revision", "encoding", "payload", "checksum"] {
            guard let value = values[key]?["stringValue"] as? String else { throw LocalBackupError.invalid }
            plain[key] = value
        }
        guard let envelope = try LocalBackupEnvelope.decode(plain, userID: owner, section: section) else { throw LocalBackupError.invalid }
        return Remote(envelope: envelope, updateTime: updateTime)
    }
    static func write(project: String, proposed: LocalBackupEnvelope, remote: Remote) -> [String: Any] {
        let precondition: [String: Any] = remote.updateTime.map { ["updateTime": $0] } ?? ["exists": false]
        return ["update": ["name": name(project: project, owner: proposed.userID, section: proposed.section), "fields": fields(proposed)],
                "currentDocument": precondition]
    }
    enum AccountCleanupFailure: LocalizedError {
        case unavailable
        var errorDescription: String? { "現在アカウントを削除できません。しばらくしてから、もう一度お試しください。" }
    }
    static func accountCleanupReleaseName(project: String) -> String {
        "projects/\(project)/databases/(default)/documents/questAccountCleanupRelease/current"
    }
    static func isAccountCleanupReady(status: Int, value: [String: Any], project: String) -> Bool {
        guard status == 200, value["name"] as? String == accountCleanupReleaseName(project: project),
              let fields = value["fields"] as? [String: [String: Any]],
              fields["active"]?["booleanValue"] as? Bool == true,
              fields["protocolVersion"]?["integerValue"] as? String == "1" else { return false }
        return true
    }
    static func ensureAccountCleanupReady(owner: String,
                                         send: (URLRequest) async throws -> (Data, URLResponse) = { try await URLSession.shared.data(for: $0) }) async throws {
        do {
            let project = try project()
            let (status, value) = try await request(owner: owner, path: accountCleanupReleaseName(project: project), method: "GET", send: send)
            guard isAccountCleanupReady(status: status, value: value, project: project) else { throw AccountCleanupFailure.unavailable }
        } catch { throw AccountCleanupFailure.unavailable }
    }
    private static func project() throws -> String {
        guard let project = FirebaseApp.app()?.options.projectID, !project.isEmpty else { throw Failure.unavailable }
        return project
    }
    static func request(owner: String, path: String, method: String, body: [String: Any]? = nil,
                        send: (URLRequest) async throws -> (Data, URLResponse) = { try await URLSession.shared.data(for: $0) }) async throws -> (Int, [String: Any]) {
        guard let user = Auth.auth().currentUser, user.uid == owner else { throw LocalBackupError.accountChanged }
        let token = try await user.getIDToken()
        guard Auth.auth().currentUser?.uid == owner, !Task.isCancelled else { throw LocalBackupError.accountChanged }
        var components = URLComponents(); components.scheme = "https"; components.host = "firestore.googleapis.com"; components.path = "/v1/" + path
        guard let url = components.url else { throw Failure.unavailable }
        var request = URLRequest(url: url, timeoutInterval: 30); request.httpMethod = method
        request.setValue("Bearer " + token, forHTTPHeaderField: "Authorization")
        if let body {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try JSONSerialization.data(withJSONObject: body)
        }
        let (data, response) = try await send(request)
        guard Auth.auth().currentUser?.uid == owner, !Task.isCancelled else { throw LocalBackupError.accountChanged }
        guard let response = response as? HTTPURLResponse,
              let value = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else { throw Failure.unavailable }
        let errorStatus = (value["error"] as? [String: Any])?["status"] as? String
        if response.statusCode == 409 || response.statusCode == 412 || errorStatus == "FAILED_PRECONDITION" { throw LocalBackupError.conflict }
        return (response.statusCode, value)
    }
    static func fetchPrivate(owner: String, section: LocalBackupSection) async throws -> Remote {
        let project = try project()
        let (status, value) = try await request(owner: owner, path: name(project: project, owner: owner, section: section), method: "GET")
        return try fetched(status: status, value: value, project: project, owner: owner, section: section)
    }
    static func fetched(status: Int, value: [String: Any], project: String, owner: String, section: LocalBackupSection) throws -> Remote {
        if status == 404 { return Remote(envelope: nil, updateTime: nil) }
        guard status == 200, value["name"] as? String == name(project: project, owner: owner, section: section) else { throw Failure.unavailable }
        return try decode(value, owner: owner, section: section)
    }
    /// Only a confirmed private 404 may consult the old owner-scoped RTDB path.
    static func readFallback(owner: String, section: LocalBackupSection, remote: Remote,
                             legacyRead: () async throws -> LocalBackupEnvelope?) async throws -> Remote {
        guard remote.envelope == nil else { return remote }
        guard let legacy = try await legacyRead() else { return remote }
        try legacy.validate(userID: owner, section: section)
        try LocalCloudBackupContent.validate(legacy.payload, section: section)
        return Remote(envelope: legacy, updateTime: nil, fromLegacy: true)
    }
    static func fetch(owner: String, section: LocalBackupSection,
                      legacyRead: () async throws -> LocalBackupEnvelope?) async throws -> Remote {
        let remote = try await fetchPrivate(owner: owner, section: section)
        return try await readFallback(owner: owner, section: section, remote: remote, legacyRead: legacyRead)
    }
    static func mayUpload(_ proposed: LocalBackupEnvelope, expected: String?, remote: Remote) throws {
        guard LocalBackupConflictPolicy.mayWrite(remote: remote.envelope, proposed: proposed, acknowledgedRevision: expected) else { throw LocalBackupError.conflict }
    }
    static func upload(_ proposed: LocalBackupEnvelope, expected: String?,
                       legacyRead: () async throws -> LocalBackupEnvelope?) async throws -> LocalBackupEnvelope {
        let remote = try await fetchPrivate(owner: proposed.userID, section: proposed.section)
        let reviewed = try await readFallback(owner: proposed.userID, section: proposed.section, remote: remote, legacyRead: legacyRead)
        try mayUpload(proposed, expected: expected, remote: reviewed)
        if !reviewed.fromLegacy, let saved = remote.envelope, saved.checksum == proposed.checksum { return saved }
        let project = try project()
        let (status, _) = try await request(owner: proposed.userID,
            path: "projects/\(project)/databases/(default)/documents:commit", method: "POST",
            body: ["writes": [write(project: project, proposed: proposed, remote: remote)]])
        guard status == 200 else { throw Failure.unavailable }
        return proposed
    }
    static func delete(owner: String) async throws {
        let project = try project()
        let deletes = LocalBackupSection.allCases.map { ["delete": name(project: project, owner: owner, section: $0)] }
        let (status, _) = try await request(owner: owner, path: "projects/\(project)/databases/(default)/documents:commit",
                                           method: "POST", body: ["writes": deletes])
        guard status == 200 else { throw Failure.unavailable }
    }
}
