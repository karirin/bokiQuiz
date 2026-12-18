import SwiftUI

private struct PracticePanelKey: EnvironmentKey {
    static let defaultValue = false
}

extension EnvironmentValues {
    var insidePracticePanel: Bool {
        get { self[PracticePanelKey.self] }
        set { self[PracticePanelKey.self] = newValue }
    }
}

/// Keep the timer and study tools out of the scrolling question viewport.
struct PracticeQuestionPanel<Tools: View, Content: View>: View {
    let question: QuizQuestion
    let remainingSeconds: Int?
    let showsBookmark: Bool
    @ViewBuilder let tools: () -> Tools
    @ViewBuilder let content: () -> Content

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 22, style: .continuous)
        VStack(spacing: 0) {
            HStack(spacing: 6) {
                if let remainingSeconds {
                    QuestParityPracticeQuestionTimer(remainingSeconds: remainingSeconds,
                                                     totalSeconds: question.recommendedTimeLimit)
                        .background(GeometryReader { proxy in
                            Color.clear.preference(key: ViewPositionKey3.self,
                                value: [proxy.frame(in: .global).insetBy(dx: 0, dy: -5)])
                        })
                } else {
                    Spacer(minLength: 0)
                }
                tools().environment(\.insidePracticePanel, true)
                if showsBookmark {
                    QuestionBookmarkButton(question: question, unselectedColor: Color(hex: "46637E"))
                        .accessibilityIdentifier("quiz.question.bookmark")
                }
            }
            .padding(.leading, 16)
            .padding(.trailing, 5)
            .frame(height: 36)
            .layoutPriority(1)
            .zIndex(1)
            content().environment(\.insidePracticePanel, true)
        }
        .clipShape(shape)
        .background { shape.fill(.white).shadow(color: .black.opacity(0.15), radius: 9, y: 4) }
    }
}
