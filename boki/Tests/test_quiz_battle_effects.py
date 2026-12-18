"""Exercise production hit identity, playback lifecycle, and combo balance with Swift."""
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def declaration(source, marker):
    start = source.index(marker)
    opening = source.index("{", start)
    depth = 1
    end = opening + 1
    while depth:
        depth += (source[end] == "{") - (source[end] == "}")
        end += 1
    return source[start:end]


effects = (ROOT / "Quiz/QuizBattleEffects.swift").read_text()
combo = (ROOT / "Quiz/MonsterCombo.swift").read_text()
quiz = (ROOT / "Quiz/QuizView.swift").read_text()
finisher = (ROOT / "Quiz/QuizFinisherPresentation.swift").read_text()
banner_duration = int(re.search(r"Task.sleep\(nanoseconds: ([\d_]+)\)", finisher).group(1).replace("_", "")) / 1_000_000_000
support = """
import Foundation
struct Color {
    static let cyan = Color(), yellow = Color(), orange = Color(), red = Color()
    static let purple = Color(), blue = Color()
    init() {}
    init(red: Double, green: Double, blue: Double) {}
}
struct UIImpactFeedbackGenerator {
    enum Style { case light }
    init(style: Style) {}
    func impactOccurred(intensity: Double) {}
}
"""
production = "\n".join([
    declaration(effects, "enum QuizComboPresentation"),
    declaration(finisher, "enum QuizFinisherChoreography"),
    declaration(effects, "struct QuizEffectPlayback"),
    declaration(effects, "struct QuizMonsterHitPlayback"),
    declaration(effects, "enum QuizBattleEffectStyle"),
    declaration(combo, "enum QuizAttackStyle"),
    declaration(combo, "struct QuizAttackImpact"),
    declaration(combo, "struct BattleComboTier"),
    declaration(combo, "enum MonsterComboSystem"),
])
production += """
struct BattleFeedbackProbe {
    enum TourStep { case question, welcome }
    struct Tour { var step = TourStep.question }
    var isQuizVisible = true, isQuizReady = true, showCompletionMessage = false
    var showCountdown = false, showExplanationModal = false, showHomeModal = false
    var showSubFlag = false, showModal = false, isLearningTour = false
    var tutorialNum = 0, monsterHP = 0
    var learningTour = Tour()
""" + declaration(quiz, "private var isMonsterMotionEnabled") + "\n" + declaration(quiz, "private var isBattleFeedbackEnabled") + """
    var feedbackEnabled: Bool { isBattleFeedbackEnabled }
    var idleEnabled: Bool { isMonsterMotionEnabled }
}
"""
production += """
struct SkillTargetProbe {
    struct Activation { let id: UUID; let followup: Int }
    var parityOtomoActivation: Activation?
""" + declaration(quiz, "private var paritySkillHitID") + """
    var hitID: UUID? { paritySkillHitID }
}
"""
checks = """
// Preparation, recovery and defense must not put the enemy into a damage pose.
var target = SkillTargetProbe()
precondition(target.hitID == nil)
let skillEvent = UUID()
for damage in [-1, 0, 30] {
    target.parityOtomoActivation = .init(id: skillEvent, followup: damage)
    precondition(target.hitID == (damage > 0 ? skillEvent : nil))
}

// Equal-damage answers must remain separate events.
let hits = (1...18).map { QuizAttackImpact(damage: 30, isBoosted: false, sequence: $0) }
precondition(Set(hits.map(\\.id)).count == hits.count)

// All six attack effects cycle independently from damage values and combo strength.
for sequence in 1...18 {
    let hit = QuizAttackImpact(damage: 30, isBoosted: false, sequence: sequence)
    precondition(hit.style.rawValue == (sequence - 1) % 6)
    precondition(hit.style.effectStyle.rawValue == hit.style.rawValue)
}
for sequence in [Int.min, -1, 0] {
    precondition(QuizAttackImpact(damage: nil, isBoosted: false, sequence: sequence).style == .slash)
}

// Feedback strengthens at each milestone and remains bounded during long sessions.
for (streak, strength) in [(0, 1), (1, 1), (2, 2), (4, 2), (5, 3), (7, 3), (8, 4), (11, 4), (12, 5), (1000, 5)] {
    precondition(QuizAttackImpact(damage: 30, isBoosted: false, sequence: 1, comboCount: streak).comboStrength == strength)
}
// Visual changes must retain the existing gameplay multipliers and timeout penalty.
for (streak, multiplier) in [(1, 1.0), (2, 1.2), (5, 1.5), (8, 2.0), (12, 2.0), (1000, 2.0)] {
    precondition(MonsterComboSystem.multiplier(for: streak) == multiplier)
}
precondition(MonsterComboSystem.reducedComboCountAfterTimeout(from: 9) == 4)

// Finisher thresholds and wind-up use the actual hit's snapshot.
for streak in [0, 7, 8, 9, 11, 12, 13, 1000] {
    let hit = QuizAttackImpact(damage: 30, isBoosted: false, sequence: 1, comboCount: streak)
    precondition(hit.isFinisher == (streak >= 8))
    precondition(hit.comboCount == streak)
    precondition((hit.hitDelay > 0) == (streak >= 8))
}
precondition(QuizFinisherChoreography.windUp(strength: 5) > QuizFinisherChoreography.windUp(strength: 4))
// Paused/background hits are consumed; foreground/resume must not replay them.
var playback = QuizEffectPlayback()
precondition(playback.begin(eventID: "hit-1", isEnabled: true))
precondition(!playback.begin(eventID: "hit-1", isEnabled: true))
precondition(!playback.begin(eventID: "hit-2", isEnabled: false))
precondition(!playback.begin(eventID: "hit-2", isEnabled: true))
precondition(playback.begin(eventID: "hit-3", isEnabled: true))
// Skills following an answer react once; an old skill cannot swallow the next answer.
var reactions = QuizMonsterHitPlayback()
let answer1 = UUID(), skill1 = UUID(), answer2 = UUID(), skill2 = UUID()
precondition(reactions.begin(impactID: answer1, skillID: nil, isEnabled: true) == .answer)
precondition(reactions.begin(impactID: nil, skillID: skill1, isEnabled: true) == .skill)
precondition(reactions.begin(impactID: nil, skillID: skill1, isEnabled: true) == nil)
precondition(reactions.begin(impactID: answer2, skillID: skill1, isEnabled: true) == .answer)
precondition(reactions.begin(impactID: answer2, skillID: skill1, isEnabled: true) == nil)
precondition(reactions.begin(impactID: nil, skillID: skill2, isEnabled: false) == nil)
precondition(reactions.begin(impactID: nil, skillID: skill2, isEnabled: true) == nil)
precondition(reactions.begin(impactID: nil, skillID: UUID(), isEnabled: true) == .skill)
// The killing blow must retain feedback even though the monster has stopped moving.
var battle = BattleFeedbackProbe()
precondition(battle.feedbackEnabled && !battle.idleEnabled)
battle.showHomeModal = true
precondition(!battle.feedbackEnabled)
battle.showHomeModal = false
battle.showExplanationModal = true
precondition(!battle.feedbackEnabled)
print("PASS: hit identity, skill targets/replay, combo balance, finisher timing, pause/resume, killing blow")
"""
# Read the actual controllers' deadlines to catch an early question advance truncating a finisher.
advance_marker = "DispatchQueue.main.asyncAfter(deadline: .now() + 1.2 + feedbackDelay)"
advance_callback = declaration(declaration(quiz, "func answerSelectionAction"), advance_marker)
advance_body = advance_callback[advance_callback.index("{") + 1:-1]
production += """
final class MonsterTransitionProbe {
    var isInfiniteMode = false
    var monsterHP = 0
    var showCompletionMessage = false
    var completesOnAdvance = false
    var showMonsterDownImage = true
    var monsterType = 1
    var attackImpact: QuizAttackImpact?
    var monsterLungeID: UUID?
    func moveToNextQuiz() { showCompletionMessage = completesOnAdvance }
    func advance() {
""" + advance_body + """
    }
}
"""
checks += """
// Replacing the monster recreates its effect view. It must receive no old hit,
// including with explanation display enabled (where the question can stay put).
for streak in [1, 2, 5, 8, 12] {
    let battle = MonsterTransitionProbe()
    let killingBlow = QuizAttackImpact(damage: 72, isBoosted: true, sequence: 2, comboCount: streak)
    battle.attackImpact = killingBlow
    var previousPlayback = QuizEffectPlayback()
    precondition(previousPlayback.begin(eventID: killingBlow.id.uuidString, isEnabled: true))
    battle.advance()
    precondition(battle.monsterType == 2 && !battle.showMonsterDownImage)
    precondition(battle.attackImpact == nil, "Old attack would replay on the replacement monster")
}
for completes in [false, true] {
    let battle = MonsterTransitionProbe()
    battle.monsterHP = completes ? 0 : 8
    battle.completesOnAdvance = completes
    battle.advance()
    precondition(battle.monsterType == 1, "Living/final monster must not be replaced")
}
print("PASS: replacement monster receives no previous attack; living/final monster stays unchanged")
"""
for filename, initial_delay in [
    ("Quiz/QuizView.swift", "QuizAttackImpact.delay"),
]:
    routine = declaration((ROOT / filename).read_text(), "func answerSelectionAction")
    deadlines = re.findall(r"asyncAfter\(deadline: \.now\(\) \+ ([\d.]+)( \+ feedbackDelay)?\)", routine)
    base, extension = next((base, extension) for base, extension in deadlines if float(base) >= 1.1)
    checks += f"""
for strength in [4, 5] {{
    let windUp = QuizFinisherChoreography.windUp(strength: strength)
    let nextQuestion = {base} + {"windUp" if extension else "0"}
    precondition({initial_delay} + windUp + {banner_duration} < nextQuestion,
                 "Finisher truncated in {filename}")
}}
"""
with tempfile.TemporaryDirectory() as directory:
    source = Path(directory) / "main.swift"
    executable = Path(directory) / "checks"
    source.write_text(support + production + checks)
    subprocess.run(["swiftc", str(source), "-o", str(executable)], check=True)
    subprocess.run([str(executable)], check=True)
