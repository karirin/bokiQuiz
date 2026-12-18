import Foundation

enum GlossaryField: String, CaseIterable {
    case foundation = "簿記の基礎"
    case financial = "財務会計"
    case management = "工業簿記・原価計算"
}
enum GlossaryCategory: String, CaseIterable, Identifiable {
    case foundation = "基本のしくみ"
    case journal = "仕訳・勘定科目"
    case books = "帳簿・伝票"
    case closing = "決算・財務諸表"
    case commercial = "2級商業簿記"
    case costing = "工業簿記・原価計算"
    var id: String { rawValue }
    var field: GlossaryField {
        switch self {
        case .foundation, .journal, .books: return .foundation
        case .closing, .commercial: return .financial
        case .costing: return .management
        }
    }
}

struct GlossaryTerm: Identifiable, Hashable {
    let id: String
    let term: String
    /// ひらがなの読み。並び替えと検索に使う。
    let reading: String
    let category: GlossaryCategory
    /// 一文の定義。
    let summary: String
    /// 補足の解説。なければ空。
    let detail: String

    init(_ id: String, _ term: String, _ reading: String, _ category: GlossaryCategory,
         _ summary: String, _ detail: String = "") {
        self.id = id
        self.term = term
        self.reading = reading
        self.category = category
        self.summary = summary
        self.detail = detail
    }

    static func == (lhs: GlossaryTerm, rhs: GlossaryTerm) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }

    /// 一覧の見出し。英数字で始まる用語はその文字、それ以外は読みの最初のかな（清音）。
    var indexKey: String {
        guard let first = term.first else { return "#" }
        if first.isASCII, first.isLetter || first.isNumber { return String(first).uppercased() }
        guard let kana = reading.first else { return "#" }
        return Self.withoutVoicing(String(kana))
    }

    /// 数字 → 英字 → かなの順に並べる。かなは濁点・半濁点を無視して五十音順にする。
    fileprivate var sortKey: (Int, String, String) {
        guard let first = term.first else { return (3, reading, reading) }
        if first.isASCII, first.isNumber { return (0, term, term) }
        if first.isASCII, first.isLetter { return (1, term.uppercased(), term) }
        return (2, Self.withoutVoicing(reading), reading)
    }

    /// 「が」を「か」、「ぱ」を「は」のように、濁点・半濁点を外す。
    private static func withoutVoicing(_ text: String) -> String {
        let scalars = text.decomposedStringWithCanonicalMapping.unicodeScalars
            .filter { $0.value != 0x3099 && $0.value != 0x309A }
        return String(String.UnicodeScalarView(scalars)).precomposedStringWithCanonicalMapping
    }
}

struct GlossarySection: Identifiable {
    let key: String
    let terms: [GlossaryTerm]
    var id: String { key }
}

enum Glossary {
    static let all: [GlossaryTerm] = bookkeepingTerms.sorted { lhs, rhs in
        let l = lhs.sortKey, r = rhs.sortKey
        if l.0 != r.0 { return l.0 < r.0 }
        // 英字の用語は「ISO 9001」が「ISO 14001」より前に来るよう、数字を数として比べる。
        if l.0 == 1, l.1 != r.1 { return l.1.localizedStandardCompare(r.1) == .orderedAscending }
        return (l.1, l.2) < (r.1, r.2)
    }

    private static let byID = Dictionary(uniqueKeysWithValues: all.map { ($0.id, $0) })

    static func term(_ id: String) -> GlossaryTerm? { byID[id] }

    static func terms(in category: GlossaryCategory) -> [GlossaryTerm] {
        all.filter { $0.category == category }
    }

    static func sections(_ terms: [GlossaryTerm]) -> [GlossarySection] {
        var sections: [GlossarySection] = []
        for term in terms {
            if sections.last?.key == term.indexKey {
                sections[sections.count - 1] = GlossarySection(key: term.indexKey,
                                                               terms: sections[sections.count - 1].terms + [term])
            } else {
                sections.append(GlossarySection(key: term.indexKey, terms: [term]))
            }
        }
        return sections
    }

    /// 用語名・読み・定義から探す。カタカナで入力しても読みに当たる。
    static func search(_ query: String, subscribed: Bool = false) -> [GlossaryTerm] {
        let needle = normalized(query)
        guard !needle.isEmpty else { return [] }
        let hits = all.filter {
            normalized($0.term).contains(needle) || $0.reading.contains(needle)
                || (LearningLibraryAccessPolicy.canReadTerm($0.id, subscribed: subscribed)
                    && normalized($0.summary).contains(needle))
        }
        // 用語名・読みで当たったものを先に出す。
        return hits.sorted { lhs, rhs in
            let l = normalized(lhs.term).hasPrefix(needle) || lhs.reading.hasPrefix(needle)
            let r = normalized(rhs.term).hasPrefix(needle) || rhs.reading.hasPrefix(needle)
            return l && !r
        }
    }

    /// 全角英数を半角に、カタカナをひらがなにそろえ、小文字にする。
    static func normalized(_ text: String) -> String {
        let width = text.applyingTransform(.fullwidthToHalfwidth, reverse: false) ?? text
        let kana = width.applyingTransform(.hiraganaToKatakana, reverse: true) ?? width
        return kana.lowercased().trimmingCharacters(in: .whitespaces)
    }

    /// この用語が問題文・選択肢・解説に出てくる問題。英字の用語は前後が英字でないときだけ当てる。
    static func relatedQuestions(for term: GlossaryTerm) -> [QuizQuestion] {
        let word = term.term
        let isASCII = word.unicodeScalars.allSatisfy(\.isASCII)
        return QuestionBankReviewCatalog.allQuestions.filter { question in
            guard question.hasValidAnswer else { return false }
            let texts = [question.question, question.explanation] + question.choices
            return texts.contains { contains(word, in: $0, wordBoundary: isASCII) }
        }
    }

    private static func contains(_ word: String, in text: String, wordBoundary: Bool) -> Bool {
        guard wordBoundary else { return text.contains(word) }
        var searchRange = text.startIndex..<text.endIndex
        while let found = text.range(of: word, options: .caseInsensitive, range: searchRange) {
            let before = found.lowerBound > text.startIndex ? text[text.index(before: found.lowerBound)] : nil
            let after = found.upperBound < text.endIndex ? text[found.upperBound] : nil
            let isLetter: (Character?) -> Bool = { $0.map { $0.isASCII && $0.isLetter } ?? false }
            if !isLetter(before), !isLetter(after) { return true }
            searchRange = found.upperBound..<text.endIndex
        }
        return false
    }
}
