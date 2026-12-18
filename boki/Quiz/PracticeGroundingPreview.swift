#if DEBUG
import SwiftUI

/// Local fixture for checking the production stage without changing learning records.
struct PracticeGroundingPreview: View {
    var sampleQuestion: QuizQuestion? = nil
    var showsOriginal = false
    var background = UserDefaults.standard.string(forKey: "GroundingBackground") ?? "kaihatuBackground"
    var monster = UserDefaults.standard.string(forKey: "GroundingMonster") ?? "kaihatuMonster1"
    @State private var selectedAnswer: Int?

    private var quiz: QuizQuestion {
        if let sampleQuestion { return sampleQuestion }
        if UserDefaults.standard.bool(forKey: "GroundingInsuranceQuestion"),
           let insurance = QuizSystemKikakuListView(isPresenting: .constant(false)).quizBeginnerList
            .first(where: { $0.question.contains("企業が保険料の前払金") }) {
            return insurance
        }
        return QuizQuestion(question: question, choices: [
            "借方：現金2,000円・旅費交通費6,000円／貸方：仮払金8,000円",
            "借方：旅費交通費8,000円／貸方：仮払金8,000円",
            "借方：現金2,000円・旅費交通費8,000円／貸方：仮払金10,000円",
            "借方：仮払金8,000円／貸方：現金2,000円・旅費交通費6,000円"
        ], correctAnswerIndex: 0, explanation: "返金額2,000円と交通費6,000円を借方に計上する。")
    }

    private var question: String {
        if UserDefaults.standard.bool(forKey: "GroundingExtendedQuestion") {
            return "総勘定元帳の仮払金勘定には、出張用に前渡しした8,000円の借方残高がある。現金出納帳には同じ出張の精算返金2,000円が入金として記録され、差額の交通費も領収書で確認できた。交通費以外の支出はなく、返金された現金は出張費の精算によるものである。仮払金勘定には、この出張以外の取引や残高はない。総勘定元帳では返金と交通費をまだ記帳していない。仮払金を精算して残高をゼロにする仕訳はどれか。"
        }
        if UserDefaults.standard.bool(forKey: "GroundingShortQuestion") {
            return "出張用の仮払金8,000円を精算し、現金2,000円が返金された。差額は交通費だった。適切な仕訳はどれか。"
        }
        return "総勘定元帳の仮払金勘定には、出張用に前渡しした8,000円の借方残高がある。現金出納帳には同じ出張の精算返金2,000円が入金として記録され、差額の交通費も領収書で確認できた。適切な仕訳はどれか。"
    }

    var body: some View {
        let quiz = self.quiz
        GeometryReader { geometry in
            let metrics = QuestParityQuizBattleLayoutMetrics(availableHeight: geometry.size.height,
                                                             isPad: UIDevice.current.userInterfaceIdiom == .pad)
            let reading = PracticeReadingPlan.make(for: quiz, geometry: geometry, background: background,
                                                    selectedIndex: selectedAnswer, showsOriginal: showsOriginal)
            QuestParityPracticeBattleLayout(metrics: metrics, stageHeights: reading.stageHeights) {
                QuestParityPracticeBattleHeader(onMenu: {}) {
                    QuestParityPracticeEnemyHealthPanel(hp: 80, maximum: 80, title: MonsterNames.name(for: monster), level: 1)
                }
                QuestParityPracticeBattleStage(isGrounded: true) { size in
                    QuestParityPracticeGroundedMonsterStage(imageName: monster, size: size,
                        showsShadow: true, measuresFooting: true,
                        isAirborne: QuizMonsterMotionStyle.learningStyle(for: monster) == .floating) {
                        QuizMonsterImpactView(imageName: monster, width: size, impact: nil,
                                              isMotionEnabled: false, usesPoseArtwork: true,
                                              showsOutlineShadow: false)
                    }
                }
                QuestionCardView(question: quiz.question, selectedAnswerIndex: selectedAnswer,
                                 correctAnswerIndex: quiz.correctAnswerIndex, maximumHeight: .infinity,
                                 termLookupQuestion: quiz, practicePresentation: reading.presentation)
                    .padding(.horizontal, 16)
                QuestParityPracticeAllyHealthPanel(hp: 430, maximum: 430) {
                    Image("電太くん").resizable().scaledToFit()
                }
                .padding(.horizontal, 16)
                PracticeAnswerArea {
                    AnswerSelectionView(choices: quiz.choices, correctAnswerIndex: selectedAnswer == nil ? nil : quiz.correctAnswerIndex,
                                        visibleChoiceIndices: reading.choiceIndices) { selectedAnswer = $0 }
                }
            }
            .practiceBackdrop(background, isMotionEnabled: false)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
#endif
