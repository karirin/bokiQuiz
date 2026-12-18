"""Check painted-floor alignment, question allocation, and real sprite alpha bounds."""
from pathlib import Path
import subprocess
import tempfile
root = Path(__file__).resolve().parents[1]
source = (root / 'QuestParity/Story/QuestParityQuizBattleLayout.swift').read_text()
def declaration(marker, document=source):
    start = document.index(marker)
    opening = document.index('{', start)
    depth, end = 1, opening + 1
    while depth:
        depth += (document[end] == '{') - (document[end] == '}')
        end += 1
    return document[start:end]
program = 'import Foundation\nimport CoreGraphics\nimport ImageIO\n' + declaration('struct QuestParityQuizBattleLayoutMetrics') + '\n'
program += declaration('struct QuestParityPracticeReadingAllocation') + '\n'
program += declaration('private struct QuestParityPracticeMonsterFooting') + '\n'
program += declaration('enum QuizPracticeGround', (root / 'Quiz/QuizBackgroundView.swift').read_text()) + '\n'
program += r"""
struct UIImage {
    let cgImage: CGImage?
    init?(named name: String) {
        let root = URL(fileURLWithPath: "@ASSET_ROOT@")
        let folder = root.appendingPathComponent("\(name).imageset")
        guard let file = try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil).first(where: { $0.pathExtension == "png" }),
              let source = CGImageSourceCreateWithURL(file as CFURL, nil) else { return nil }
        cgImage = CGImageSourceCreateImageAtIndex(source, 0, nil)
    }
}
let sprites: [(String, CGFloat)] = [("itBasicMonster1", 0.90625), ("itTechnologyMonster1", 0.953125), ("itManagementMonster1", 0.921875), ("kaihatuMonster1", 0.921875)]
for (name, expected) in sprites {
    let measured = QuestParityPracticeMonsterFooting.measured(for: name)!
    print("Measured \(name): \(measured.bottom), expected \(expected)")
    precondition(abs(measured.bottom - expected) <= 1.0 / 64)
}
"""
program += '''
precondition(QuizPracticeGround.position(for: "kaihatuBackground") == 0.27)
precondition(QuizPracticeGround.position(for: "appliedBasicBackground") == 0.27)
precondition(QuizPracticeGround.position(for: "beginnerBackground") == nil)
precondition(QuizPracticeGround.imageName(for: "kaihatuBackground") == "kaihatuBattleBackground")
precondition(abs(QuizPracticeGround.backgroundScale(for: "kaihatuBackground") - 0.73 / 0.665) < 0.0001)
precondition(QuizPracticeGround.backgroundScale(for: "beginnerBackground") == 1)
// The camera and the layout must place the same painted floor under the monster.
let paintedFloors: [(String, CGFloat)] = [
    ("grade1CommercialBackground", 0.35), ("grade1AccountingBackground", 0.40),
    ("grade1IndustrialBackground", 0.35), ("grade1CostBackground", 0.40),
    ("itBasicBackground", 0.46), ("itStrategyBackground", 0.46),
    ("itTechnologyBackground", 0.46), ("itManagementBackground", 0.46),
    ("infoBasicBackground", 0.46), ("infoTechnologyBackground", 0.46),
    ("infoStrategyBackground", 0.44), ("infoManagementBackground", 0.44),
    ("appliedBasicBackground", 0.44), ("appliedStrategyBackground", 0.44),
    ("appliedTechnologyBackground", 0.44), ("appliedManagementBackground", 0.44),
    ("kikakuBackground", 0.46), ("unyouHoshuBackground", 0.46),
    ("kaihatuBackground", 0.335)
]
for (name, paintedFloor) in paintedFloors {
    let framedFloor = 1 - (1 - paintedFloor) * QuizPracticeGround.backgroundScale(for: name)
    precondition(abs(framedFloor - QuizPracticeGround.position(for: name)!) < 0.0001)
    for (height, top, bottom) in [(CGFloat(568), CGFloat(20), CGFloat(0)), (778, 62, 34), (1000, 24, 20)] {
        let metrics = QuestParityQuizBattleLayoutMetrics(availableHeight: height, isPad: height == 1000)
        let stage = metrics.stageHeight(groundPosition: framedFloor, topInset: top, bottomInset: bottom)
        let compact = min(stage, height == 1000 ? 128 : 98)
        let position = framedFloor - (stage - compact) / (height + top + bottom)
        let painted = 1 - (1 - paintedFloor) * QuizPracticeGround.backgroundScale(for: name, position: position)
        precondition(abs(metrics.stageHeight(groundPosition: painted, topInset: top, bottomInset: bottom) - compact) < 0.001)
    }
}
// A compact monster stage reclaims height for reading without losing floor alignment.
let phone = QuestParityQuizBattleLayoutMetrics(availableHeight: 778, isPad: false)
let oldStage = phone.stageHeight(groundPosition: 0.46, topInset: 62, bottomInset: 34)
let newStage = phone.stageHeight(groundPosition: QuizPracticeGround.battlePosition, topInset: 62, bottomInset: 34)
precondition(oldStage - newStage > 100)
precondition(newStage - QuestParityQuizBattleLayoutMetrics.groundedStageBottomInset >= 112)
// 390 x 844, the two-line insurance question and four one-line answers from the report.
let standard = QuestParityQuizBattleLayoutMetrics(availableHeight: 763, isPad: false)
let remaining = standard.availableHeight - 130 - 276
let limit = standard.stageHeight(groundPosition: QuizPracticeGround.sourcePosition(for: "kikakuBackground")!,
                                 topInset: 47, bottomInset: 34)
let insurance = QuestParityPracticeReadingAllocation(availableHeight: remaining, naturalQuestionHeight: 88,
    preferredQuestionHeight: 150, stageHeights: 142...limit)
precondition(insurance.stageHeight == 269 && insurance.questionHeight == 88)
let ninja = QuestParityQuizBattleLayoutMetrics.practiceMonsterSize(width: 390,
    height: insurance.stageHeight - QuestParityQuizBattleLayoutMetrics.groundedStageBottomInset, isPad: false)
precondition(ninja > 240 && ninja <= 390 * 0.62)
let extended = QuestParityPracticeReadingAllocation(availableHeight: remaining, naturalQuestionHeight: 500,
    preferredQuestionHeight: 150, stageHeights: 98...limit)
precondition(extended.stageHeight == 98 && extended.questionHeight == 259)
var count = 0
for (height, top, bottom) in [(CGFloat(568), CGFloat(20), CGFloat(0)), (763, 47, 34), (1000, 24, 20)] {
    let pad = height == 1000
    let metrics = QuestParityQuizBattleLayoutMetrics(availableHeight: height, isPad: pad)
    let normal = metrics.stageHeight(groundPosition: 0.27, topInset: top, bottomInset: bottom)
    for (name, position) in paintedFloors {
        let limit = metrics.stageHeight(groundPosition: position, topInset: top, bottomInset: bottom)
        precondition(QuizPracticeGround.backgroundScale(for: name, position: position + 0.01) == 1)
        for question in [CGFloat(44), 88, 150, 210, 400, 1200] {
            let available = height - 130 - (pad ? 352 : 276)
            let minimum = question > available - normal ? min(normal, pad ? 128 : 98) : normal
            let preferred: CGFloat = pad ? 180 : 150
            let reading = max(available, minimum + min(question, preferred))
            let allocation = QuestParityPracticeReadingAllocation(availableHeight: reading,
                naturalQuestionHeight: question, preferredQuestionHeight: preferred, stageHeights: minimum...limit)
            let stage = allocation.stageHeight
            precondition((minimum...limit).contains(stage))
            precondition(abs(allocation.questionHeight - min(question, reading - minimum)) < 0.001)
            let slack = reading - stage - allocation.questionHeight
            precondition(slack >= -0.001 && (slack < 0.001 || stage == limit))
            let feet = top + 46 + 8 + stage - QuestParityQuizBattleLayoutMetrics.groundedStageBottomInset
                - QuestParityQuizBattleLayoutMetrics.spriteBottomInset
            let target = feet / (height + top + bottom)
            let painted = 1 - (1 - position) * QuizPracticeGround.backgroundScale(for: name, position: target)
            precondition(abs(painted - target) < 0.001)
            count += 1
        }
    }
}
print("PASS: \\(count) compact/phone/tablet layouts, aligned floors, insurance stage \\(insurance.stageHeight), sprite \\(ninja)")
'''
program = program.replace('@ASSET_ROOT@', str(root / 'Assets.xcassets/モンスター'))
with tempfile.TemporaryDirectory(prefix='boki-grounding-') as tmp:
    path = Path(tmp) / 'main.swift'
    path.write_text(program)
    subprocess.run(['swift', str(path)], check=True)
