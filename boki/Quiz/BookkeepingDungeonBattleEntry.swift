import SwiftUI

/// Fix the shuffled bank for this battle, including when a result/ad redraws its parent.
struct BookkeepingDungeonBattleEntry: View {
    @ObservedObject var viewModel: PositionViewModel
    @Binding var isPresenting: Bool
    let monsterName: String?
    let rival: User?
    @State private var questions: [QuizQuestion]
    private let quizLevel: QuizLevel
    @StateObject private var interstitial = Interstitial()
    private var backgroundName: String { BookkeepingDungeonArtwork.battleBackground(at: viewModel.userPosition) }

    init(viewModel: PositionViewModel, isPresenting: Binding<Bool>, monsterName: String? = nil, rival: User? = nil) {
        self.viewModel = viewModel
        _isPresenting = isPresenting
        self.monsterName = monsterName
        self.rival = rival
        _questions = State(initialValue: BookkeepingDungeonSource.questions(at: viewModel.userPosition).shuffled())
        quizLevel = BookkeepingDungeonSource.sessionLevel(at: viewModel.userPosition)
    }

    var body: some View {
        if let rival {
            StoryUserQuizView(quizzes: questions, quizLevel: quizLevel, backgroundName: backgroundName,
                authManager: AuthManager.shared, viewModel: viewModel, audioManager: AudioManager.shared,
                isPresenting: $isPresenting, interstitial: interstitial, user: rival)
        } else {
            StoryQuizView(viewModel: viewModel, quizzes: questions, quizLevel: quizLevel,
                monsterName: monsterName ?? viewModel.monsterName, backgroundName: backgroundName,
                authManager: AuthManager.shared, audioManager: AudioManager.shared,
                isPresenting: $isPresenting, interstitial: interstitial)
        }
    }
}
