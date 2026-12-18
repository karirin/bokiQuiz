import Foundation

struct QuestParityReviewContinuationPlan: Equatable {
    let userID: String
    let completedCount: Int
    let questions: [QuizQuestion]

    init?(questions: [QuizQuestion], userID: String, now: Date = Date(), defaults: UserDefaults = .standard) {
        let completedCount = ReviewAccessPolicy.dailyFreeLimit
            - ReviewAccessPolicy.remaining(userID: userID, now: now, defaults: defaults)
        var seen = Set<String>()
        guard completedCount > 0 else { return nil }
        let eligible = LocalReviewScheduleStore.excludingMastered(questions, userID: userID, defaults: defaults)
        let remaining = eligible.compactMap { question -> (key: String, question: QuizQuestion)? in
            let key = ReviewAccessPolicy.key(question)
            return seen.insert(key).inserted ? (key, question) : nil
        }.sorted { $0.key < $1.key }.map(\.question)
        guard !remaining.isEmpty else { return nil }
        self.userID = userID
        self.completedCount = completedCount
        self.questions = remaining
    }

    var remainingCount: Int { questions.count }
    var nextQuestion: QuizQuestion { questions[0] }

    func prioritizingNextQuestion(in questions: [QuizQuestion]) -> [QuizQuestion] {
        var ordered = questions
        let key = ReviewAccessPolicy.key(nextQuestion)
        if let index = ordered.firstIndex(where: { ReviewAccessPolicy.key($0) == key }) {
            ordered.insert(ordered.remove(at: index), at: 0)
        }
        return ordered
    }
}

extension QuestParityReviewContinuationPlan {
    var paywallContext: QuestParityPaywallContext {
        .init(userID: userID, completedCount: completedCount, remainingCount: remainingCount,
              nextTopic: String(nextQuestion.question.prefix(42)))
    }
}
