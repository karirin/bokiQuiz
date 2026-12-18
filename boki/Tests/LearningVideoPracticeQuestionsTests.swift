import Foundation

@main
enum LearningVideoPracticeQuestionsTests {
    @MainActor static func main() throws {
        // Lessons whose confirmation question is original to the video show no practice button.
        let unlinked: Set<String> = ["boki_tanaoroshi", "boki_bumon", "boki_henpin", "boki_software",
                                     "boki2_hokoku", "boki2_shisonhi", "boki2_honsha"]
        var ids = Set<String>()
        var topicCount = 0
        var singles = 0
        for path in CommandLine.arguments.dropFirst() {
            let data = try Data(contentsOf: URL(fileURLWithPath: path))
            let catalog = try JSONDecoder().decode(LearningVideoCatalog.self, from: data).validated()
            for topic in catalog.topics {
                topicCount += 1
                let questions = LearningVideoPracticeQuestions.questions(for: topic.id)
                if unlinked.contains(topic.id) {
                    precondition(questions.isEmpty && !LearningVideoPracticeQuestions.hasPractice(for: topic.id), topic.id)
                    continue
                }
                precondition(LearningVideoPracticeQuestions.hasPractice(for: topic.id), topic.id)
                precondition(LearningVideoPracticeQuestions.questionCount(for: topic.id) == questions.count)
                if questions.count == 1 {
                    // Added lessons reuse the in-app question shown in the video.
                    precondition(questions[0].hasValidAnswer && !questions[0].explanation.isEmpty, topic.id)
                    singles += 1
                    continue
                }
                precondition(questions.count == 5, "Missing exercises for \(topic.id)")
                precondition(Set(questions.map(\.question)).count == 5)
                for question in questions {
                    guard let id = question.id else { preconditionFailure("Missing ID") }
                    precondition(ids.insert(id).inserted, "Duplicate exercise \(id)")
                    precondition(LearningVideoPracticeQuestions.topic(for: id) == topic.id)
                    precondition(question.hasValidAnswer && !question.explanation.isEmpty)
                    precondition(Set(question.choices).count == question.choices.count)
                }
            }
        }
        precondition(singles == 42)
        precondition(LearningVideoPracticeQuestions.questions(for: "unpublished").isEmpty)
        precondition(LearningVideoPracticeQuestions.topic(for: "unknown") == nil)
        print("PASS \(topicCount) topics, \(ids.count) practice questions, \(singles) single-question lessons and reverse lookups")
    }
}
