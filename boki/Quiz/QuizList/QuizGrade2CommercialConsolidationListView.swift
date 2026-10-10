import SwiftUI

struct QuizGrade2CommercialConsolidationListView: View {
    @Binding private var isPresenting: Bool
    @State private var shuffledQuizList: [QuizQuestion]
    private let authManager = AuthManager.shared
    private let audioManager = AudioManager.shared
    @StateObject private var sharedInterstitial = Interstitial()

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(initialValue: grade2CommercialConsolidationQuestions.shuffled())
    }

    var body: some View {
        QuizView(
            quizzes: shuffledQuizList,
            quizLevel: .infoBasic,
            authManager: authManager,
            audioManager: audioManager,
            isPresenting: $isPresenting,
            interstitial: sharedInterstitial
        )
    }
}

#Preview {
    QuizGrade2CommercialConsolidationListView(isPresenting: .constant(false))
}
