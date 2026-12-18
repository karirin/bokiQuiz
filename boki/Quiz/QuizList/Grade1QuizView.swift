import SwiftUI

struct Grade1QuizView: View {
    let level: QuizLevel
    @Binding private var isPresenting: Bool
    @State private var questions: [QuizQuestion]
    @StateObject private var interstitial = Interstitial()

    init(questions: [QuizQuestion], level: QuizLevel, isPresenting: Binding<Bool>) {
        self.level = level
        _isPresenting = isPresenting
        _questions = State(initialValue: Grade1PracticeOrder.shuffled(questions))
    }

    var body: some View {
        QuizView(
            quizzes: questions,
            quizLevel: level,
            authManager: AuthManager.shared,
            audioManager: AudioManager.shared,
            isPresenting: $isPresenting,
            interstitial: interstitial
        )
    }
}
