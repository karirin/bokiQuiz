import Foundation

struct QuizQuestion: Codable, Equatable, Sendable {
    var id: String?
    var question: String
    var choices: [String]
    var correctAnswerIndex: Int
    var explanation: String
    var sourceQuizLevel: String? = nil
    
    var sourceDisplayName: String? {
        guard let sourceQuizLevel else { return nil }
        let names = [
            "grade1Commercial": "1級・商業簿記",
            "grade1Accounting": "1級・会計学",
            "grade1Industrial": "1級・工業簿記",
            "grade1Cost": "1級・原価計算",
            "itBasic": "3級・仕訳", "itStrategy": "3級・帳簿", "itTechnology": "3級・決算",
            "itManagement": "2級・工業簿記", "infoBasic": "2級・商業簿記", "infoStrategy": "2級・帳簿",
            "infoTechnology": "2級・決算", "infoManagement": "2級・原価管理", "appliedBasic": "仕訳の実践",
            "appliedStrategy": "帳簿の実践", "appliedTechnology": "決算の実践", "appliedManagement": "製造間接費",
            "kikaku": "3級・基礎", "kaihatu": "帳簿の実践", "sekkei": "決算の実践", "unyouhoshu": "直接原価計算",
            "appliedZeimu": "税務の基礎", "infoZeimu": "税務の実践", "zeimu": "企業実務"]
        return names[sourceQuizLevel] ?? "簿記の問題"
    }

    var hasValidAnswer: Bool { !question.isEmpty && choices.count >= 2 && choices.indices.contains(correctAnswerIndex) }

    var isFourChoices: Bool { choices.count == 4 }

    var recommendedTimeLimit: Int {
        if sourceQuizLevel?.hasPrefix("grade1") == true { return 90 }
        let longestChoiceCount = choices.map(\.count).max() ?? 0
        let totalChoiceCount = choices.reduce(0) { $0 + $1.count }

        if question.count >= 80 || longestChoiceCount >= 55 || totalChoiceCount >= 140 {
            return 60
        } else if question.count >= 60 || longestChoiceCount >= 35 || totalChoiceCount >= 100 {
            return 45
        } else {
            return 30
        }
    }
}

/// A single Firebase record key, never a question-bank ID or a multi-part path.
enum ReviewStorageKey {
    static func isValid(_ key: String) -> Bool {
        !key.isEmpty && key.utf8.count <= 768 && !key.unicodeScalars.contains {
            $0.value < 32 || $0.value == 127 || ".#$[]/".unicodeScalars.contains($0)
        }
    }
}

