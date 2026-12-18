"""Exercise the real presentation model against literal questions in every local QuizList bank."""
from pathlib import Path
import json
import re
import subprocess
import tempfile
import os

root = Path(__file__).resolve().parents[1]
model = (root / "Quiz/PracticeQuestionPresentation.swift").read_text().split("// MARK: - SwiftUI")[0]
examples = (root / "Quiz/PracticeReadingExamples.swift").read_text()
bank = []
for path in sorted((root / "Quiz/QuizList").rglob("*.swift")):
    text = path.read_text()
    for qid, raw in re.findall(r'(?:id:\s*"([^"]+)",\s*)?question:\s*("(?:[^"\\\n]|\\.)*")\s*,\s*choices:', text):
        if "\\(" not in raw:
            bank.append({"id": qid or None, "question": json.loads(raw)})
    if path.name == "ReviewedBookkeeping2026Questions.swift":
        for prefix, group in re.findall(r'questions\("([^"]+)", \[(.*?)\n    \]\)', text, re.S):
            for i, raw in enumerate(re.findall(r'^\s*\(("[^"\n]+"),\s*\[', group, re.M), 1):
                bank.append({"id": f"boki-2026-{prefix}-{i:03d}", "question": json.loads(raw)})
assert len(bank) > 5000

closing = (root / "Quiz/QuizList/Grade3ClosingComprehensiveQuestions.swift").read_text()
for number, distractor, before_allowance, allowance in [
    ("036", 2, 320000 + 480000 + 560000 + 240000 + 20000 + 900000 - 270000 - 790000, 11200),
    ("117", 1, 260000 + 480000 + 190000 + 18000 + 900000 - 225000, 9600),
]:
    entry = closing.split(f'id: "n3-closing-comprehensive-{number}"', 1)[1].split("explanation:", 1)[0]
    answers, index = entry.split("choices:", 1)[1].split("correctAnswerIndex:")
    options = json.loads(answers.strip().rstrip(","))
    assert len(set(options)) == 4 and options[distractor] == f"{before_allowance:,}円"
    assert options[int(index.strip().rstrip(","))] == f"{before_allowance - allowance:,}円"

program = 'import Foundation\nstruct QuizQuestion: Decodable { var id: String?; var question: String }\n' + model + examples
program += r'''
typealias Layout = PracticeQuestionPresentation
let bank = try JSONDecoder().decode([QuizQuestion].self, from: Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1])))
let numbers = try NSRegularExpression(pattern: #"[0-9]+(?:,[0-9]{3})*(?:\.[0-9]+)?"#)
func values(_ text: String) -> [String] {
    numbers.matches(in: text, range: NSRange(text.startIndex..., in: text)).map {
        String(text[Range($0.range, in: text)!])
    }.sorted()
}
var report: [[String:String]] = []
var reviewedIDs = Set<String>()
var tables = 0, paragraphs = 0, long = 0, longCovered = 0
for q in bank {
    let id = q.id ?? ""
    if q.question.count >= 100 { long += 1 }
    guard let parts = Layout.make(for: q) else { continue }
    if q.question.count >= 100 { longCovered += 1 }
    let reviewed = Layout.reviewed(q) != nil
    if reviewed {
        reviewedIDs.insert(id)
        precondition(Layout.reviewed(QuizQuestion(id: nil, question: q.question)) == nil)
        precondition(Layout.reviewed(QuizQuestion(id: "other", question: q.question)) == nil)
        precondition(Layout.reviewed(QuizQuestion(id: id, question: q.question + "追記")) == nil)
    }
    var blocks = [String]()
    var hasTable = false
    for block in parts.blocks {
        switch block {
        case .prose(let text):
            precondition(!text.isEmpty)
            blocks.append(text)
        case .amounts(let rows):
            precondition(rows.allSatisfy { $0.count == 2 })
            blocks += rows.map { $0.joined(separator: " ") }
            hasTable = true
        case .table(let columns, let rows):
            precondition(!rows.isEmpty && (2...4).contains(columns.count))
            precondition(rows.allSatisfy { $0.count == columns.count && !$0.contains("") })
            blocks.append(columns.joined(separator: " "))
            blocks += rows.map { $0.joined(separator: " ") }
            hasTable = true
        }
    }
    let shown = (blocks + [parts.prompt]).joined(separator: "\n")
    let sourceValues = values(q.question), shownValues = values(shown)
    // Unit rates use a single 1kg column heading rather than repeating it in each row.
    if ["n2-cost-elements-overhead-002", "n2-cost-elements-overhead-043"].contains(id) {
        precondition(sourceValues.filter { $0 != "1" } == shownValues.filter { $0 != "1" } && shown.contains("1kg当たり"))
    } else {
        precondition(sourceValues == shownValues, "Numbers changed: \(id): \(sourceValues) -> \(shownValues)")
    }
    if !reviewed {
        for phrase in ["考慮しない", "未記帳", "三分法", "税抜", "税込", "他に", "借方", "貸方", "万円", "千円", "％", "間接法", "差額補充", "先入先出法", "移動平均法"] {
            precondition(q.question.components(separatedBy: phrase).count == shown.components(separatedBy: phrase).count, id)
        }
        if !hasTable {
            var source = q.question
            if !parts.prompt.isEmpty { source.removeSubrange(source.range(of: parts.prompt)!) }
            precondition(blocks.joined() == source, "Prose changed: \(id)")
        }
    }
    if hasTable { tables += 1 } else { paragraphs += 1 }
    report.append(["id": id, "source": q.question, "shown": shown, "kind": hasTable ? "table" : "paragraphs"])
}
let inventory = Layout.make(for: bank.first { $0.id == Layout.inventoryID }!)!
precondition(inventory.blocks.contains(.table(["日付", "受入", "払出", "残高"],
    [["1日（繰越）", "—", "—", "14個"], ["4日", "9個", "—", "23個"], ["10日", "—", "11個", "12個"], ["17日", "7個", "—", "19個"], ["24日", "—", "8個", "12個"]])))
precondition(inventory.blocks.contains(.prose("繰越数量と各日の受入・払出数量は正しく、他の受払いはない。")))
precondition(inventory.prompt == "必要な訂正はどれか。")
let sales = Layout.make(for: bank.first { $0.id == Layout.salesReturnID }!)!
precondition(sales.blocks.contains(.amounts([["売上高", "1,200,000円"], ["売掛金", "300,000円"], ["売上原価", "800,000円"]])))
precondition(sales.blocks.contains(.prose("仮集計した金額は次のとおりである。三分法を用いる。")))
precondition(sales.blocks.contains(.prose("期末前の掛売上返品40,000円（売価）が未記帳だった。")))
precondition(sales.blocks.contains(.prose("返品商品の原価25,000円は期末商品に既に含まれ、上記売上原価にも反映済みである。")))
precondition(sales.prompt == "修正後の売上総利益と売掛金残高はどれか。")
let parsed = Layout.splitProse("精算返金2,000円を記録した。仕訳はどれか。消費税は考慮しない。")!
precondition(parsed.blocks == [.prose("精算返金2,000円を記録した。"), .prose("消費税は考慮しない。")])
precondition(parsed.prompt == "仕訳はどれか。")
for unsafe in ["仕訳はどれか。", "前提。記帳する。", "前提。いくらか。どれか。", "前提。\nどれか。",
               "「前提。仕訳はどれか。", "「前提）。仕訳はどれか。", "前提。" + String(repeating: "長い", count: 25) + "どれか。"] {
    precondition(Layout.splitProse(unsafe) == nil)
}
let balances = Layout.make(for: bank.first { $0.id == "n3-closing-comprehensive-036" }!)!
precondition(balances.blocks.contains { if case .table(_, let rows) = $0 { return rows.count == 12 && rows[3] == ["貸倒引当金", "11,200円"] }; return false })
let trialBalance = Layout.make(for: bank.first { $0.id == "n3-closing-comprehensive-127" }!)!
precondition(trialBalance.blocks.contains { if case .table(_, let rows) = $0 { return rows.count == 11 && rows[7] == ["売上", "1,260,000円（貸方）"] }; return false })
let travel = Layout.make(for: bank.first { $0.id == "boki-chatgpt-20261007-g3-books-practice-002" }!)!
precondition(travel.blocks.contains(.table(["帳簿", "記録内容", "金額"], [["総勘定元帳", "仮払金の借方残高", "8,000円"], ["現金出納帳", "精算返金の入金", "2,000円"]])))
precondition(travel.blocks.contains(.prose("消費税は考慮しない。")))
precondition(reviewedIDs.count == 20 && tables > 20 && longCovered > 1900)
try JSONEncoder().encode(report).write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
print("PASS: \(bank.count) source entries, \(longCovered)/\(long) long entries formatted, \(tables) tables, \(paragraphs) paragraphs, \(reviewedIDs.count) manually reviewed layouts")
'''
with tempfile.TemporaryDirectory(prefix="boki-practice-reading-") as directory:
    source = Path(directory) / "main.swift"
    source.write_text(program)
    data = Path(directory) / "questions.json"
    data.write_text(json.dumps(bank, ensure_ascii=False))
    output = os.getenv("BOKI_READING_REPORT", str(Path(directory) / "report.json"))
    subprocess.run(["swift", str(source), str(data), output], check=True)
