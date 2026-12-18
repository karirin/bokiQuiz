import Foundation

/// 事例問題は1行目が共通の条件。各事例から1問ずつ出してから次の設問に進む。
enum Grade1PracticeOrder {
    static func shuffled(_ questions: [QuizQuestion]) -> [QuizQuestion] {
        let groups = Dictionary(grouping: questions) { $0.question.prefix { !$0.isNewline } }
        var rounds: [[QuizQuestion]] = []
        for group in groups.values {
            for (round, question) in group.shuffled().enumerated() {
                if round == rounds.count { rounds.append([]) }
                rounds[round].append(question)
            }
        }

        var result: [QuizQuestion] = []
        for var round in rounds {
            round.shuffle()
            if round.count > 1, let last = result.last,
               last.question.prefix(while: { !$0.isNewline }) == round[0].question.prefix(while: { !$0.isNewline }) {
                round.swapAt(0, 1)
            }
            result.append(contentsOf: round)
        }
        return result
    }
}
