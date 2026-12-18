import Foundation
import Combine

@MainActor
final class LearningVideoLibrary: ObservableObject {
    @Published private(set) var catalog: LearningVideoCatalog?
    @Published private(set) var isLoading = false
    @Published private(set) var message: String?
    private let session: URLSession
    private let cacheDirectory: URL
    init(session: URLSession = .shared, cacheDirectory: URL = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]) {
        self.session = session
        self.cacheDirectory = cacheDirectory
    }
    private nonisolated static func cacheFilename(for exam: LearningVideoExam) -> String {
        // Keep the existing 3級 cache name so saved lists remain usable offline.
        exam == .grade3 ? "learning-videos-v1.json" : "learning-videos-v1-" + exam.rawValue + ".json"
    }
    private var selectedExam: LearningVideoExam?
    private var loadID = UUID()

    private nonisolated static func decode(_ data: Data, exam: LearningVideoExam) throws -> LearningVideoCatalog {
        let value = try JSONDecoder().decode(LearningVideoCatalog.self, from: data).validated()
        guard value.exam == exam.title else { throw LearningVideoError.invalidCatalog }
        return value
    }

    // The plan comparison uses the same local catalog as the library, without starting a download.
    nonisolated static func savedCatalog(
        exam: LearningVideoExam = .grade3,
        cacheDirectory: URL = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
    ) async -> LearningVideoCatalog? {
        let cacheURL = cacheDirectory.appendingPathComponent(cacheFilename(for: exam))
        let bundledURL = Bundle.main.url(forResource: exam.bundledManifestName, withExtension: "json")
        for url in [cacheURL, bundledURL].compactMap({ $0 }) {
            if let data = try? Data(contentsOf: url), let value = try? decode(data, exam: exam) {
                return value
            }
        }
        return nil
    }

    /// Topics across every published grade, for plan comparisons.
    nonisolated static func savedTopicCount() async -> Int? {
        var total = 0
        for exam in LearningVideoExam.allCases {
            total += await savedCatalog(exam: exam)?.topics.count ?? 0
        }
        return total > 0 ? total : nil
    }

    func load(exam: LearningVideoExam = .grade3) async {
        if selectedExam == exam && isLoading { return }
        let id = UUID()
        loadID = id
        if selectedExam != exam { catalog = nil }
        selectedExam = exam
        let cacheURL = cacheDirectory.appendingPathComponent(Self.cacheFilename(for: exam))
        isLoading = true
        message = nil
        defer { if loadID == id { isLoading = false } }
        if catalog == nil {
            let saved = await Self.savedCatalog(exam: exam, cacheDirectory: cacheDirectory)
            guard loadID == id else { return }
            catalog = saved
        }
        do {
            var request = URLRequest(url: LearningVideoDelivery.manifestURL(for: exam), cachePolicy: .reloadIgnoringLocalCacheData)
            request.timeoutInterval = 20
            let (data, response) = try await session.data(for: request)
            try Task.checkCancellation()
            guard loadID == id else { return }
            guard let response = response as? HTTPURLResponse, response.statusCode == 200,
                  data.count < 2_000_000 else { throw LearningVideoError.unavailable }
            catalog = try Self.decode(data, exam: exam)
            try? data.write(to: cacheURL, options: .atomic)
        } catch {
            if Task.isCancelled || loadID != id { return }
            message = catalog == nil ? LearningVideoError.unavailable.localizedDescription
                : "保存済みの一覧を表示しています。"
        }
    }

}

struct LearningVideoPracticeScore: Codable, Equatable {
    let correct: Int
    let total: Int

    var isValid: Bool { total > 0 && (0...total).contains(correct) }
    var fraction: Double { isValid ? Double(correct) / Double(total) : 0 }
    var percentage: Int { Int((fraction * 100).rounded()) }
}
/// Mirrors the account-scoped local stores. Intentionally separate from quiz scores,
/// rewards, daily completion and cloud-backup schemas.
@MainActor
final class LearningVideoProgressStore: ObservableObject {
    @Published private(set) var records: [String: LearningVideoProgress]
    private let defaults: UserDefaults
    private let key: String
    private let practiceKey: String
    @Published private(set) var practiceScores: [String: LearningVideoPracticeScore]

    init(accountID: String, defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let account = Data(accountID.utf8).base64EncodedString()
        key = "learningVideo.progress.v1." + account
        practiceKey = "learningVideo.practice.v1." + account
        practiceScores = defaults.data(forKey: practiceKey).flatMap {
            try? JSONDecoder().decode([String: LearningVideoPracticeScore].self, from: $0)
        }?.filter { $0.value.isValid } ?? [:]
        records = defaults.data(forKey: key).flatMap {
            try? JSONDecoder().decode([String: LearningVideoProgress].self, from: $0)
        } ?? [:]
    }

    func progress(for item: LearningVideoItem) -> LearningVideoProgress {
        records[item.id] ?? LearningVideoProgress()
    }

    func watchedCount(for topic: LearningVideoTopic) -> Int {
        ([topic.main] + topic.shorts).filter { records[$0.file]?.completed == true }.count
    }

    // The same topic can be opened from a short, the main video or the topic page.
    func recordPractice(topicID: String, correct: Int, total: Int) {
        let score = LearningVideoPracticeScore(correct: correct, total: total)
        guard !topicID.isEmpty, score.isValid else { return }
        practiceScores[topicID] = score
        if let data = try? JSONEncoder().encode(practiceScores) { defaults.set(data, forKey: practiceKey) }
    }

    /// Only offer a clip that the player can actually resume. Removed clips and
    /// completed/near-end records must not occupy the library's primary action.
    func mostRecentUnfinished(in catalog: LearningVideoCatalog) -> LearningVideoItem? {
        let items = catalog.topics.flatMap { $0.items(shorts: false) + $0.items(shorts: true) }
        return items.reduce(nil as LearningVideoItem?) { selected, item in
            let record = progress(for: item)
            guard record.resumePosition(duration: item.clip.seconds) > 0 else { return selected }
            guard let selected else { return item }
            let selectedDate = progress(for: selected).updatedAt ?? .distantPast
            return (record.updatedAt ?? .distantPast) > selectedDate ? item : selected
        }
    }

    func record(_ item: LearningVideoItem, seconds: Double, duration: Double, ended: Bool = false) {
        var progress = progress(for: item)
        progress.record(seconds: seconds, duration: duration, ended: ended)
        records[item.id] = progress
        if let data = try? JSONEncoder().encode(records) { defaults.set(data, forKey: key) }
    }
}
