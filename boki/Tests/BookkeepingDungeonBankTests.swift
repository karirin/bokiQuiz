import Foundation

// Boundary fixtures provide only the live learning catalog; legacy Story* literals are absent.
enum QuizLevel: String, CaseIterable {
    case kikaku, itBasic, infoBasic
    var description: String { rawValue }
}
enum QuestionBankReviewCatalog {
    static let foundation = QuizQuestion(id: "foundation", question: "借方とはどちら側か。", choices: ["左", "右"], correctAnswerIndex: 0, explanation: "左側です。")
    static let journal = QuizQuestion(id: "journal", question: "現金を借り入れた仕訳は。", choices: ["現金／借入金", "借入金／現金"], correctAnswerIndex: 0, explanation: "資産と負債が増加します。")
    static let commercial = QuizQuestion(id: "commercial", question: "連結上の内部取引をどう処理するか。", choices: ["消去する", "残す"], correctAnswerIndex: 0, explanation: "連結会社間の取引は相殺消去します。")
    static let broken = QuizQuestion(id: "broken", question: "無効", choices: [], correctAnswerIndex: 3, explanation: "")
    static let legacy = QuizQuestion(id: "legacy-it", question: "ITプロジェクトのステークホルダーとは。", choices: ["関係者", "CPU"], correctAnswerIndex: 0, explanation: "")
    static let banks: [(String, [QuizQuestion])] = [
        ("kikaku", [foundation]), ("itBasic", [journal, broken]), ("itTechnology", [journal]),
        ("infoBasic", [commercial]), ("legacyStory", [legacy])
    ]
}

@main struct BookkeepingDungeonBankTests {
    static func main() {
        // Scenery must switch with the platforms, including both boss gates.
        for (floor, area) in [(1, 1), (50, 1), (52, 1), (53, 2), (100, 2), (101, 2), (102, 3), (150, 3)] {
            precondition(BookkeepingDungeonArtwork.mapBackground(at: floor) == "背景\(area)ダンジョン")
            precondition(BookkeepingDungeonArtwork.battleBackground(at: floor) == "ダンジョン背景\(area)")
            let prefix = [52, 101, 150].contains(floor) ? "ボス足場" : "足場"
            precondition(BookkeepingDungeonArtwork.platform(at: floor) == "\(prefix)\(area)")
        }
        let base = BookkeepingDungeonSource.questions(at: 1)
        precondition(base.map(\.id) == ["foundation"] && base.first?.sourceQuizLevel == "kikaku")
        precondition(BookkeepingDungeonSource.sessionLevel(at: 20) == .kikaku)
        let grade3 = BookkeepingDungeonSource.questions(at: 21)
        precondition(grade3.map(\.id) == ["journal"], "Remove invalid and duplicate catalog questions")
        precondition(grade3.first?.sourceQuizLevel == "itBasic")
        precondition(BookkeepingDungeonSource.questions(at: 100) == grade3)
        precondition(BookkeepingDungeonSource.sessionLevel(at: 100) == .itBasic)
        let grade2 = BookkeepingDungeonSource.questions(at: 101)
        precondition(grade2.map(\.id) == ["commercial"] && grade2.first?.sourceQuizLevel == "infoBasic")
        precondition(BookkeepingDungeonSource.questions(at: 150) == grade2)
        precondition(BookkeepingDungeonSource.sessionLevel(at: 150) == .infoBasic)
        precondition(![base, grade3, grade2].flatMap { $0 }.contains { $0.id == "legacy-it" })
        precondition(BookkeepingDungeonSource.level(for: "kikaku", fallback: .itBasic) == .kikaku)
        precondition(BookkeepingDungeonSource.level(for: "removed", fallback: .itBasic) == .itBasic)
        print("PASS: bookkeeping dungeon pools, floor boundaries, source metadata, deduplication and legacy IT exclusion")
    }
}
