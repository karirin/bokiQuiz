import Foundation

@main
struct OtomoSkillTests {
    struct Battle {
        var state: QuestParityOtomoBattle
        var hp: Int
        var enemyHP: Int
        var enemyID = 1
        var last: QuestParityOtomoBattleOutcome?

        init(_ skill: QuestParityOtomoSkill, hp: Int = 40, enemyHP: Int = 1000) {
            state = .init(skill: skill, maxHP: 100, singleEnemy: false)
            self.hp = hp
            self.enemyHP = enemyHP
        }

        var turn: QuestParityOtomoBattleTurn {
            .init(hp: hp, maxHP: 100, attack: 100, enemyHP: enemyHP, enemyMaxHP: 1000, enemyID: enemyID)
        }

        mutating func correct(_ count: Int = 1, charge: Bool = false, damage: Int = 0) {
            for _ in 0..<count {
                let outcome = state.correct(turn, damage: damage, storesSkillCharge: charge)
                hp = outcome.hp; enemyHP = outcome.enemyHP; last = outcome
            }
        }

        mutating func miss(_ damage: Int = 20, timedOut: Bool = false) {
            let outcome = state.miss(turn, damage: damage, timedOut: timedOut)
            hp = outcome.hp; enemyHP = outcome.enemyHP; last = outcome
        }
    }

    static func main() throws {
        var checks = 0
        func check(_ condition: @autoclosure () -> Bool, _ message: String) {
            precondition(condition(), message)
            checks += 1
        }

        // Exercise production name lookup against the actual obtainable roster.
        let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
        let source = try String(contentsOf: root.appendingPathComponent("Gacha/GachaView.swift"), encoding: .utf8)
        let regex = try NSRegularExpression(pattern: #"Item\(name: "([^"]+)""#)
        let names = regex.matches(in: source, range: NSRange(source.startIndex..., in: source)).map {
            String(source[Range($0.range(at: 1), in: source)!])
        }
        check(names.count == 72, "Update coverage when the roster changes")
        for name in names {
            let skill = QuestParityOtomoSkill(companionName: name)
            check(skill != nil, "Missing skill: \(name)")
            check(skill?.details.title.isEmpty == false, "Missing title: \(name)")
            check(skill?.details.description.isEmpty == false, "Missing description: \(name)")
            check(QuestParityOtomoSkill(companionName: " \(name)\n") == skill, "Trimmed name lookup")
        }
        check(QuestParityOtomoSkill(companionName: nil) == nil, "No companion")
        check(QuestParityOtomoSkill(companionName: "unknown") == nil, "Unknown companion")

        // At attack 100/max HP 100, percentages equal the expected amounts.
        let attacks: [(QuestParityOtomoSkill, Int, Int, Int, Int)] = [
            (.soccerbo, 3, 1000, 40, 1), (.yellow, 1, 1000, 50, 1),
            (.streamerShinigami, 1, 1000, 25, 1), (.bal, 1, 400, 30, 1),
            (.denko, 3, 1000, 50, 2), (.dragonRiderGul, 4, 1000, 65, 1),
            (.swiftHeroAshir, 4, 1000, 80, 2), (.merchantRin, 2, 1000, 35, 1),
            (.mike, 1, 1000, 25, 1), (.abacusTama, 3, 1000, 45, 3),
            (.loupe, 1, 500, 35, 1), (.signa, 3, 1000, 45, 1),
            (.merchantAul, 4, 1000, 55, 1), (.founderGran, 5, 1000, 80, 1),
            (.keybo, 1, 1000, 30, 1), (.ruby, 3, 1000, 50, 1),
            (.coindra, 1, 500, 40, 1), (.eisen, 4, 1000, 60, 1),
            (.treasureAurelia, 5, 1000, 85, 1)
        ]
        for (skill, count, enemyHP, damage, hits) in attacks {
            var battle = Battle(skill, enemyHP: enemyHP)
            if count > 1 {
                battle.correct(count - 1)
                check(battle.enemyHP == enemyHP, "Early attack: \(skill)")
            }
            battle.correct()
            check(battle.last?.followup == damage, "Attack amount: \(skill)")
            check(battle.last?.hitCount == hits, "Hit count: \(skill)")
            check(battle.state.activation?.skill == skill, "Activation identity: \(skill)")

            var manual = Battle(skill, enemyHP: enemyHP)
            manual.correct(count, charge: true)
            check(manual.enemyHP == enemyHP, "Charge must wait for a tap: \(skill)")
            check(manual.state.canUseChargedAttack, "Missing manual charge: \(skill)")
            let saved = try JSONEncoder().encode(manual.state)
            manual.state = try JSONDecoder().decode(QuestParityOtomoBattle.self, from: saved)
            let turn = manual.turn
            let used = manual.state.useChargedAttack(turn)
            check(used?.followup == damage, "Saved manual attack: \(skill)")
            check(manual.state.useChargedAttack(turn) == nil, "Charge used twice: \(skill)")
        }

        let heals: [(QuestParityOtomoSkill, Int, Int, Int)] = [
            (.denta, 3, 5, 0), (.rimuru, 4, 6, 0), (.pokke, 3, 4, 3),
            (.merchantAul, 4, 4, 0), (.marca, 5, 8, 8), (.sapphi, 4, 3, 12),
            (.opal, 4, 10, 0), (.treasureAurelia, 5, 6, 0)
        ]
        for (skill, count, healing, shield) in heals {
            var battle = Battle(skill)
            battle.correct(count)
            check(battle.last?.recovered == healing, "Healing: \(skill)")
            check(battle.state.shield == shield, "Combined shield: \(skill)")
        }
        for (skill, count, shield) in [(QuestParityOtomoSkill.blueMageRod, 3, 8), (.rakudan, 4, 10), (.founderGran, 5, 10), (.eisen, 4, 8)] {
            var battle = Battle(skill)
            battle.correct(count)
            check(battle.state.shield == shield, "Shield: \(skill)")
            battle.miss()
            check(battle.last?.prevented == shield, "Shield absorption: \(skill)")
        }
        for (skill, shield) in [(QuestParityOtomoSkill.copa, 10), (.silca, 12)] {
            var battle = Battle(skill)
            check(battle.state.shield == shield, "Initial shield: \(skill)")
            check(battle.state.activation?.shieldGained == shield, "Initial animation: \(skill)")
            battle.miss()
            check(battle.hp == 40 - 20 + shield, "Initial shield absorption: \(skill)")
        }
        for (skill, limit, prevented) in [(QuestParityOtomoSkill.pinon, 2, 5), (.baldo, 3, 4), (.lockun, 3, 6)] {
            var battle = Battle(skill, hp: 100)
            for _ in 0..<limit {
                battle.miss()
                check(battle.last?.prevented == prevented, "Limited guard: \(skill)")
            }
            battle.miss()
            check(battle.last?.prevented == 0, "Guard limit: \(skill)")
        }
        var golm = Battle(.golm)
        golm.miss()
        check(golm.last?.prevented == 5, "Low HP guard")
        var healthyGolm = Battle(.golm, hp: 51)
        healthyGolm.miss()
        check(healthyGolm.last?.prevented == 0, "Guard starts at half HP")

        for (skill, count, prevented) in [(QuestParityOtomoSkill.seira, 3, 10), (.signa, 3, 5)] {
            var battle = Battle(skill, hp: 100)
            battle.correct(count)
            battle.miss()
            check(battle.last?.prevented == prevented, "Prepared guard: \(skill)")
            battle.miss()
            check(battle.last?.prevented == 0, "Guard is consumed: \(skill)")
        }
        for skill in [QuestParityOtomoSkill.comedyCal, .mim] {
            var battle = Battle(skill, hp: 100)
            for index in 0..<3 {
                battle.miss()
                battle.correct()
                check(battle.last?.recovered == (skill == .comedyCal && index < 2 ? 6 : 0), "Recovery limit: \(skill)")
                check(battle.last?.followup == (skill == .mim && index < 2 ? 45 : 0), "Counter limit: \(skill)")
            }
        }
        var opal = Battle(.opal, hp: 51)
        opal.correct(4)
        check(opal.last?.followup == 70 && opal.last?.recovered == 0, "Opal attack branch")
        for skill in [QuestParityOtomoSkill.soccerbo, .denko, .signa, .swiftHeroAshir, .founderGran, .eisen, .treasureAurelia] {
            var battle = Battle(skill, hp: 100)
            battle.correct(2)
            battle.miss(1)
            battle.correct()
            check(battle.last?.followup == 0, "A miss breaks the streak: \(skill)")
        }
        var rin = Battle(.merchantRin)
        rin.correct(3)
        check(rin.enemyHP == 965, "Rin triggers once per enemy")
        rin.enemyID = 2; rin.enemyHP = 1000
        rin.correct(2)
        check(rin.enemyHP == 965, "Rin resets for the next enemy")
        var keybo = Battle(.keybo)
        keybo.correct(2)
        check(keybo.enemyHP == 970, "Keybo triggers once per enemy")
        keybo.enemyID = 2; keybo.enemyHP = 1000
        keybo.correct()
        check(keybo.enemyHP == 970, "Keybo resets for the next enemy")
        var timeout = Battle(.pinon, hp: 100)
        timeout.miss(timedOut: true)
        check(timeout.last?.prevented == 0, "Timeout penalty stays separate")
        timeout.miss()
        check(timeout.last?.prevented == 5, "Timeout preserves the first guard")
        var capped = Battle(.denta, hp: 99)
        capped.correct(3)
        check(capped.hp == 100 && capped.last?.recovered == 1, "Healing caps at maximum HP")
        var legacy = Battle(.pyonkichi)
        legacy.correct(3)
        check(legacy.last?.followup == 45, "Existing companion behavior stays intact")
        print("PASS: \(checks) companion skill checks, covering all 72 obtainable companions and 36 new skills")
    }
}
