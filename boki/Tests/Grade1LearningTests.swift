import Foundation

/// Runs with the compiled bank in validate_bookkeeping_question_bank.py.
enum Grade1LearningTests {
    static func run() {
        let subjects: [(QuizLevel, String, [QuizQuestion])] = [
            (.grade1Commercial, "商業簿記", grade1CommercialQuestions),
            (.grade1Accounting, "会計学", grade1AccountingQuestions),
            (.grade1Industrial, "工業簿記", grade1IndustrialQuestions),
            (.grade1Cost, "原価計算", grade1CostQuestions)
        ]
        let entries = subjects.flatMap { level, _, questions in
            questions.map { ReviewQuestionRevisionIndex.Entry(sourceLevel: level.description, question: $0) }
        }
        let index = ReviewQuestionRevisionIndex(entries: entries)
        var rates: [String: Any] = ["infoBasic": ["answer": 8, "correct": 7]]
        for (offset, subject) in subjects.enumerated() {
            let (level, name, questions) = subject
            let key = level.description
            let order = Grade1PracticeOrder.shuffled(questions)
            precondition(order.count == 100 && Set(order.compactMap(\.id)) == Set(questions.compactMap(\.id)))
            let cases = order.map { $0.question.prefix { !$0.isNewline } }
            precondition(Set(cases.prefix(40)).count == 40)
            precondition(zip(cases, cases.dropFirst()).allSatisfy { $0 != $1 })
            for q in order where q.question.contains("\n") && q.question.hasSuffix("か。") {
                let answer = q.choices[q.correctAnswerIndex]
                precondition(q.explanation.hasSuffix(answer + "。"), q.id ?? q.question)
            }
            precondition(level.localReviewCategory == .appliedInformation)
            precondition(ReviewQuestionRevisionIndex.exam(for: key) == level.localReviewCategory.revisionExam)
            for question in questions {
                precondition(question.sourceQuizLevel == key && question.sourceDisplayName == "1級・" + name)
                precondition(question.recommendedTimeLimit == 90)
                var saved = question
                saved.id = "review-record"
                saved.sourceQuizLevel = nil
                let result = index.updated(saved, exam: level.localReviewCategory.revisionExam)
                precondition(result.sourceQuizLevel == key && result.id == saved.id)
                precondition(index.updated(saved, exam: "info") == saved)
            }

            let event = LearningStatsEvent(id: "g1-\(offset)", userID: "learner",
                                           quizType: key, answers: 5, correct: offset + 1)!
            for _ in 0..<2 {
                rates = LearningStatsMutation.apply(event, to: rates, destination: .rates)!
            }
        }
        for (offset, subject) in subjects.enumerated() {
            let counts = rates[subject.0.description] as? [String: Int]
            precondition(counts == ["answer": 5, "correct": offset + 1])
        }
        precondition(rates["infoBasic"] as? [String: Int] == ["answer": 8, "correct": 7])
        print("PASS: grade 1 timing, review identity, independent subject accuracy and retries")
    }
}
