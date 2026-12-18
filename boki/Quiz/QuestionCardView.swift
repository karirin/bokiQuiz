import SwiftUI

/// 問題文を「設問・補足・擬似コード」に分け、読み落としやすい語を強調して表示する。
struct QuestionCardView: View {
    let question: String
    let selectedAnswerIndex: Int?
    let correctAnswerIndex: Int
    var maximumHeight: CGFloat = 270
    var termLookupQuestion: QuizQuestion? = nil
    var practicePresentation: PracticeQuestionPresentation? = nil
    var onFullQuestionPresentationChanged: ((Bool) -> Void)? = nil
    @State private var appearAnimation = false
    @State private var contentHeight: CGFloat = 0
    @State private var viewportHeight: CGFloat = 0
    @State private var scrollOffset: CGFloat = 0
    @State private var showsFullQuestion = false

    private var premises: QuizQuestionPremises { QuizQuestionPremises(question: question) }
    private var content: QuestionTextContent { QuestionTextContent(premises.text) }

    private var isOverflowing: Bool { contentHeight - viewportHeight > 4 }

    /// 全文が収まらず、まだ末尾まで読んでいないときだけ続きのヒントを出す。
    private var hasMoreBelow: Bool {
        contentHeight - viewportHeight - scrollOffset > 4
    }

    var body: some View {
        QuestParityQuestionCardView(question: question,
            selectedAnswerIndex: selectedAnswerIndex, correctAnswerIndex: correctAnswerIndex,
            maximumHeight: maximumHeight, allowsTermLookup: true,
            termLookupQuestion: termLookupQuestion.map {
                QuestParityTermLookupQuestion(question: $0.question, choices: $0.choices,
                    correctAnswerIndex: $0.correctAnswerIndex, explanation: $0.explanation)
            }, allowsTermIntroduction: true,
            practicePresentation: practicePresentation,
            onDetailPresentationChanged: { onFullQuestionPresentationChanged?($0) })
    }

    private var questionContent: some View {
        QuizQuestionHeightLayout(maximumHeight: maximumHeight) {
            // Measure the full text; ScrollView reports only its viewport height.
            questionBody.hidden()
            ScrollView(.vertical) {
                questionBody
                    .background(GeometryReader { geometry in
                        let metrics = QuestionCardScrollMetrics(
                            height: geometry.size.height,
                            offset: -geometry.frame(in: .named(QuestionCardStyle.scrollSpace)).minY
                        )
                        Color.clear
                            .onAppear { updateScrollMetrics(metrics) }
                            .onChange(of: metrics) { updateScrollMetrics($0) }
                    })
                    // Center short questions within the card's minimum height.
                    // Longer questions keep their natural height and scroll from the top.
                    .frame(minHeight: viewportHeight, alignment: .center)
                    // A tap opens the full text only when the card cannot show all of it.
                    .contentShape(Rectangle())
                    .onTapGesture {
                        guard isOverflowing else { return }
                        showsFullQuestion = true
                    }
            }
            .coordinateSpace(name: QuestionCardStyle.scrollSpace)
            .background(GeometryReader { geometry in
                Color.clear
                    .onAppear { viewportHeight = geometry.size.height }
                    .onChange(of: geometry.size.height) { viewportHeight = $0 }
            })
            // Keep the first line visible when the battle layout gives the card
            // less height than the full question needs.
            .id(question)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("問題")
        .accessibilityValue(question)
    }

    private func updateScrollMetrics(_ metrics: QuestionCardScrollMetrics) {
        contentHeight = metrics.height
        scrollOffset = metrics.offset
    }

    private var questionBody: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(Array(content.blocks.enumerated()), id: \.offset) { _, block in
                switch block {
                case .prose(let text):
                    Text(QuestionTextHighlighter.attributed(text))
                        .font(.system(size: isSmallDevice() ? 16 : 17, weight: .medium))
                        .foregroundColor(Color("fontGray"))
                        .lineSpacing(6)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)
                case .code(let lines):
                    codeBlock(lines)
                }
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixedSize(horizontal: false, vertical: true)
    }

    private func codeBlock(_ lines: [String]) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                Text(line.isEmpty ? " " : line)
                    .font(.system(size: isSmallDevice() ? 13 : 14, weight: .medium, design: .monospaced))
                    .foregroundColor(Color("fontGray"))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(QuestionCardStyle.codeBackground, in: RoundedRectangle(cornerRadius: 10))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 1.5)
                .fill(QuestionCardStyle.accent)
                .frame(width: 3)
                .padding(.vertical, 8)
        }
    }

    private var fullQuestionSheet: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                Button("閉じる") { showsFullQuestion = false }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(QuestionCardStyle.accent)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            if !premises.badges.isEmpty {
                QuizPremiseBadgeRow(badges: premises.badges).padding(.horizontal, 20).padding(.top, 8)
            }
            ScrollView(.vertical) {
                questionBody
            }
        }
        .background(Color.white.ignoresSafeArea())
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private var scrollHint: some View {
        VStack(spacing: 0) {
            LinearGradient(colors: [Color.white.opacity(0), Color.white],
                           startPoint: .top, endPoint: .bottom)
                .frame(height: 16)
            HStack(spacing: 4) {
                Image(systemName: "arrow.up.left.and.arrow.down.right")
                Text("スクロール / タップで全文")
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundColor(QuestionCardStyle.accent)
            .frame(maxWidth: .infinity)
            .padding(.bottom, 5)
            .background(Color.white)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

private enum QuestionCardStyle {
    static let accent = Color(red: 0.13, green: 0.52, blue: 0.86)
    static let keyword = Color(red: 0.07, green: 0.40, blue: 0.72)
    static let negative = Color(red: 0.86, green: 0.22, blue: 0.24)
    static let codeBackground = Color(red: 0.95, green: 0.97, blue: 0.99)
    static let scrollSpace = "questionCard.scroll"
}

private struct QuestionCardScrollMetrics: Equatable {
    var height: CGFloat = 0
    var offset: CGFloat = 0
}

/// 改行区切りの問題文を、文章と擬似コードのブロックに分ける。
struct QuestionTextContent {
    enum Block {
        case prose(String)
        case code([String])
    }

    let blocks: [Block]

    init(_ question: String) {
        let lines = question.components(separatedBy: "\n")
        var blocks: [Block] = []
        var codeLines: [String] = []
        // 1行目は常に設問文。2行目以降で擬似コードらしい行は等幅でまとめて表示する。
        for (index, line) in lines.enumerated() {
            if index > 0 && Self.looksLikeCode(line) {
                codeLines.append(line)
                continue
            }
            if !codeLines.isEmpty {
                blocks.append(.code(codeLines))
                codeLines = []
            }
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if !trimmed.isEmpty { blocks.append(.prose(trimmed)) }
        }
        if !codeLines.isEmpty { blocks.append(.code(codeLines)) }
        self.blocks = blocks.isEmpty ? [.prose(question)] : blocks
    }

    private static let codeMarkers = ["←", "for (", "if (", "while (", "return", "endif", "endfor",
                                      "endwhile", "else", "整数型", "実数型", "文字列型", "論理型", "（借）", "（貸）", "(借)", "(貸)", "○", "/*", "//"]

    private static func looksLikeCode(_ line: String) -> Bool {
        if line.hasPrefix("  ") || line.hasPrefix("\t") { return true }
        return codeMarkers.contains { line.contains($0) }
    }
}

/// 「」で囲まれた用語と、否定形で問う語句（〜でないもの 等）を強調する。
enum QuestionTextHighlighter {
    private static let negativePattern = try? NSRegularExpression(
        pattern: "(ではない|でない|しない|されない|含まれない|当てはまらない|該当しない|誤っている|誤った|誤り|不適切な|不適切|適切でない|正しくない)(?=(もの(?!とす)|のは|はどれ|記述|説明|組合せ|選択肢|例))"
    )
    private static let keywordPattern = try? NSRegularExpression(pattern: "「[^「」]{1,30}」|[0-9０-９][0-9０-９,，.．]*[円％%]|期首|期末|当期|翌期|借方|貸方")

    static func negativeRanges(in text: String) -> [NSRange] {
        let range = NSRange(text.startIndex..., in: text)
        return negativePattern?.matches(in: text, range: range).map(\.range) ?? []
    }

    static func attributed(_ text: String) -> AttributedString {
        var result = AttributedString(text)
        let range = NSRange(text.startIndex..., in: text)
        for match in keywordPattern?.matches(in: text, range: range) ?? [] {
            guard let stringRange = Range(match.range, in: text),
                  let attributedRange = Range(stringRange, in: result) else { continue }
            result[attributedRange].foregroundColor = QuestionCardStyle.keyword
            result[attributedRange].font = .system(size: isSmallDevice() ? 16 : 17, weight: .bold)
        }
        for match in negativeRanges(in: text) {
            guard let stringRange = Range(match, in: text),
                  let attributedRange = Range(stringRange, in: result) else { continue }
            result[attributedRange].foregroundColor = QuestionCardStyle.negative
            result[attributedRange].font = .system(size: isSmallDevice() ? 16 : 17, weight: .heavy)
            result[attributedRange].underlineStyle = .single
        }
        return result
    }
}

