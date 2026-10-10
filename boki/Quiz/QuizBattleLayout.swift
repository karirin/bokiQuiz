import SwiftUI

/// Answer space depends on the viewport, never on the current question's length.
/// The answer area stays put while the question and monster share the space above it.
struct QuizBattleLayoutMetrics {
    let availableHeight: CGFloat
    let isPad: Bool
    var reservedFooterHeight: CGFloat = 0

    var answerHeight: CGFloat {
        let fourAnswerHeight: CGFloat = isPad ? 352 : 276
        return min(fourAnswerHeight, availableHeight * 0.46)
    }

    var monsterSize: CGFloat {
        let maximumSize: CGFloat = isPad ? 190 : 160
        let minimumSize: CGFloat = reservedFooterHeight > 0 ? 88 : 116
        let readingHeight = availableHeight - reservedFooterHeight
        return min(maximumSize, max(minimumSize, (readingHeight - 440) * 0.5))
    }

    /// Long questions may borrow height from the monster, but it keeps most of its presence.
    var monsterMinimumSize: CGFloat {
        monsterSize * 0.8
    }

    var questionMaximumHeight: CGFloat {
        min(isPad ? 260 : 210, max(88, availableHeight * 0.28))
    }

    /// The card may grow past `questionMaximumHeight` only by what the monster can give up.
    var questionExpandedMaximumHeight: CGFloat {
        questionMaximumHeight + monsterSize - monsterMinimumSize
    }
}

/// Places the question card above the monster (subviews: question, monster).
/// Spare space is used first; the monster shrinks only when the question still does not fit.
struct QuizBattleStageLayout: Layout {
    let monsterHeight: CGFloat
    let monsterMinimumHeight: CGFloat
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        let questionHeight = subviews.first?.sizeThatFits(.init(width: width, height: nil)).height ?? 0
        return CGSize(width: width, height: proposal.height ?? questionHeight + spacing + monsterHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard subviews.count == 2 else { return }
        let question = subviews[0]
        let monster = subviews[1]

        let roomForQuestion = max(0, bounds.height - spacing - monsterMinimumHeight)
        let wantedHeight = question.sizeThatFits(.init(width: bounds.width, height: roomForQuestion)).height
        let monsterPlacedHeight = min(monsterHeight, max(monsterMinimumHeight, bounds.height - spacing - wantedHeight))
        let questionHeight = min(wantedHeight, max(0, bounds.height - spacing - monsterPlacedHeight))
        // Leftover space is split above and below the card, as the previous Spacers did.
        let slack = max(0, bounds.height - questionHeight - spacing - monsterPlacedHeight)

        question.place(
            at: CGPoint(x: bounds.midX, y: bounds.minY + slack / 2),
            anchor: .top,
            proposal: .init(width: bounds.width, height: questionHeight)
        )
        monster.place(
            at: CGPoint(x: bounds.midX, y: bounds.maxY),
            anchor: .bottom,
            proposal: .init(width: bounds.width, height: monsterPlacedHeight)
        )
    }
}

/// Lays the monster out at its full size, then scales it down to the height it was given.
struct QuizMonsterStage<Content: View>: View {
    let height: CGFloat
    @ViewBuilder var content: Content

    var body: some View {
        GeometryReader { proxy in
            content
                .frame(width: proxy.size.width, height: height)
                .scaleEffect(min(1, proxy.size.height / max(height, 1)))
                .frame(width: proxy.size.width, height: proxy.size.height)
        }
    }
}

/// Keeps short questions compact while allowing long questions to use the available space.
struct QuizQuestionHeightLayout: Layout {
    let maximumHeight: CGFloat

    /// Subviews: hidden full-size text, hidden compact text, then the visible content.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        let limit = min(maximumHeight, proposal.height ?? maximumHeight)
        let fullHeight = subviews[0].sizeThatFits(.init(width: width, height: nil)).height
        // When the full-size text does not fit, size the card to the compact text that will be shown.
        let naturalHeight = fullHeight <= limit
            ? fullHeight
            : subviews[1].sizeThatFits(.init(width: width, height: nil)).height
        return CGSize(width: width, height: min(max(88, naturalHeight), limit))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        subviews.last?.place(
            at: CGPoint(x: bounds.midX, y: bounds.midY),
            anchor: .center,
            proposal: .init(width: bounds.width, height: bounds.height)
        )
    }
}

/// Reset only the scroll position between questions, preserving answer feedback state.
struct QuizAnswerScrollView<Content: View>: View {
    let questionIndex: Int
    @ViewBuilder var content: Content

    private let topID = "quiz.answers.top"

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 0) {
                    Color.clear.frame(height: 0).id(topID)
                    content
                }
            }
            .onChange(of: questionIndex) { _ in
                var transaction = Transaction()
                transaction.disablesAnimations = true
                withTransaction(transaction) {
                    proxy.scrollTo(topID, anchor: .top)
                }
            }
        }
    }
}
