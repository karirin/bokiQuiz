"""Compile generated question arrays and verify they exactly match their source JSON."""
import json
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'Docs/QuestionGeneration2026'
OUTPUT = ROOT / 'Quiz/QuizList/ChatGPTGenerated'


def main():
    manifest = json.loads((DATA / 'manifest.json').read_text())
    loaded = [item for item in manifest if (OUTPUT / f'{item["route"]}.swift').exists()]
    entries = ',\n'.join(
        f'    ("{item["slug"]}", ChatGPTBookkeeping2026Questions.{item["route"]})'
        for item in loaded
    )
    # JSON escaping is also valid here: this path contains no control characters.
    raw_path = json.dumps(str(DATA / 'raw') + '/', ensure_ascii=False)
    harness = '''import Foundation
let categories: [(String, [QuizQuestion])] = [
ENTRIES
]
var ids = Set<String>()
for (slug, questions) in categories {
    precondition(questions.count == 100, slug)
    let url = URL(fileURLWithPath: RAW_PATH + slug + "-100.json")
    let expected = try JSONDecoder().decode([QuizQuestion].self, from: Data(contentsOf: url))
    precondition(questions == expected, slug)
    var positions = [0, 0, 0, 0]
    for question in questions {
        precondition(ids.insert(question.id!).inserted, slug)
        precondition(question.isFourChoices && Set(question.choices).count == 4, slug)
        positions[question.correctAnswerIndex] += 1
    }
    precondition(positions == [25, 25, 25, 25], slug)
    let encoded = try JSONEncoder().encode(questions)
    let roundTrip = try JSONDecoder().decode([QuizQuestion].self, from: encoded)
    precondition(roundTrip == questions, slug)
}
print("PASS: \\(categories.count) categories, \\(ids.count) questions; JSON equality, unique IDs, answer distribution, Codable round trip")
'''.replace('ENTRIES', entries).replace('RAW_PATH', raw_path)
    with tempfile.TemporaryDirectory(prefix='boki-question-swift-') as scratch:
        source = Path(scratch) / 'main.swift'
        binary = Path(scratch) / 'validate'
        source.write_text(harness)
        subprocess.run(['swiftc', str(ROOT / 'Quiz/QuizQuestion.swift'),
                        *map(str, sorted(OUTPUT.glob('*.swift'))),
                        str(source), '-o', str(binary)], check=True)
        subprocess.run([str(binary)], check=True)


if __name__ == '__main__':
    main()
