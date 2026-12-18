import Foundation

/// 起動時に一度確定した初回判定を、既存の共通UIにも渡す。
enum QuestParityLaunchState {
    static let isReturning = !InitialTutorialLaunchGate.isFirstLaunchSession
}

/// 初回セッションを起動記録の更新前に確定する。学習・アカウントの完了状態とは分ける。
enum InitialTutorialLaunchGate {
    static let launchKey = "onboarding.initialLaunchSession.v2"
    static let legacyLaunchKeys: [String] = ["hasLaunchedBefore", "hasCompletedFirstLaunch", "hasSeenTutorial", "questParity.hasCompletedLaunch", "didConsumeInitialTutorialLaunchSession", "hasOptedOutOfIntroTutorial", "growth.analytics.initialDiagnosticCompleted", "onboarding.hasCompletedLearningTour"]
    static let legacyRecordKeys: [String] = []
    static let isFirstLaunchSession = beginLaunch()

    @discardableResult
    static func beginLaunch(defaults: UserDefaults = .standard) -> Bool {
        let returning = defaults.bool(forKey: launchKey)
            || legacyLaunchKeys.contains { defaults.bool(forKey: $0) }
            || legacyRecordKeys.contains { defaults.object(forKey: $0) != nil }
        defaults.set(true, forKey: launchKey)
        if returning {
            defaults.set(true, forKey: "hasSeenTutorial")
            defaults.set(false, forKey: "onboarding.needsNameRegistration")
        }
        // 途中終了後も自動では再表示しない。学習記録や手動の開始導線は残す。
        return !returning
    }
}
