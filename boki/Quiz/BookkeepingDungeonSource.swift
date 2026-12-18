import Foundation

/// Keep map, platforms and battle scenery aligned with the three boss gates.
enum BookkeepingDungeonArtwork {
    static func area(at position: Int) -> Int {
        if position >= 102 { return 3 }
        if position >= 53 { return 2 }
        return 1
    }

    static func mapBackground(at position: Int) -> String {
        "背景\(area(at: position))ダンジョン"
    }

    static func battleBackground(at position: Int) -> String {
        "ダンジョン背景\(area(at: position))"
    }

    /// Contact point on the walkable top face, measured from the PNG canvas top.
    /// Decorative crystals and the platform's thickness are outside this plane.
    static func surfaceDepth(at position: Int) -> CGFloat {
        if [52, 101, 150].contains(position) {
            return area(at: position) == 1 ? 0.40 : 0.43
        }
        switch area(at: position) {
        case 1: return 0.38
        case 2: return 0.40
        default: return 0.42
        }
    }

    static func platform(at position: Int) -> String {
        let prefix = [52, 101, 150].contains(position) ? "ボス足場" : "足場"
        return "\(prefix)\(area(at: position))"
    }
}

/// Dungeon battles use the same bookkeeping banks as the learning courses.
/// The old Story* question literals are retained only for compatibility.
enum BookkeepingDungeonSource {
    static func level(for source: String?, fallback: QuizLevel) -> QuizLevel {
        QuizLevel.allCases.first { $0.description == source } ?? fallback
    }

    static func sessionLevel(at position: Int) -> QuizLevel {
        if position <= 20 { return .kikaku }
        if position <= 100 { return .itBasic }
        return .infoBasic
    }

    static func sourceLevels(at position: Int) -> Set<String> {
        if position <= 20 { return ["kikaku"] }
        if position <= 100 { return ["itBasic", "itStrategy", "itTechnology", "kaihatu", "sekkei"] }
        return ["infoBasic", "appliedBasic", "infoStrategy", "appliedStrategy", "infoTechnology", "appliedTechnology",
                "itManagement", "infoManagement", "appliedManagement", "unyouhoshu"]
    }

    static func questions(at position: Int) -> [QuizQuestion] {
        let sources = sourceLevels(at: position)
        var seen = Set<String>()
        return QuestionBankReviewCatalog.banks.filter { sources.contains($0.0) }.flatMap { source, questions in
            questions.compactMap { original -> QuizQuestion? in
                guard original.hasValidAnswer, seen.insert(ReviewQuestionRevisionIndex.rawKey(original)).inserted else { return nil }
                var question = original
                question.sourceQuizLevel = source
                return question
            }
        }
    }
}
