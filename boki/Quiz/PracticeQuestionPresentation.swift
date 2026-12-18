import Foundation

/// A display-only representation. Quiz identity, choices, lookup exclusions and the full-text sheet use the source.
struct PracticeQuestionPresentation {
    enum Block: Equatable {
        case prose(String)
        case table([String], [[String]])
        case amounts([[String]])
    }
    let blocks: [Block]
    let prompt: String

    static let inventoryID = "boki-chatgpt-20261007-g3-books-066"
    static let salesReturnID = "boki-chatgpt-20261007-g3-closing-practice-070"

    static func make(for question: QuizQuestion, overflowing: Bool = false) -> Self? {
        if let reviewed = reviewed(question) { return reviewed }
        let text = question.question
        // Short prose should not acquire a footer just because the device is large.
        guard overflowing || text.count >= 100 ||
                (text.count >= 65 && text.filter({ $0 == "円" }).count >= 4) else { return nil }
        if let split = splitProse(text) { return split }
        // If the question itself is long, preserve its position and give the entire card to scrolling.
        guard !text.contains("\n"), let parts = sentences(in: text), parts.count > 1 else { return nil }
        return Self(blocks: parts.flatMap { figures(in: $0) ?? [.prose($0)] }, prompt: "")
    }

    // A single prompt can precede trailing assumptions such as the tax treatment.
    static func splitProse(_ text: String) -> Self? {
        guard !text.contains("\n"), let sentences = sentences(in: text), sentences.count > 1 else { return nil }
        let candidates = sentences.indices.filter { isPrompt(sentences[$0]) }
        guard candidates.count == 1, let index = candidates.first else { return nil }
        var conditions = sentences
        var prompt = conditions.remove(at: index)
        if prompt.count > 40, let comma = prompt.lastIndex(of: "、") {
            let prefix = String(prompt[...comma])
            if ["場合、", "とき、", "すると、", "として、", "なら、", "後、", "とすれば、", "とした場合、"].contains(where: prefix.hasSuffix) {
                conditions.insert(prefix, at: index)
                prompt.removeFirst(prefix.count)
            }
        }
        guard prompt.count <= 40 else { return nil }
        let blocks = conditions.flatMap { sentence -> [Block] in
            if let table = figures(in: sentence) { return table }
            return [.prose(sentence)]
        }
        return Self(blocks: blocks, prompt: prompt)
    }

    private static func isPrompt(_ sentence: String) -> Bool {
        if sentence.hasSuffix("？") || sentence.hasSuffix("?") { return true }
        return ["どれか。", "どれですか。", "いくらか。", "いくらですか。", "求めなさい。", "選びなさい。",
                "どうなるか。", "どう変わるか。", "するか。", "生じるか。", "いくつか。", "いつか。",
                "何個か。", "何時間か。", "何kgか。", "何％か。", "どちらか。"].contains(where: sentence.hasSuffix)
    }

    /// Keep quoted example entries intact. Reject unbalanced pairs instead of guessing.
    private static func sentences(in text: String) -> [String]? {
        let pairs: [Character: Character] = ["「":"」", "『":"』", "（":"）", "【":"】", "〔":"〕", "(":")"]
        var closing: [Character] = []
        var sentences: [String] = []
        var current = ""
        for c in text {
            if let close = pairs[c] { closing.append(close) }
            else if pairs.values.contains(c), closing.popLast() != c { return nil }
            if closing.isEmpty, "①②③④⑤⑥⑦⑧⑨⑩".contains(c), current.last == "、" {
                sentences.append(current)
                current = ""
            }
            current.append(c)
            if closing.isEmpty, "。？?".contains(c) {
                sentences.append(current)
                current = ""
            }
        }
        guard closing.isEmpty else { return nil }
        if !current.isEmpty { sentences.append(current) }
        return sentences
    }

    // Accept only complete lists of labelled amounts or standard-cost calculations.
    // A number with no unit, a nested qualification or an unmatched clause stays in prose.
    private static let figure = try! NSRegularExpression(
        pattern: #"^([一-龥々ァ-ヶーA-Za-z・の及び]{1,18})(?:は)?((?:[0-9]+(?:\.[0-9]+)?(?:kg|時間|個)×)?[0-9]+(?:,[0-9]{3})*(?:\.[0-9]+)?(?:万円|千円|円|％|%|kg|個|時間|台|年)(?:（(?:借方|貸方)）)?)$"#)

    private static func figures(in sentence: String) -> [Block]? {
        guard sentence.contains("、"), !sentence.contains("「"), !sentence.contains("〔") else { return nil }
        var clauses = sentence.components(separatedBy: "、")
        guard clauses.count >= 3 else { return nil }
        var result: [Block] = []
        if let first = clauses.first, ["は", "では", "において", "で", "現在", "について"].contains(where: first.hasSuffix) {
            let introduction = clauses.removeFirst()
            result.append(.prose(introduction + (introduction.hasSuffix("は") ? "次のとおり。" : "、")))
        }
        guard clauses.count >= 3 else { return nil }
        var rows: [[String]] = []
        for (index, raw) in clauses.enumerated() {
            var clause = raw
            if index == clauses.count - 1 {
                guard let ending = ["であった。", "である。", "だった。", "とする。", "。"].first(where: clause.hasSuffix) else { return nil }
                clause.removeLast(ending.count)
            }
            guard let match = figure.firstMatch(in: clause, range: NSRange(clause.startIndex..., in: clause)),
                  let label = Range(match.range(at: 1), in: clause),
                  let value = Range(match.range(at: 2), in: clause) else { return nil }
            rows.append([String(clause[label]), String(clause[value])])
        }
        let header = rows.allSatisfy { $0[1].contains("円") } ? "金額" : "数値"
        result.append(.table(["項目", header], rows))
        return result
    }
}

// MARK: - SwiftUI
import SwiftUI
import UIKit

struct PracticeQuestionConditions: View {
    let presentation: PracticeQuestionPresentation
    var excludedTermIDs: Set<String> = []
    var onLookup: ((QuestParityGlossaryTerm) -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            ForEach(presentation.blocks.indices, id: \.self) { index in
                switch presentation.blocks[index] {
                case .prose(let text):
                    prose(text)
                case .amounts(let rows):
                    VStack(alignment: .leading, spacing: 5) {
                        ForEach(rows.indices, id: \.self) { row in
                            HStack(spacing: 8) {
                                prose(rows[row][0])
                                Text(rows[row][1]).monospacedDigit().fixedSize()
                            }
                        }
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("fontGray"))
                    .padding(.horizontal, 12).padding(.vertical, 8)
                    .background(Color.blue.opacity(0.055), in: RoundedRectangle(cornerRadius: 10))
                case .table(let columns, let rows):
                    ledger(columns, rows: rows)
                }
            }
        }
    }

    private func ledger(_ columns: [String], rows: [[String]]) -> some View {
        Grid(horizontalSpacing: 6, verticalSpacing: 0) {
            GridRow {
                ForEach(columns.indices, id: \.self) { column in
                    Text(columns[column])
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: column == 0 ? .leading : .trailing)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.vertical, 5)
                }
            }
            Divider().gridCellUnsizedAxes(.horizontal)
            ForEach(rows.indices, id: \.self) { row in
                GridRow {
                    ForEach(columns.indices, id: \.self) { column in
                        Text(rows[row][column])
                            .font(.system(size: 15, weight: .medium))
                            .monospacedDigit()
                            .foregroundStyle(Color("fontGray"))
                            .frame(maxWidth: .infinity, alignment: column == 0 ? .leading : .trailing)
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(.vertical, 4)
                    }
                }
                .accessibilityElement(children: .combine)
                Divider().gridCellUnsizedAxes(.horizontal)
            }
        }
        .accessibilityIdentifier("quiz.question.conditionsTable")
    }
    @ViewBuilder private func prose(_ text: String) -> some View {
        if let onLookup {
            QuestParityQuestionTermText(text: text, excludedTermIDs: excludedTermIDs, onLookup: onLookup)
                .fixedSize(horizontal: false, vertical: true)
        } else {
            Text(text).font(.system(size: 16, weight: .medium))
                .foregroundStyle(Color("fontGray")).lineSpacing(6)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#if DEBUG
/// Uses production components with local answers; no learning or account records are written.
struct PracticeReadingPreview: View {
    @State private var sample = 0
    @State private var showsOriginal = false

    private var question: QuizQuestion {
        let bank: [QuizQuestion]
        let id: String
        switch sample {
        case 0:
            bank = ChatGPTBookkeeping2026Questions.grade3Books
            id = PracticeQuestionPresentation.inventoryID
        case 1:
            bank = ChatGPTBookkeeping2026Questions.grade3ClosingPractice
            id = PracticeQuestionPresentation.salesReturnID
        case 2:
            bank = grade3ClosingComprehensiveQuestions
            id = "n3-closing-comprehensive-127"
        case 3:
            bank = ChatGPTBookkeeping2026Questions.grade3Foundation
            id = "boki-chatgpt-20261007-g3-foundation-100"
        case 4:
            bank = ChatGPTBookkeeping2026Questions.grade3BooksPractice
            id = "boki-chatgpt-20261007-g3-books-practice-002"
        default:
            bank = ChatGPTBookkeeping2026Questions.grade3ClosingPractice
            id = "boki-chatgpt-20261007-g3-closing-practice-020"
        }
        return bank.first { $0.id == id }!
    }
    private var background: String { sample == 0 ? "itStrategyBackground" : "itTechnologyBackground" }
    private var monster: String { sample == 0 ? "itStrategyMonster1" : "itTechnologyMonster1" }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Picker("確認する問題", selection: $sample) {
                    Text("商品有高帳").tag(0)
                    Text("売上返品").tag(1)
                    Text("残高").tag(2)
                    Text("取引").tag(3)
                    Text("精算").tag(4)
                    Text("決算").tag(5)
                }.pickerStyle(.menu)
                Button(showsOriginal ? "改善後" : "変更前") { showsOriginal.toggle() }
                    .font(.system(size: 13, weight: .semibold))
                    .frame(minHeight: 44)
            }
            .padding(.horizontal, 12)
            .background(Color(.systemBackground))
            PracticeGroundingPreview(sampleQuestion: question, showsOriginal: showsOriginal,
                                     background: background, monster: monster)
                .id("\(sample)-\(showsOriginal)")
        }
        .toolbar(.hidden, for: .navigationBar)
        .task {
            guard ProcessInfo.processInfo.arguments.contains("-PracticeReadingCapture") else { return }
            do {
                // A cold launch can block the main thread until after the first sleep expires.
                // Allow a second run-loop turn for the staggered answer animations.
                try await Task.sleep(nanoseconds: 1_500_000_000)
                try await Task.sleep(nanoseconds: 1_500_000_000)
                let examples = ["01-inventory", "02-sales-return", "03-balances", "04-transactions", "05-travel", "06-closing"]
                for (index, name) in examples.enumerated() {
                    sample = index
                    try await Task.sleep(nanoseconds: 1_800_000_000)
                    try saveFrame(name)
                    try await captureScrolled(name + "-end")
                }
                sample = 2
                print("PRACTICE_READING_CAPTURE_COMPLETE")
            } catch { print("PRACTICE_READING_CAPTURE_FAILED: \(error)") }
        }
    }

    @MainActor private func captureScrolled(_ name: String) async throws {
        func conditions(in view: UIView) -> UIScrollView? {
            if let scroll = view as? UIScrollView, scroll.isScrollEnabled,
               scroll.contentSize.height > scroll.bounds.height + 1, scroll.bounds.height > 50 {
                return scroll
            }
            for child in view.subviews {
                if let found = conditions(in: child) { return found }
            }
            return nil
        }
        guard let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene,
              let window = scene.windows.first(where: \.isKeyWindow) else { throw CocoaError(.fileWriteUnknown) }
        let scroll = conditions(in: window)
        if let scroll {
            scroll.setContentOffset(CGPoint(x: 0, y: scroll.contentSize.height - scroll.bounds.height), animated: false)
        }
        try await Task.sleep(nanoseconds: 400_000_000)
        try saveFrame(name)
        scroll?.setContentOffset(.zero, animated: false)
    }

    @MainActor private func saveFrame(_ name: String) throws {
        guard let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene,
              let window = scene.windows.first(where: \.isKeyWindow) else { throw CocoaError(.fileWriteUnknown) }
        let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("PracticeReadingVerification", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let data = UIGraphicsImageRenderer(bounds: window.bounds).pngData { _ in
            window.drawHierarchy(in: window.bounds, afterScreenUpdates: true)
        }
        try data.write(to: directory.appendingPathComponent("\(name).png"))
    }
}
#endif
