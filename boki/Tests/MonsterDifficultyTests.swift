import Foundation

@main
struct MonsterDifficultyTests {
    static func main() throws {
        let base = MonsterDifficulty(playerHP: 100, companion: nil)
        precondition(base.stats(hp: 80, attack: 10, experience: 20, coins: 10)
            == MonsterLevelStats(level: 1, hp: 80, attack: 10, experience: 20, coins: 10))
        precondition(MonsterDifficulty(playerHP: 190, companion: nil).level == 1)
        precondition(MonsterDifficulty(playerHP: 200, companion: nil).level == 11)
        let xp = (1...10).reduce(0) { $0 + QuestParityOtomoProgress.requiredExperience(from: $1) }
        let difficulty = MonsterDifficulty(playerHP: 200, companion: ["attack": 20, "health": 30, "otomoExperience": xp])
        precondition(difficulty.level == 13)
        precondition(difficulty.stats(hp: 80, attack: 10, experience: 20, coins: 10)
            == MonsterLevelStats(level: 13, hp: 192, attack: 23, experience: 34, coins: 17))
        precondition(difficulty.stats(hp: 120, attack: 0, experience: 0, coins: 0).hp == 256)
        precondition(difficulty.stats(hp: 120, attack: 0, experience: 0, coins: 0).attack == 0)
        precondition(MonsterDifficulty(userLevel: .max, companionLevel: .max,
            companionAttack: .max, companionHP: .max).level == 9999)

        for id in 1...52 {
            let boss = [15, 16, 35].contains(id)
            let key = (boss ? "ボス" : "モンスター") + String(id)
            precondition(!["モンスター", "ボス"].contains(MonsterNames.name(for: key)), key)
        }
        for course in ["itBasic", "itStrategy", "itTechnology", "itManagement", "itZeimu",
                       "infoBasic", "infoStrategy", "infoTechnology", "infoManagement", "infoZeimu",
                       "appliedBasic", "appliedStrategy", "appliedTechnology", "appliedManagement", "appliedZeimu",
                       "computerSystem", "softHard", "netwarkTusin", "ESsecurity", "zeimu",
                       "kikaku", "sekkei", "kaihatu", "unyouhoshu"] {
            let titles = (1...2).map { MonsterNames.name(for: "\(course)Monster\($0)") }
            precondition(!titles.contains("モンスター") && titles[0] != titles[1], course)
        }

        for level in [QuizLevel.grade1Commercial, .grade1Accounting, .grade1Industrial, .grade1Cost] {
            let practice = PracticeHarness()
            practice.quizLevel = level
            let asset = level.description
            for number in 1...2 {
                practice.configureMonster(for: number)
                precondition(practice.monsterBackground == asset + "Background")
                precondition(MonsterNames.name(for: "\(asset)Monster\(number)") != "モンスター")
                precondition(practice.monsterHP > 0 && practice.monsterAttack > 0)
            }
        }
        let battle = PracticeHarness()
        battle.monsterDifficulty = difficulty
        battle.configureMonster(for: 1)
        precondition(battle.monsterHP == 192 && battle.monsterUnderHP == 192 && battle.monsterAttack == 23)
        precondition(battle.playerExperience == 34 && battle.playerMoney == 17)
        battle.monsterHP = 0
        battle.configureMonster(for: 2)
        precondition(battle.monsterHP == 256 && battle.monsterUnderHP == 256)
        battle.configureMonster(for: 1)
        precondition(battle.monsterHP == 192 && battle.playerExperience == 34)
        battle.playerHP = 0
        battle.configureMonster(for: 1)
        precondition(battle.playerExperience == 5 && battle.playerMoney == 5)
        battle.monsterDifficulty = nil
        battle.playerHP = 100
        battle.configureMonster(for: 1)
        precondition(battle.monsterHP == 80 && battle.monsterAttack == 10)
        for (key, monster) in monsters {
            let original = monster.scaled(by: base)
            let scaled = monster.scaled(by: difficulty)
            precondition(monster.name == key && original.hp == monster.monsterHP, key)
            precondition(scaled.hp >= original.hp && scaled.attack >= original.attack, key)
            precondition(scaled.coins >= original.coins && scaled.experience >= original.experience, key)
        }
        print("PASS: level bands, names, two enemies, retries, defeat and \(monsters.count) dungeon encounters")
    }
}
