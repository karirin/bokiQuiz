import Foundation

@main
enum LearningVideoProgressTests {
    @MainActor static func main() throws {
        let suite = "videos.test." + UUID().uuidString
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = LearningVideoProgressStore(accountID: "one", defaults: defaults)
        let data = try Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
        let catalog = try JSONDecoder().decode(LearningVideoCatalog.self, from: data).validated()
        let topic = catalog.topics[0]
        let main = topic.items(shorts: false)[0]
        let short = topic.items(shorts: true)[0]
        store.record(main, seconds: 8, duration: main.clip.seconds)
        precondition(store.watchedCount(for: topic) == 0)
        precondition(store.mostRecentUnfinished(in: catalog)?.id == main.id)
        for item in [short, short, main] {
            store.record(item, seconds: item.clip.seconds, duration: item.clip.seconds, ended: true)
        }
        precondition(store.watchedCount(for: topic) == 2)
        precondition(store.mostRecentUnfinished(in: catalog) == nil)
        let question = QuizQuestion(question: "借方はどちらですか", choices: ["左", "右"],
                                    correctAnswerIndex: 0, explanation: "借方は左です")
        var round = LearningVideoPracticePreviewSession(questions: Array(repeating: question, count: 5))
        for answer in [0, 0, 1, -1, 0] {
            precondition(round.completedRoundCorrectCount == nil)
            precondition(round.answer(answer) && !round.answer(0))
            round.advance()
        }
        precondition(round.completedRoundCorrectCount == 3)
        store.recordPractice(topicID: topic.id, correct: round.correctCount, total: 5)
        round.retry()
        for _ in 0..<2 {
            precondition(round.answer(0))
            round.advance()
        }
        precondition(round.correctCount == 5 && round.completedRoundCorrectCount == nil)
        round.start()
        precondition(round.completedRoundCorrectCount == nil)
        store.recordPractice(topicID: topic.id, correct: 6, total: 5)
        let restored = LearningVideoProgressStore(accountID: "one", defaults: defaults)
        precondition(restored.practiceScores[topic.id]?.percentage == 60)
        precondition(restored.watchedCount(for: topic) == 2)
        let other = LearningVideoProgressStore(accountID: "two", defaults: defaults)
        precondition(other.records.isEmpty && other.practiceScores.isEmpty)
        print("PASS video progress, quiz completion, retry, persistence and account isolation")
    }
}
