import Foundation

/// Keep source indices intact for judging, explanations, bookmarks, and review records.
enum PracticeReadingChoicePolicy {
    static func indices(for question: QuizQuestion, questionHeight: CGFloat,
                        availableQuestionHeight: CGFloat, selectedIndex: Int? = nil) -> [Int] {
        let all = Array(question.choices.indices)
        guard all.count == 4, all.contains(question.correctAnswerIndex),
              questionHeight > max(150, availableQuestionHeight),
              !hasLinkedChoices(question) else { return all }
        let removable = all.filter { $0 != question.correctAnswerIndex && $0 != selectedIndex }
        // A stable choice per question prevents options changing on redraw or returning to a question.
        let omitted = removable.max { fingerprint(question, index: $0) < fingerprint(question, index: $1) }
        return all.filter { $0 != omitted }
    }

    private static func fingerprint(_ question: QuizQuestion, index: Int) -> UInt64 {
        (question.question + "|" + question.choices[index]).utf8.reduce(UInt64(14695981039346656037)) {
            ($0 ^ UInt64($1)) &* 1099511628211
        }
    }

    private static func hasLinkedChoices(_ question: QuizQuestion) -> Bool {
        // In the stem, 上記売上原価 refers to a given amount. In an answer, 上記 can refer to other answers.
        if question.choices.contains(where: { $0.contains("上記") }) { return true }
        let text = ([question.question, question.explanation] + question.choices).joined(separator: "\n")
        let pattern = #"選択肢|[①-④]|[ア-エA-D]\s*[〜～~－と-]\s*[ア-エA-D]|上記(?!の?(?:売上原価|金額|取引|仕訳|条件|資料|残高))|以上の|両方|どちらも|いずれも|(?:すべて|全て).{0,3}(?:正し|誤)|該当なし|いずれでもない"#
        return text.range(of: pattern, options: .regularExpression) != nil
    }
}

// MARK: - UIKit measurement
import SwiftUI
import UIKit

struct PracticeReadingPlan {
    let choiceIndices: [Int]
    let presentation: PracticeQuestionPresentation?
    let stageHeights: ClosedRange<CGFloat>

    static func monsterSize(isPad: Bool) -> CGFloat { isPad ? 144 : 112 }

    static func make(for question: QuizQuestion, geometry: GeometryProxy, background: String,
                     selectedIndex: Int?, showsOriginal: Bool = false) -> Self {
        let width = geometry.size.width
        let availableHeight = geometry.size.height
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        let metrics = QuestParityQuizBattleLayoutMetrics(availableHeight: availableHeight, isPad: isPad)
        let floor = QuizPracticeGround.position(for: background)
        let insets = geometry.safeAreaInsets
        let normalStage = floor.map {
            metrics.stageHeight(groundPosition: $0, topInset: insets.top, bottomInset: insets.bottom)
        } ?? (monsterSize(isPad: isPad) + 18)
        let questionWidth = max(1, width - 32 - 36)
        let content = QuestParityQuestionTextContent(question.question)
        let heights = content.blocks.map { block -> CGFloat in
            switch block {
            case .prose(let text):
                return measuredHeight(QuestParityQuestionTextHighlighter.lookupAttributed(text), width: questionWidth)
            case .code(let lines):
                return measuredHeight(attributed(lines.joined(separator: "\n"), size: 14, spacing: 0),
                                      width: max(1, questionWidth - 24)) + 20
            }
        }
        // 36pt timer row and 15pt inset under the question.
        let cardInsets: CGFloat = 36 + 15
        var questionHeight = heights.reduce(0, +) + CGFloat(max(0, heights.count - 1)) * 10 + cardInsets + 24
        let answerWidth = max(1, width - 32 - 28 - 36)
        let answersHeight = question.choices.reduce(CGFloat(16 + max(0, question.choices.count - 1) * (isPad ? 16 : 12))) {
            let text = attributed($1, size: fontSize(for: $1, isIPad: isPad), spacing: 3)
            return $0 + max(isPad ? 72 : 56, measuredHeight(text, width: answerWidth) + ($1.count >= 40 ? 24 : 28))
        }
        // Header 46, ally HP 44, four 8pt gaps, and the 8pt bottom inset.
        let space = availableHeight - 130 - answersHeight
        var presentation = showsOriginal ? nil : PracticeQuestionPresentation.make(for: question,
            overflowing: questionHeight > max(150, space - normalStage))
        if var parts = presentation {
            let promptHeight = measuredHeight(QuestParityQuestionTextHighlighter.lookupAttributed(parts.prompt),
                                              width: max(1, width - 104))
            if promptHeight > 80 {
                // Keep the table even when the prompt cannot fit in the fixed footer.
                parts = PracticeQuestionPresentation(blocks: parts.blocks + [.prose(parts.prompt)], prompt: "")
                presentation = parts
            }
            let footer: CGFloat = parts.prompt.isEmpty ? 32 : max(44, promptHeight) + 12
            questionHeight = cardInsets + footer + CGFloat(max(0, parts.blocks.count - 1)) * 9
            for block in parts.blocks {
                switch block {
                case .prose(let text):
                    questionHeight += measuredHeight(QuestParityQuestionTextHighlighter.lookupAttributed(text), width: questionWidth)
                case .amounts(let rows):
                    questionHeight += CGFloat(rows.count) * 26 + 16
                case .table(let columns, let rows):
                    let cellWidth = max(1, (questionWidth + 6) / CGFloat(columns.count) - 6)
                    for (index, row) in ([columns] + rows).enumerated() {
                        let height = row.map {
                            measuredHeight(attributed($0, size: index == 0 ? 13 : 15, spacing: 0), width: cellWidth)
                        }.max() ?? 0
                        questionHeight += height + (index == 0 ? 11 : 9)
                    }
                }
            }
        }
        let compact = questionHeight > space - normalStage
        let size = compact ? (isPad ? CGFloat(112) : 82) : monsterSize(isPad: isPad)
        let stage = compact ? min(normalStage, size + 16) : normalStage
        let maximumStage = QuizPracticeGround.sourcePosition(for: background).map {
            metrics.stageHeight(groundPosition: $0, topInset: insets.top, bottomInset: insets.bottom)
        } ?? (QuestParityQuizBattleLayoutMetrics.practiceMonsterSize(
            width: width, height: availableHeight, isPad: isPad) + 18)
        let indices = PracticeReadingChoicePolicy.indices(for: question, questionHeight: questionHeight,
            availableQuestionHeight: space - stage, selectedIndex: selectedIndex)
        return Self(choiceIndices: indices, presentation: presentation, stageHeights: stage...max(stage, maximumStage))
    }

    private static let measurements: NSCache<NSString, NSNumber> = {
        let cache = NSCache<NSString, NSNumber>()
        cache.countLimit = 128
        return cache
    }()

    private static func measuredHeight(_ text: NSAttributedString, width: CGFloat) -> CGFloat {
        guard text.length > 0 else { return 0 }
        let font = text.attribute(.font, at: 0, effectiveRange: nil) as? UIFont
        let paragraph = text.attribute(.paragraphStyle, at: 0, effectiveRange: nil) as? NSParagraphStyle
        let key = "\(width)|\(font?.fontName ?? "")|\(font?.pointSize ?? 0)|\(paragraph?.lineSpacing ?? 0)|\(text.string)" as NSString
        if let cached = measurements.object(forKey: key) { return CGFloat(cached.doubleValue) }
        let height = ceil(text.boundingRect(with: CGSize(width: width, height: .greatestFiniteMagnitude),
                                           options: [.usesLineFragmentOrigin, .usesFontLeading], context: nil).height)
        measurements.setObject(NSNumber(value: Double(height)), forKey: key)
        return height
    }

    private static func attributed(_ text: String, size: CGFloat, spacing: CGFloat) -> NSAttributedString {
        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = spacing
        return NSAttributedString(string: text, attributes: [.font: UIFont.systemFont(ofSize: size, weight: .medium),
                                                            .paragraphStyle: paragraph])
    }
}

/// The answer stack keeps its natural height unless the answers alone would cover the question.
struct PracticeAnswerArea<Answers: View>: View {
    @ViewBuilder var answers: () -> Answers

    var body: some View {
        ViewThatFits(in: .vertical) {
            answers().fixedSize(horizontal: false, vertical: true)
            ScrollView(.vertical) { answers() }
        }
    }
}
