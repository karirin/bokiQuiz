#if DEBUG
import SwiftUI

/// Local fixtures only: no quiz completion, coin award or server settlement is performed.
struct DungeonMapParityPreview: View {
    @State private var presented = true
    var body: some View {
        StoryView(isReturnActive: .constant(true), isPresented: $presented)
            .onAppear {
                let model = PositionViewModel.shared
                let requestedFloor = UserDefaults.standard.integer(forKey: "DungeonPreviewFloor")
                model.userPosition = (1...150).contains(requestedFloor) ? requestedFloor : 4
                model.stamina = 80
                model.avatarName = "電太くん"
                model.isPositionFetched = true
                model.storyUsers = [RankedUser(user: Self.rival, position: 5)]
            }
    }
    static let rival = User(id: "local-ui-rival", userName: "簿記のライバル", level: 5, experience: 0,
        avatars: [["name": "電太くん", "attack": 20, "health": 20, "usedFlag": 1, "count": 1]],
        userMoney: 100, userHp: 100, userAttack: 30, userFlag: 0, adminFlag: 0, rankMatchPoint: 100, rank: 1)
}

struct DungeonResultParityPreview: View {
    @State private var presented = true
    @State private var navigating = true
    @State private var victory = true
    static let questions = [
        QuizQuestion(id: "local-1", question: "消費税は考慮しない。商品10,000円を掛けで仕入れたときの貸方の勘定は？",
            choices: ["買掛金", "売掛金", "現金", "売上"], correctAnswerIndex: 0, explanation: "掛け仕入れで生じる債務は買掛金です。", sourceQuizLevel: "itBasic"),
        QuizQuestion(id: "local-2", question: "資産が増加したときに記入する側は？", choices: ["借方", "貸方"], correctAnswerIndex: 0,
            explanation: "資産の増加は借方に記入します。", sourceQuizLevel: "itBasic")
    ]
    var body: some View {
        StoryQuizResultView(results: Self.questions.enumerated().map { index, q in
            QuizResult(question: q.question, userAnswer: q.choices[index == 0 ? 1 : 0], correctAnswer: q.choices[q.correctAnswerIndex], explanation: q.explanation, isCorrect: index != 0)
        }, authManager: AuthManager.shared, isPresenting: $presented, navigateToQuizResultView: $navigating,
            playerExperience: 30, playerMoney: 30, elapsedTime: 52, quizLevel: .itBasic, victoryFlag: $victory,
            isUserStoryFlag: .constant(false), viewModel: PositionViewModel.shared,
            interstitial: Interstitial(), sourceQuestions: Self.questions, rewardMultiplier: 1)
    }
}

struct DungeonLoadingParityPreview: View {
    @State private var failed = true
    @State private var presented = true
    var body: some View {
        if presented {
            QuizBattleLoadingView(hasFailed: failed, onRetry: { failed = false }, onExit: { presented = false })
        } else { Text("ダンジョンに戻りました") }
    }
}

struct DungeonReadingParityPreview: View {
    @State private var selected: Int?
    var body: some View {
        GeometryReader { geometry in
            let layout = QuizBattleLayoutMetrics(availableHeight: geometry.size.height, isPad: false)
            VStack(spacing: 8) {
                Text("ダンジョン・対戦問題").font(.headline).frame(height: 44)
                QuizBattleReadingLayout(metrics: layout) {
                    QuestionCardView(question: "商品売買は三分法で記帳し、消費税は考慮しない。期首商品20,000円、当期仕入300,000円、期末商品30,000円である。売上原価はいくらか。",
                        selectedAnswerIndex: selected, correctAnswerIndex: 0, maximumHeight: .infinity)
                        .padding(.horizontal, 16).layoutValue(key: QuizReadingRoleKey.self, value: .question)
                    QuizReadingMonsterView(maximumSize: layout.monsterSize) { size in
                        Image("電太くん").resizable().scaledToFit().frame(height: size)
                    }
                }
                QuizAnswerScrollView(questionIndex: 0) {
                    AnswerSelectionView(choices: ["290,000円", "310,000円", "350,000円", "270,000円"], correctAnswerIndex: selected == nil ? nil : 0) { selected = $0 }
                }.frame(height: layout.answerHeight)
            }
        }.background(Color(hex: "E6F2FF"))
    }
}
#endif
