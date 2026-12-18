import Foundation

// Fixture bank isolates search and revision behavior from SwiftUI view construction.
enum QuestionBankReviewCatalog {
    static let allQuestions = [
        QuizQuestion(question: "売掛金を現金で回収した。", choices: ["現金／売掛金", "売掛金／現金"], correctAnswerIndex: 0, explanation: "資産の振替です。"),
        QuizQuestion(question: "将来の税負担を軽減する資産は？", choices: ["繰延税金資産", "繰延税金負債"], correctAnswerIndex: 0, explanation: "繰延税金資産は回収可能性を考慮します。"),
        QuizQuestion(question: "壊れた問題", choices: [], correctAnswerIndex: 3, explanation: "")
    ]
}

@main
struct LearningLibraryTests {
    static func main() {
        precondition(Glossary.all.count == 200)
        precondition(Set(Glossary.all.map(\.id)).count == Glossary.all.count)
        precondition(Set(Glossary.all.map(\.term)).count == Glossary.all.count)
        for term in Glossary.all {
            precondition(!term.term.isEmpty && !term.reading.isEmpty)
            precondition(!term.summary.isEmpty && !term.detail.isEmpty)
            precondition(term.reading.range(of: "^[ぁ-ゖー]+$", options: .regularExpression) != nil)
            precondition(Glossary.term(term.id) == term)
        }
        precondition(LearningLibraryAccessPolicy.freeGlossaryTermIDs.count == 50)
        precondition(LearningLibraryAccessPolicy.freeGlossaryTermIDs.isSubset(of: Set(Glossary.all.map(\.id))))
        for category in GlossaryCategory.allCases {
            precondition(!Glossary.terms(in: category).isEmpty)
            precondition(Glossary.terms(in: category).contains { LearningLibraryAccessPolicy.canReadTerm($0.id, subscribed: false) })
        }
        precondition(Glossary.search("ウリカケキン").contains { $0.term == "売掛金" })
        precondition(Glossary.search("売掛").contains { $0.term == "売掛金" })
        precondition(Glossary.search("デンシキロクサイケン").contains { $0.id == "boki.079" })
        precondition(Glossary.search("ゲンキンスイトウチョウ").contains { $0.id == "boki.100" })
        precondition(Glossary.search("ゼンブゲンカケイサン").contains { $0.id == "boki.196" })
        precondition(Glossary.search("ＣＶＰ").contains { $0.id == "boki.197" })
        let taxAsset = Glossary.term("boki.159")!
        precondition(Glossary.relatedQuestions(for: taxAsset).count == 1)
        precondition(!LearningLibraryAccessPolicy.canReadTerm(taxAsset.id, subscribed: false))
        precondition(LearningLibraryAccessPolicy.canReadTerm(taxAsset.id, subscribed: true))
        precondition(!Glossary.search("軽減効果").contains { $0.id == taxAsset.id })
        precondition(Glossary.search("軽減効果", subscribed: true).contains { $0.id == taxAsset.id })
        let sections = Glossary.sections(Glossary.all)
        precondition(sections.flatMap(\.terms) == Glossary.all)
        precondition(Set(sections.map(\.id)).count == sections.count)
        let receivable = Glossary.all.first { $0.term == "売掛金" }!
        precondition(Glossary.relatedQuestions(for: receivable).count == 1)
        precondition(LearningLibraryAccessPolicy.canToggleBookmark(count: 9, isBookmarked: false, subscribed: false))
        precondition(!LearningLibraryAccessPolicy.canToggleBookmark(count: 10, isBookmarked: false, subscribed: false))
        precondition(LearningLibraryAccessPolicy.canToggleBookmark(count: 10, isBookmarked: true, subscribed: false))
        precondition(LearningLibraryAccessPolicy.canToggleBookmark(count: 100, isBookmarked: false, subscribed: true))

        let saved = QuizQuestion(id: "boki-fixed", question: "売上原価は？", choices: ["290,000円", "310,000円"], correctAnswerIndex: 0, explanation: "旧説明", sourceQuizLevel: "itBasic")
        var current = saved
        current.choices.swapAt(0, 1); current.correctAnswerIndex = 1
        current.explanation = "期首20,000＋当期仕入300,000−期末30,000＝290,000円。"
        let index = ReviewQuestionRevisionIndex(entries: [.init(sourceLevel: "itBasic", question: current)])
        precondition(index.updated(saved).correctAnswerIndex == 1)
        precondition(index.updated(saved).explanation == current.explanation)
        var other = saved; other.sourceQuizLevel = "infoBasic"
        precondition(index.updated(other) == other, "Do not apply a different course's revision")
        precondition(!ReviewStorageKey.isValid("bank/part"))
        precondition(ReviewStorageKey.isValid("remote-node"))

        let problem = "商品を掛けで仕入れた。商品売買は三分法で記帳し、消費税は考慮しない。"
        let parsed = QuizQuestionPremises(question: problem)
        precondition(parsed.badges == ["三分法", "消費税なし"])
        precondition(parsed.text == "商品を掛けで仕入れた。")
        let complex = "商品の返品はなく、消費税は考慮しない。仕訳を選べ。"
        precondition(QuizQuestionPremises(question: complex).text == "商品の返品はない。仕訳を選べ。")
        precondition(QuizQuestionPremises(question: "消費税は考慮しない。").text == "消費税は考慮しない。", "Never strip an entire question")
        print("PASS: bookkeeping glossary, free access, search, related questions, revisions and premise preservation")
    }
}
