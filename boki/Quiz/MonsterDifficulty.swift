import Foundation

/// One snapshot per set. Use the companion's base stats before applying growth.
struct MonsterDifficulty: Codable, Equatable {
    let level: Int
    let referenceAttack: Int
    let referenceHP: Int

    init(userLevel: Int, companionLevel: Int, companionAttack: Int, companionHP: Int) {
        let userBand = (min(9999, max(1, userLevel)) - 1) / 10
        let companionBand = (min(50, max(1, companionLevel)) - 1) / 10
        level = 1 + userBand * 10 + companionBand * 2
        // Growth within each band still makes battles easier. Equipment strength matters
        // so a rare companion cannot clear a whole learning set in two answers.
        let growth = 1 + Double(companionBand * 10) * 0.02
        referenceAttack = 20 + userBand * 20 + Int((Double(min(100_000, max(0, companionAttack))) * growth).rounded())
        referenceHP = 100 + userBand * 100 + Int((Double(min(100_000, max(0, companionHP))) * growth).rounded())
    }

    func stats(hp: Int, attack: Int, experience: Int, coins: Int) -> MonsterLevelStats {
        let baseHP = min(10_000_000, max(1, hp))
        let strength = 1 + Double(level - 1) * 0.025
        let answers = baseHP <= 100 ? 3 : baseHP <= 160 ? 4 : min(8, max(5, (baseHP + 79) / 80))
        let scaledHP = max(Int((Double(baseHP) * strength).rounded()), referenceAttack * answers)
        let scaledAttack = attack <= 0 ? 0 : max(attack, min(max(referenceHP / 10,
            Int((Double(max(0, attack)) * (1 + Double(level - 1) * 0.01)).rounded())), max(1, referenceHP / 5)))
        // HP +100% gives rewards +50%. Companion EXP stays tied to answered questions.
        let rewardMultiplier = 1 + (Double(scaledHP) / Double(baseHP) - 1) * 0.5
        return MonsterLevelStats(level: level, hp: scaledHP, attack: scaledAttack,
                                 experience: Self.reward(experience, multiplier: rewardMultiplier),
                                 coins: Self.reward(coins, multiplier: rewardMultiplier))
    }

    private static func reward(_ base: Int, multiplier: Double) -> Int {
        Int(min(50_000_000, (Double(min(10_000_000, max(0, base))) * multiplier).rounded()))
    }
}

struct MonsterLevelStats: Codable, Equatable {
    let level: Int
    let hp: Int
    let attack: Int
    let experience: Int
    let coins: Int
}

extension MonsterDifficulty {
    init(playerHP: Int, companion: [String: Any]?) {
        self.init(userLevel: (max(100, playerHP) - 100) / 10 + 1,
                  companionLevel: QuestParityOtomoProgress(avatar: companion).level,
                  companionAttack: companion?["attack"] as? Int ?? 0,
                  companionHP: companion?["health"] as? Int ?? 0)
    }
}

extension MonsterLevelStats {
    func title(_ name: String) -> String { "Lv.\(level) \(name)" }
}
