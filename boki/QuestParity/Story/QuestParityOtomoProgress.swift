import Foundation

struct QuestParityOtomoProgress: Equatable {
    static let maximumLevel = 50
    static let maximumExperience = (1..<maximumLevel).reduce(0) { $0 + requiredExperience(from: $1) }
    static let experienceKey = "otomoExperience"

    let level: Int
    let current: Int
    let required: Int

    init(experience: Int) {
        var remaining = max(0, experience)
        var level = 1
        while level < Self.maximumLevel, remaining >= Self.requiredExperience(from: level) {
            remaining -= Self.requiredExperience(from: level)
            level += 1
        }
        self.level = level
        current = level == Self.maximumLevel ? 0 : remaining
        required = level == Self.maximumLevel ? 0 : Self.requiredExperience(from: level)
    }

    init(avatar: [String: Any]?) {
        self.init(experience: avatar?[Self.experienceKey] as? Int ?? 0)
    }

    static func requiredExperience(from level: Int) -> Int {
        100 + (level - 1) * 25
    }

    var fraction: Double { required == 0 ? 1 : Double(current) / Double(required) }
    var remaining: Int { required - current }

    func stat(_ base: Int) -> Int {
        guard level > 1 else { return base }
        let scaled = (Double(base) * (1 + Double(level - 1) * 0.02)).rounded()
        return Int(exactly: scaled) ?? (base < 0 ? Int.min : Int.max)
    }
}

struct QuestParityOtomoExperienceAward: Codable, Equatable {
    let name: String
    let experience: Int

    init?(name: String?, experience: Int) {
        guard let name, !name.isEmpty, experience > 0 else { return nil }
        self.name = name
        self.experience = min(experience, QuestParityOtomoProgress.maximumExperience)
    }

    var isValid: Bool {
        !name.isEmpty && (1...QuestParityOtomoProgress.maximumExperience).contains(experience)
    }

    static func experience(forCorrectAnswer correct: Bool) -> Int { correct ? 10 : 5 }
}

/// Saved with a story encounter so resuming or retrying settlement uses the same award ID.
struct QuestParityOtomoBattleGrowth: Codable, Equatable {
    let id: UUID
    let name: String
    private(set) var experience = 0

    init(name: String) {
        self.id = UUID()
        self.name = name
    }

    mutating func recordAnswer(correct: Bool) {
        let maximum = QuestParityOtomoProgress.maximumExperience
        experience = min(maximum, min(maximum, max(0, experience))
                         + QuestParityOtomoExperienceAward.experience(forCorrectAnswer: correct))
    }

    var award: QuestParityOtomoExperienceAward? { QuestParityOtomoExperienceAward(name: name, experience: experience) }
}
