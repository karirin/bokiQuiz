import SwiftUI
import UIKit

/// 問題文を「設問・補足・擬似コード」に分け、読み落としやすい語を強調して表示する。
struct QuestParityQuestionCardView: View {
    let question: String
    let selectedAnswerIndex: Int?
    let correctAnswerIndex: Int?
    var maximumHeight: CGFloat = 270
    @Environment(\.insidePracticePanel) private var insidePracticePanel
    var allowsTermLookup = false
    var termLookupQuestion: QuestParityTermLookupQuestion? = nil
    var allowsTermIntroduction = false
    var practicePresentation: PracticeQuestionPresentation? = nil
    var onDetailPresentationChanged: (Bool) -> Void = { _ in }
    @Environment(\.questParityReturningLaunch) private var questParityReturningLaunch
    @AppStorage(QuestParityQuestionTermIntroduction.presentedKey) private var hasPresentedTermIntroduction = false
    @AppStorage("hasSeenTutorial") private var hasSeenTutorial = false
    @AppStorage("onboarding.needsNameRegistration") private var hasPendingNameRegistration = false
    @State private var appearAnimation = false
    @State private var contentHeight: CGFloat = 0
    @State private var viewportHeight: CGFloat = 0
    @State private var detail: QuestParityQuestionDetail?
    @State private var showsTermIntroduction = false

    private var excludedTermIDs: Set<String> {
        guard allowsTermLookup else { return [] }
        guard let termLookupQuestion, termLookupQuestion.question == question else {
            return Set(QuestParityGlossary.all.map(\.id))
        }
        return QuestParityQuestionTermLookup.excludedTermIDs(for: termLookupQuestion)
    }

    private var isOverflowing: Bool { viewportHeight > 0 && contentHeight > viewportHeight + 1 }

    private var shouldPresentTermIntroduction: Bool {
        allowsTermLookup && allowsTermIntroduction && detail == nil && !showsTermIntroduction
            && QuestParityQuestionTermIntroduction.shouldPresent(
                isReturningLaunch: questParityReturningLaunch, hasSeenTutorial: hasSeenTutorial,
                hasPendingNameRegistration: hasPendingNameRegistration,
                hasPresented: hasPresentedTermIntroduction)
    }

    var body: some View {
        questionContent
            .background {
                if !insidePracticePanel {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.1), radius: 15, x: 0, y: 8)
                }
            }
            .overlay {
                if !insidePracticePanel {
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(QuestParityQuestionCardStyle.accent.opacity(0.18), lineWidth: 1)
                        .allowsHitTesting(false)
                }
            }
            .overlay {
                // Result marks do not change the card's height or intercept scrolling.
                if let selected = selectedAnswerIndex {
                    Group {
                        if selected == correctAnswerIndex {
                            Circle()
                                .stroke(Color.red, lineWidth: 8)
                                .frame(width: 80, height: 80)
                        } else {
                            Image(systemName: "xmark")
                                .font(.system(size: 60, weight: .bold))
                                .foregroundColor(.blue)
                        }
                    }
                    .opacity(0.8)
                    .transition(.scale.combined(with: .opacity))
                    .allowsHitTesting(false)
                }
            }
            .scaleEffect(appearAnimation ? 1.0 : 0.95)
            .opacity(appearAnimation ? 1.0 : 0)
            .onAppear {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    appearAnimation = true
                }
                presentTermIntroductionIfNeeded()
            }
            .sheet(item: $detail) { item in
                switch item {
                case .fullQuestion(let text):
                    QuestParityFullQuestionSheet(question: text, allowsTermLookup: allowsTermLookup, excludedTermIDs: excludedTermIDs)
                case .meaning(let term):
                    QuestParityQuestionTermLookupDestination(term: term)
                }
            }
            .alert("単語の意味を調べられます", isPresented: $showsTermIntroduction) {
                Button("わかった", role: .cancel) {}
            } message: {
                Text("問題文の青い下線のある単語をタップすると、意味を確認できます。\n説明画面のしおりボタンで用語をブックマークできます。説明を読んでいる間はタイマーが止まります。")
            }
            .onChange(of: shouldPresentTermIntroduction) { if $0 { presentTermIntroductionIfNeeded() } }
            .onChange(of: detail != nil || showsTermIntroduction) { onDetailPresentationChanged($0) }
            .onChange(of: question) { _ in detail = nil }
            .onDisappear { onDetailPresentationChanged(false) }
    }

    private var questionContent: some View {
        let content = QuestParityQuestionTextContent(question)
        return QuestParityQuizQuestionHeightLayout(maximumHeight: maximumHeight, hasTimerRow: insidePracticePanel) {
            // Measure both parts, but let only the conditions scroll.
            VStack(spacing: 0) {
                cardText(content)
                if let practicePresentation {
                    if practicePresentation.prompt.isEmpty {
                        Color.clear.frame(height: 32)
                    } else {
                        pinnedPrompt(practicePresentation.prompt)
                    }
                }
            }
            .fixedSize(horizontal: false, vertical: true)
            .hidden()
            VStack(spacing: 0) {
                ScrollView(.vertical) {
                    cardText(content)
                        .background(GeometryReader { geometry in
                            Color.clear
                                .onAppear { contentHeight = geometry.size.height }
                                .onChange(of: geometry.size.height) { contentHeight = $0 }
                        })
                        .frame(minHeight: practicePresentation == nil && !isOverflowing ? viewportHeight : 0)
                        .anchorPreference(key: PracticeConditionsBounds.self, value: .bounds) {
                            practicePresentation == nil ? nil : $0
                        }
                        .contentShape(Rectangle())
                        .simultaneousGesture(TapGesture().onEnded {
                            if isOverflowing && !allowsTermLookup { openFullQuestion() }
                        })
                }
                .id(question)
                .overlayPreferenceValue(PracticeConditionsBounds.self) { anchor in
                    if let anchor {
                        GeometryReader { proxy in
                            let conditions = proxy[anchor]
                            if conditions.maxY > proxy.size.height + 2 {
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundStyle(QuestParityQuestionCardStyle.accent)
                                    .frame(width: 18, height: 24)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                                    .allowsHitTesting(false)
                                    .accessibilityHidden(true)
                            }
                        }
                    }
                }
                .accessibilityElement(children: allowsTermLookup ? .contain : .ignore)
                .accessibilityLabel("問題")
                .accessibilityValue(question)
                if let practicePresentation, !practicePresentation.prompt.isEmpty {
                    pinnedPrompt(practicePresentation.prompt)
                } else if isOverflowing || practicePresentation != nil {
                    Button(action: openFullQuestion) {
                        Label("全文を表示", systemImage: "arrow.up.left.and.arrow.down.right")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(QuestParityQuestionCardStyle.accent)
                            .frame(maxWidth: .infinity, minHeight: 32)
                            .background(QuestParityQuestionCardStyle.codeBackground)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("quiz.question.showFullText")
                }
            }
            .background(GeometryReader { geometry in
                Color.clear
                    .onAppear { viewportHeight = geometry.size.height }
                    .onChange(of: geometry.size.height) { viewportHeight = $0 }
            })
        }
        .clipShape(RoundedRectangle(cornerRadius: insidePracticePanel ? 0 : 20))
    }

    private func cardText(_ content: QuestParityQuestionTextContent) -> some View {
        QuestParityQuestionCardText(content: content, excludedTermIDs: excludedTermIDs,
            onLookup: allowsTermLookup ? { detail = .meaning($0) } : nil,
            practicePresentation: practicePresentation)
    }

    private func pinnedPrompt(_ prompt: String) -> some View {
        HStack(spacing: 4) {
            Group {
                if allowsTermLookup {
                    QuestParityQuestionTermText(text: prompt, excludedTermIDs: excludedTermIDs) {
                        detail = .meaning($0)
                    }
                } else {
                    Text(QuestParityQuestionTextHighlighter.attributed(prompt))
                        .font(.system(size: 17, weight: .medium))
                        .foregroundStyle(Color("fontGray"))
                }
            }
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityIdentifier("quiz.question.prompt")
            Button(action: openFullQuestion) {
                Image(systemName: "arrow.up.left.and.arrow.down.right")
                    .font(.system(size: 16, weight: .semibold))
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .foregroundStyle(QuestParityQuestionCardStyle.accent)
            .accessibilityLabel("元の問題文を見る")
            .accessibilityIdentifier("quiz.question.originalText")
        }
        .padding(.leading, 18).padding(.trailing, 6).padding(.vertical, 6)
        .background(QuestParityQuestionCardStyle.codeBackground)
        .overlay(alignment: .top) { Divider() }
        .fixedSize(horizontal: false, vertical: true)
    }

    private func openFullQuestion() {
        detail = .fullQuestion(question)
    }

    private func presentTermIntroductionIfNeeded() {
        guard shouldPresentTermIntroduction else { return }
        // 閉じる前にアプリを終了しても、次回は同じ案内を繰り返さない。
        hasPresentedTermIntroduction = true
        showsTermIntroduction = true
    }

    private enum QuestParityQuestionDetail: Identifiable {
        case fullQuestion(String)
        case meaning(QuestParityGlossaryTerm)

        var id: String {
            switch self {
            case .fullQuestion(let text): return "full-\(text)"
            case .meaning(let term): return "term-\(term.id)"
            }
        }
    }
}

private struct PracticeConditionsBounds: PreferenceKey {
    static let defaultValue: Anchor<CGRect>? = nil
    static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) {
        value = nextValue() ?? value
    }
}

private struct QuestParityQuestionCardText: View {
    @Environment(\.insidePracticePanel) private var insidePracticePanel
    let content: QuestParityQuestionTextContent
    var excludedTermIDs: Set<String> = []
    var onLookup: ((QuestParityGlossaryTerm) -> Void)? = nil
    var practicePresentation: PracticeQuestionPresentation? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if let practicePresentation {
                PracticeQuestionConditions(presentation: practicePresentation, excludedTermIDs: excludedTermIDs,
                    onLookup: onLookup)
            } else {
                ForEach(Array(content.blocks.enumerated()), id: \.offset) { _, block in
                    switch block {
                    case .prose(let text):
                        if let onLookup {
                            QuestParityQuestionTermText(text: text, excludedTermIDs: excludedTermIDs, onLookup: onLookup)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .fixedSize(horizontal: false, vertical: true)
                        } else {
                            Text(QuestParityQuestionTextHighlighter.attributed(text))
                                .font(.system(size: questParitySmallDevice() ? 16 : 17, weight: .medium))
                                .foregroundColor(Color("fontGray"))
                                .lineSpacing(6)
                                .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    case .code(let lines):
                        codeBlock(lines)
                    }
                }
            }
            if practicePresentation == nil, onLookup != nil, content.blocks.contains(where: { block in
                if case .prose(let text) = block { return QuestParityQuestionTermLookup.matches(in: text).contains { !excludedTermIDs.contains($0.term.id) } }
                return false
            }) {
                Label("青い下線の単語をタップで確認", systemImage: "hand.point.up.left")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 18)
        .padding(.top, insidePracticePanel ? 0 : 15)
        .padding(.bottom, 15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixedSize(horizontal: false, vertical: true)
    }

    private func codeBlock(_ lines: [String]) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                Text(line.isEmpty ? " " : line)
                    .font(.system(size: questParitySmallDevice() ? 13 : 14, weight: .medium, design: .monospaced))
                    .foregroundColor(Color("fontGray"))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(QuestParityQuestionCardStyle.codeBackground, in: RoundedRectangle(cornerRadius: 10))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 1.5)
                .fill(QuestParityQuestionCardStyle.accent)
                .frame(width: 3)
                .padding(.vertical, 8)
        }
    }
}

private struct QuestParityFullQuestionSheet: View {
    let question: String
    var allowsTermLookup = false
    var excludedTermIDs: Set<String> = []
    @State private var selectedTerm: QuestParityGlossaryTerm?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("問題文")
                    .font(.headline)
                    .foregroundStyle(Color("fontGray"))
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                Button(action: { dismiss() }) {
                    Text("閉じる").frame(minHeight: 44)
                }
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(QuestParityQuestionCardStyle.accent)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            ScrollView(.vertical) {
                QuestParityQuestionCardText(content: QuestParityQuestionTextContent(question),
                                 excludedTermIDs: excludedTermIDs,
                                 onLookup: allowsTermLookup ? { selectedTerm = $0 } : nil)
            }
        }
        .background(Color.white.ignoresSafeArea())
        .presentationDragIndicator(.visible)
        .sheet(item: $selectedTerm) { QuestParityQuestionTermLookupDestination(term: $0) }
    }
}

private enum QuestParityQuestionCardStyle {
    static let accent = Color(red: 0.13, green: 0.52, blue: 0.86)
    static let keyword = Color(red: 0.07, green: 0.40, blue: 0.72)
    static let negative = Color(red: 0.86, green: 0.22, blue: 0.24)
    static let codeBackground = Color(red: 0.95, green: 0.97, blue: 0.99)
}

/// 改行区切りの問題文を、文章と擬似コードのブロックに分ける。
struct QuestParityQuestionTextContent {
    enum QuestParityBlock {
        case prose(String)
        case code([String])
    }

    let blocks: [QuestParityBlock]

    init(_ question: String) {
        let lines = question.components(separatedBy: "\n")
        var blocks: [QuestParityBlock] = []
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
                                      "endwhile", "else", "整数型", "実数型", "文字列型", "論理型", "○", "/*", "//"]

    private static func looksLikeCode(_ line: String) -> Bool {
        if line.hasPrefix("  ") || line.hasPrefix("\t") { return true }
        return codeMarkers.contains { line.contains($0) }
    }
}

/// 「」で囲まれた用語と、否定形で問う語句（〜でないもの 等）を強調する。
enum QuestParityQuestionTextHighlighter {
    private static let negativePattern = try? NSRegularExpression(
        pattern: "(ではない|でない|しない|されない|含まれない|当てはまらない|該当しない|誤っている|誤った|誤り|不適切な|不適切|適切でない|正しくない)(?=(もの(?!とす)|のは|はどれ|記述|説明|組合せ|選択肢|例))"
    )
    private static let keywordPattern = try? NSRegularExpression(pattern: "「[^「」]{1,30}」")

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
            result[attributedRange].foregroundColor = QuestParityQuestionCardStyle.keyword
            result[attributedRange].font = .system(size: questParitySmallDevice() ? 16 : 17, weight: .bold)
        }
        for match in negativeRanges(in: text) {
            guard let stringRange = Range(match, in: text),
                  let attributedRange = Range(stringRange, in: result) else { continue }
            result[attributedRange].foregroundColor = QuestParityQuestionCardStyle.negative
            result[attributedRange].font = .system(size: questParitySmallDevice() ? 16 : 17, weight: .heavy)
            result[attributedRange].underlineStyle = .single
        }
        return result
    }

    static func lookupAttributed(_ text: String) -> NSMutableAttributedString {
        let size: CGFloat = questParitySmallDevice() ? 16 : 17
        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = 6
        let result = NSMutableAttributedString(string: text, attributes: [
            .font: UIFont.systemFont(ofSize: size, weight: .medium),
            .foregroundColor: UIColor(named: "fontGray") ?? .darkGray,
            .paragraphStyle: paragraph
        ])
        let range = NSRange(text.startIndex..., in: text)
        for match in keywordPattern?.matches(in: text, range: range) ?? [] {
            result.addAttributes([
                .foregroundColor: UIColor(QuestParityQuestionCardStyle.keyword),
                .font: UIFont.systemFont(ofSize: size, weight: .bold)
            ], range: match.range)
        }
        for range in negativeRanges(in: text) {
            result.addAttributes([
                .foregroundColor: UIColor(QuestParityQuestionCardStyle.negative),
                .font: UIFont.systemFont(ofSize: size, weight: .heavy),
                .underlineStyle: NSUnderlineStyle.single.rawValue
            ], range: range)
        }
        return result
    }
}

