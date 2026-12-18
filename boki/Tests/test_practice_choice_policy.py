"""Exercise real source-index selection, including every correct-answer position."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
policy = (root / "Quiz/PracticeReadingPlan.swift").read_text().split("// MARK: - UIKit measurement")[0]
model = (root / "Quiz/QuizQuestion.swift").read_text().split("/// A single Firebase")[0]
program = model + "\n" + policy + r'''
var count = 0
for correct in 0..<4 {
    var q = QuizQuestion(question: "長い問題文。" + String(repeating: "決算整理の条件を確認する。", count: 15),
                         choices: ["現金6,000円", "現金8,000円", "現金10,000円", "現金12,000円"],
                         correctAnswerIndex: correct, explanation: "現金を借方に計上する。")
    let full = PracticeReadingChoicePolicy.indices(for: q, questionHeight: 120, availableQuestionHeight: 240)
    precondition(full == [0, 1, 2, 3])
    let reduced = PracticeReadingChoicePolicy.indices(for: q, questionHeight: 400, availableQuestionHeight: 200)
    precondition(reduced.count == 3 && Set(reduced).count == 3 && reduced.contains(correct))
    precondition(reduced == reduced.sorted())
    for selected in reduced {
        let afterTap = PracticeReadingChoicePolicy.indices(for: q, questionHeight: 400,
                                                           availableQuestionHeight: 200, selectedIndex: selected)
        precondition(afterTap == reduced)
        // The tap and result use the original source index; there is no displayed-index remapping.
        precondition((selected == correct) == (q.choices[selected] == q.choices[correct]))
        count += 1
    }
    let huge = PracticeReadingChoicePolicy.indices(for: q, questionHeight: 2000, availableQuestionHeight: 10)
    precondition(huge.count == 3) // Never reduce a four-choice question to two.
    let roomy = PracticeReadingChoicePolicy.indices(for: q, questionHeight: 400, availableQuestionHeight: 500)
    precondition(roomy.count == 4)
    for linked in ["上記のすべて", "選択肢4を参照する", "①と②の組合せ", "ア〜エのうち", "AとBの組合せ", "いずれも正しい", "すべてが正しい"] {
        q.explanation = linked
        precondition(PracticeReadingChoicePolicy.indices(for: q, questionHeight: 400, availableQuestionHeight: 200).count == 4)
    }
}
let sale = QuizQuestion(question: "返品商品の原価は上記売上原価にも反映済みである。修正後の売上総利益はどれか。",
    choices: ["40万円", "36万円", "39万円", "38万円"], correctAnswerIndex: 1, explanation: "")
let saleIndices = PracticeReadingChoicePolicy.indices(for: sale, questionHeight: 330, availableQuestionHeight: 220)
precondition(saleIndices.count == 3 && saleIndices.contains(1))
var referenced = sale
referenced.choices[2] = "上記の金額のどれにも当てはまらない"
precondition(PracticeReadingChoicePolicy.indices(for: referenced, questionHeight: 330, availableQuestionHeight: 220).count == 4)
let three = QuizQuestion(question: "長い問題", choices: ["A", "B", "C"], correctAnswerIndex: 2, explanation: "")
precondition(PracticeReadingChoicePolicy.indices(for: three, questionHeight: 400, availableQuestionHeight: 100) == [0, 1, 2])
let invalid = QuizQuestion(question: "問題", choices: ["A", "B", "C", "D"], correctAnswerIndex: 4, explanation: "")
precondition(PracticeReadingChoicePolicy.indices(for: invalid, questionHeight: 400, availableQuestionHeight: 100).count == 4)
print("PASS: \(count) source-index taps, all correct positions retained, stable 3/4 choices, linked choices preserved")
'''
with tempfile.TemporaryDirectory(prefix="boki-reading-choices-") as directory:
    source = Path(directory) / "main.swift"
    source.write_text(program)
    subprocess.run(["swift", str(source)], check=True)
