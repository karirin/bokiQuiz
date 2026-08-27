import CryptoKit
import FirebaseAuth
import FirebaseDatabase
import FirebaseMessaging
import SwiftUI
import UIKit
import UserNotifications

enum AppNotificationDestination: Equatable {
    case review
    case friendRequests
    case weeklyLeague
    case battleInvitations
    case battleResult(String)
    case weeklyLeagueResult
    case guild
}

@MainActor
final class AppNotificationRouter: ObservableObject {
    static let shared = AppNotificationRouter()

    @Published private(set) var pendingDestination: AppNotificationDestination?

    private init() {}

    func handle(userInfo: [AnyHashable: Any]) {
        guard let rawType = userInfo["type"] as? String else { return }

        switch rawType {
        case "review_due":
            pendingDestination = .review
        case "friend_request":
            pendingDestination = .friendRequests
        case "battle_invite":
            pendingDestination = .battleInvitations
        case "battle_result":
            let battleId = userInfo["battleId"] as? String ?? ""
            pendingDestination = battleId.isEmpty ? .weeklyLeague : .battleResult(battleId)
        case "weekly_league_warning":
            pendingDestination = .weeklyLeague
        case "weekly_league_result":
            pendingDestination = .weeklyLeagueResult
        case "guild_reward", "guild_raid_started":
            pendingDestination = .guild
        default:
            break
        }
    }

    func consume() -> AppNotificationDestination? {
        defer { pendingDestination = nil }
        return pendingDestination
    }
}

struct PushNotificationPreferences: Equatable {
    var learning = true
    var weeklyLeague = true
    var friends = true
    var battles = true
    var guild = true
    var reminderHour = 20

    init(value: [String: Any] = [:]) {
        learning = value["learning"] as? Bool ?? true
        weeklyLeague = value["weeklyLeague"] as? Bool ?? true
        friends = value["friends"] as? Bool ?? true
        battles = value["battles"] as? Bool ?? true
        guild = value["guild"] as? Bool ?? true
        reminderHour = min(max(value["reminderHour"] as? Int ?? 20, 6), 23)
    }

    var firebaseValue: [String: Any] {
        [
            "learning": learning,
            "weeklyLeague": weeklyLeague,
            "friends": friends,
            "battles": battles,
            "guild": guild,
            "reminderHour": reminderHour,
            "timeZone": TimeZone.current.identifier,
            "updatedAt": ServerValue.timestamp()
        ]
    }
}

final class PushNotificationService: ObservableObject {
    static let shared = PushNotificationService()

    @Published private(set) var preferences = PushNotificationPreferences()
    @Published private(set) var authorizationStatus: UNAuthorizationStatus = .notDetermined
    @Published private(set) var isLoadingPreferences = false

    private var authHandle: AuthStateDidChangeListenerHandle?
    private var latestToken: String?
    private var registeredUserId: String?
    private var started = false

    private init() {}

    func start() {
        guard !started else { return }
        started = true

        refreshAuthorizationStatus()
        authHandle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            guard let self else { return }
            let previousUserId = self.registeredUserId
            if let previousUserId, previousUserId != user?.uid {
                self.removeLatestToken(from: previousUserId)
            }

            if let user {
                self.registeredUserId = user.uid
                self.loadPreferences(userId: user.uid)
                self.refreshRegistrationToken()
            } else {
                self.registeredUserId = nil
            }
        }
    }

    func requestAuthorization(completion: ((Bool) -> Void)? = nil) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { [weak self] granted, _ in
            DispatchQueue.main.async {
                self?.refreshAuthorizationStatus()
                if granted {
                    UIApplication.shared.registerForRemoteNotifications()
                    self?.refreshRegistrationToken()
                }
                completion?(granted)
            }
        }
    }

    func refreshAuthorizationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { [weak self] settings in
            DispatchQueue.main.async {
                self?.authorizationStatus = settings.authorizationStatus
            }
        }
    }

    func refreshRegistrationToken() {
        Messaging.messaging().token { [weak self] token, error in
            guard error == nil, let token, !token.isEmpty else { return }
            self?.register(token: token)
        }
    }

    func register(token: String) {
        if let previousToken = latestToken,
           previousToken != token,
           let registeredUserId {
            remove(token: previousToken, from: registeredUserId)
        }
        latestToken = token
        guard let userId = Auth.auth().currentUser?.uid else { return }
        registeredUserId = userId

        let key = Self.tokenKey(token)
        let value: [String: Any] = [
            "token": token,
            "platform": "ios",
            "bundleId": Bundle.main.bundleIdentifier ?? "",
            "appVersion": Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "",
            "updatedAt": ServerValue.timestamp()
        ]
        Database.database().reference()
            .child("pushTokens")
            .child(userId)
            .child(key)
            .updateChildValues(value)
    }

    private func removeLatestToken(from userId: String) {
        guard let latestToken else { return }
        remove(token: latestToken, from: userId)
    }

    private func remove(token: String, from userId: String) {
        Database.database().reference()
            .child("pushTokens")
            .child(userId)
            .child(Self.tokenKey(token))
            .removeValue()
    }

    func update(_ change: (inout PushNotificationPreferences) -> Void) {
        var updated = preferences
        change(&updated)
        preferences = updated
        savePreferences()
    }

    private func loadPreferences(userId: String) {
        DispatchQueue.main.async { self.isLoadingPreferences = true }
        let ref = Database.database().reference().child("notificationPreferences").child(userId)
        ref.observeSingleEvent(of: .value) { [weak self] snapshot in
            guard let self else { return }
            let value = snapshot.value as? [String: Any] ?? [:]
            let loaded = PushNotificationPreferences(value: value)
            DispatchQueue.main.async {
                self.preferences = loaded
                self.isLoadingPreferences = false
            }
            if !snapshot.exists() {
                ref.setValue(loaded.firebaseValue)
            }
            if let latestToken = self.latestToken {
                self.register(token: latestToken)
            }
        } withCancel: { [weak self] _ in
            DispatchQueue.main.async { self?.isLoadingPreferences = false }
        }
    }

    private func savePreferences() {
        guard let userId = Auth.auth().currentUser?.uid else { return }
        Database.database().reference()
            .child("notificationPreferences")
            .child(userId)
            .setValue(preferences.firebaseValue)
    }

    private static func tokenKey(_ token: String) -> String {
        SHA256.hash(data: Data(token.utf8)).map { String(format: "%02x", $0) }.joined()
    }
}

struct NotificationSettingsView: View {
    @ObservedObject private var service = PushNotificationService.shared

    var body: some View {
        Form {
            Section {
                authorizationRow
            } footer: {
                Text("通知が届かない場合は、iPhoneの設定から通知を許可してください。")
            }

            Section("通知する内容") {
                preferenceToggle("学習・復習", systemImage: "brain.head.profile", keyPath: \.learning)
                preferenceToggle("週間リーグ", systemImage: "trophy.fill", keyPath: \.weeklyLeague)
                preferenceToggle("フレンド", systemImage: "person.2.fill", keyPath: \.friends)
                preferenceToggle("対戦", systemImage: "flag.checkered", keyPath: \.battles)
                preferenceToggle("ギルド", systemImage: "person.3.fill", keyPath: \.guild)
            }

            Section {
                Picker("通知時刻", selection: reminderHourBinding) {
                    ForEach(6...23, id: \.self) { hour in
                        Text(String(format: "%02d:00", hour)).tag(hour)
                    }
                }
                .disabled(!service.preferences.learning)
            } header: {
                Text("復習リマインド")
            } footer: {
                Text("復習できる問題がある日だけ、設定した時刻に1回通知します。")
            }
        }
        .navigationTitle("通知設定")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            service.start()
            service.refreshAuthorizationStatus()
        }
    }

    @ViewBuilder
    private var authorizationRow: some View {
        switch service.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            Label("iPhoneの通知は許可されています", systemImage: "checkmark.circle.fill")
                .foregroundColor(.green)
        case .denied:
            Button {
                guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
                UIApplication.shared.open(url)
            } label: {
                Label("iPhoneの設定を開く", systemImage: "gear")
            }
        case .notDetermined:
            Button {
                service.requestAuthorization()
            } label: {
                Label("通知を許可する", systemImage: "bell.badge.fill")
            }
        @unknown default:
            Text("通知設定を確認できません")
        }
    }

    private func preferenceToggle(
        _ title: String,
        systemImage: String,
        keyPath: WritableKeyPath<PushNotificationPreferences, Bool>
    ) -> some View {
        Toggle(isOn: Binding(
            get: { service.preferences[keyPath: keyPath] },
            set: { value in service.update { $0[keyPath: keyPath] = value } }
        )) {
            Label(title, systemImage: systemImage)
        }
    }

    private var reminderHourBinding: Binding<Int> {
        Binding(
            get: { service.preferences.reminderHour },
            set: { value in service.update { $0.reminderHour = value } }
        )
    }
}
