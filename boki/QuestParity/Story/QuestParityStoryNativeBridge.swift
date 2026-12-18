import SwiftUI
import Combine
import CryptoKit

typealias QuestParityStoryAccount = AuthManager
typealias QuestParityStoryAvatar = Avatar
typealias QuestParityStoryAudio = AudioManager
typealias QuestParityStoryConnectivity = ConnectivityMonitor
typealias QuestParityStoryMissions = MissionManager

extension QuestParityEntitlements { var shouldShowAds: Bool { hasResolvedSubscriptionState && !isSubscribed } }

extension AuthManager {
    var availableMoney: Int { money }

    func fetchAdventurePlayerStats(completion: @escaping (QuestParityAdventurePlayerStats?) -> Void) {
        fetchUserExperienceAndLevel()
        fetchAvatars {
            guard self.currentUserId != nil else { completion(nil); return }
            let companion = self.avatars.first { $0.usedFlag == 1 }
            completion(.init(level: self.level, companionName: companion?.name,
                companionHP: companion?.effectiveHealth ?? 0, companionAttack: companion?.effectiveAttack ?? 0))
        }
    }
    @MainActor func enqueueQuizReward(sessionID: String, userID: String, experience: Int, coins: Int,
                           otomoAward: QuestParityOtomoExperienceAward) -> Bool {
        guard experience == 0, coins == 0 else { return false }
        return QuestParityStoryGrowthQueue.shared.enqueue(id: sessionID, userID: userID, award: otomoAward)
    }
    
}
extension Avatar {
    var parityOtomoProgress: QuestParityOtomoProgress { .init(experience: otomoExperience) }
    var effectiveHealth: Int { parityOtomoProgress.stat(health) }
    var effectiveAttack: Int { parityOtomoProgress.stat(attack) }
}
extension MissionManager {
    func refreshAdventureMissions(userId: String) {
        guard AuthManager.shared.currentUserId == userId else { return }
        refreshAllMissions()
    }
}

enum QuestParityNativeStory {
    static func artworkName(_ name: String) -> String { return UIImage(named: name) == nil ? "defaultIcon" : name }
    static func contentID(_ question: QuizQuestion) -> String {
        let value = question.question + "\u{1f}" + question.choices.joined(separator: "\u{1e}") + "\u{1f}\(question.correctAnswerIndex)"
        return SHA256.hash(data: Data(value.utf8)).map { String(format: "%02x", $0) }.joined()
    }
    @MainActor static func records(for course: QuestParityAdventureCourse) -> [QuizQuestion] {
        let prefix: String
        switch course { case .itPassport: prefix = "it"; case .fundamental: prefix = "info"; case .applied: prefix = "applied" }
        return QuestionBankReviewCatalog.allQuestions.filter { $0.sourceQuizLevel?.hasPrefix(prefix) == true && $0.hasValidAnswer }
    }
    @MainActor static func recordAnswer(_ source: QuestParityAdventureQuestion, correct: Bool, userID: String, receipt: String? = nil) {
        guard AuthManager.shared.currentUserId == userID else { return }
        guard let question = QuestParityAdventureCourse.allCases.flatMap({ records(for: $0) }).first(where: {
            $0.question == source.question && $0.choices == source.choices && $0.correctAnswerIndex == source.correctAnswerIndex
        }) else { return }
        if let receipt {
            guard RateManager.shared.recordQuizSession(userId: userID, quizType: .daily, sessionId: receipt,
                                                       correctAnswers: correct ? 1 : 0, totalAnswers: 1) else { return }
        }
        AuthManager.shared.recordAnswer(isCorrect: correct)
        OtomoWeekExperiment.shared.recordAnswer(userID: userID, question: question, correct: correct)
        if !correct { LocalReviewScheduleStore.saveMistake(question, userID: userID, subscribed: QuestParityEntitlements.shared.isSubscribed) }
    }
}
enum QuestParityAdventureQuizBank {
    @MainActor static func questions(for course: QuestParityAdventureCourse) -> [QuestParityAdventureQuestion] {
        var seen = Set<String>()
        return QuestParityNativeStory.records(for: course).map { question in
            QuestParityAdventureQuestion(id: QuestParityNativeStory.contentID(question), question: question.question,
                choices: question.choices, correctAnswerIndex: question.correctAnswerIndex, explanation: question.explanation)
        }.filter { $0.isValid && seen.insert($0.id).inserted }
    }
    @MainActor static var preview: [QuestParityAdventureQuestion] { questions(for: .itPassport) }
}
