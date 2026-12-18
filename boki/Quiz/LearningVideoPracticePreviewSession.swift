import Foundation

/// Progress is local to this practice session.
struct LearningVideoPracticePreviewSession {
    enum Phase { case question, result }
    let practiceQuestions: [QuizQuestion]
    init(questions: [QuizQuestion]) {
        precondition(!questions.isEmpty && questions.allSatisfy { $0.hasValidAnswer })
        practiceQuestions = questions
        answers = Array(repeating: nil, count: questions.count)
        queue = Array(questions.indices)
    }

    var phase: Phase = .question
    private(set) var answers: [Int?]
    private(set) var queue: [Int]
    private(set) var position = 0

    private var isRetry = false

    var originalIndex: Int { queue[position] }
    var question: QuizQuestion { practiceQuestions[originalIndex] }
    var selected: Int? { answers[originalIndex] }
    var isLastQuestion: Bool { position + 1 == queue.count }
    var correctCount: Int { practiceQuestions.indices.filter { answers[$0] == practiceQuestions[$0].correctAnswerIndex }.count }
    var completedRoundCorrectCount: Int? {
        guard !isRetry, !answers.contains(nil) else { return nil }
        return correctCount
    }
    var incorrectIndices: [Int] { practiceQuestions.indices.filter { answers[$0] != practiceQuestions[$0].correctAnswerIndex } }

    mutating func start() {
        isRetry = false
        answers = Array(repeating: nil, count: practiceQuestions.count)
        queue = Array(practiceQuestions.indices)
        position = 0
        phase = .question
    }

    @discardableResult mutating func answer(_ index: Int) -> Bool {
        guard phase == .question, selected == nil,
              index == -1 || question.choices.indices.contains(index) else { return false }
        answers[originalIndex] = index
        return true
    }

    mutating func advance() {
        guard phase == .question, selected != nil else { return }
        if isLastQuestion { phase = .result } else { position += 1 }
    }

    mutating func retry() {
        guard phase == .result, !incorrectIndices.isEmpty else { return }
        isRetry = true
        queue = incorrectIndices
        for index in queue { answers[index] = nil }
        position = 0
        phase = .question
    }

}
