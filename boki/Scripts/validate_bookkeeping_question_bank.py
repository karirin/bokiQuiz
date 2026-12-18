"""Compile the course question arrays and check their actual reachable contents.

Checks course/UI counts, generated-source equality, IDs, choices and the reviewed
2026-10-18 corrections. This validates integration and structure, not accounting
semantics. No application data or generated source files are modified.
"""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import subprocess
import tempfile

from import_bookkeeping_generation import normalize, scalar_choice, validate

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'Docs/QuestionGeneration2026'
QUIZ = ROOT / 'Quiz/QuizList'
GRADE1 = [
    {'route': 'grade1' + subject, 'slug': 'g1-' + subject.lower(), 'target': 100,
     'file': f'Quiz/QuizList/Grade1{subject}Questions.swift'}
    for subject in ('Commercial', 'Accounting', 'Industrial', 'Cost')
]
TOKEN = re.compile(r'"(?:[^"\\]|\\.)*"|//[^\n]*|/\*.*?\*/|[\[\]]', re.S)


def array_initializer(source):
    match = re.search(r'^    let quizBeginnerList: \[QuizQuestion\] = ', source, re.M)
    if not match:
        return None
    start = match.end()
    depth = 0
    for token in TOKEN.finditer(source, start):
        if token[0] == '[':
            depth += 1
        elif token[0] == ']':
            depth -= 1
            if depth == 0:
                # Keep reviewed/generated additions on the closing line.
                end = source.index('\n', token.end())
                return source[start:end]
    raise ValueError('Unterminated question array')


def compile_bank(manifest, scratch):
    # Reuse the pure model declarations without importing the UI or Firebase.
    levels = (ROOT / 'App/PentagonShape.swift').read_text()
    review = (QUIZ / 'QuizIncorrectAnswerListView.swift').read_text()
    sync = (ROOT / 'Quiz/LearningSyncQueue.swift').read_text()
    declarations = [
        levels[levels.index('enum QuizLevel:'):levels.index('extension QuizLevel')],
        review[review.index('enum LocalReviewCategory:'):review.index('struct LocalIncorrectAnswerSaveResult')],
        sync[:sync.index('@MainActor')],
    ]
    entries = []
    # These two screens append extra arrays in their State initialization.
    extras = {'grade2CostFoundation': 'grade2CostStandardCVPQuestions',
              'grade2CostOverhead': 'grade2CostElementsOverheadQuestions'}
    for item in manifest:
        source = (ROOT / item['file']).read_text()
        value = array_initializer(source)
        if value is not None:
            name = 'audit_' + item['route']
            if item['route'] in extras:
                extra = extras[item['route']]
                if f'quizBeginnerList + {extra}' not in source:
                    raise ValueError(f'{item["route"]}: supplemental integration changed')
                value += ' + ' + extra
            declarations.append(f'let {name}: [QuizQuestion] = {value}')
        else:
            name = re.search(r'^let (\w+): \[QuizQuestion\]', source, re.M)[1]
        entries.append(f'"{item["slug"]}": {name}')
    (scratch / 'arrays.swift').write_text('\n'.join(declarations))
    (scratch / 'main.swift').write_text(
        'import Foundation\nGrade1LearningTests.run()\nlet bank: [String: [QuizQuestion]] = [\n' + ',\n'.join(entries)
        + '\n]\nlet data = try JSONEncoder().encode(bank)\n'
        + 'let decoded = try JSONDecoder().decode([String: [QuizQuestion]].self, from: data)\n'
        + 'precondition(decoded == bank, "Codable round trip")\n'
        + 'try data.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))\n')
    files = [ROOT / 'Quiz/QuizQuestion.swift', ROOT / 'Quiz/LearningAnalytics.swift',
             ROOT / 'Quiz/ReviewQuestionContent.swift', ROOT / 'Tests/Grade1LearningTests.swift',
             *sorted((QUIZ / 'ChatGPTGenerated').glob('*.swift')),
             QUIZ / 'ReviewedBookkeeping2026Questions.swift',
             *sorted(QUIZ.glob('Grade*Questions.swift')), QUIZ / 'Grade1PracticeOrder.swift',
             scratch / 'arrays.swift', scratch / 'main.swift']
    binary = scratch / 'validate'
    # One compilation avoids re-parsing the large banks once per source file.
    subprocess.run(['swiftc', '-j', '2', '-whole-module-optimization', *map(str, files),
                    '-o', str(binary)], check=True)
    subprocess.run([str(binary), str(scratch / 'bank.json')], check=True)
    return json.loads((scratch / 'bank.json').read_text())


def check_bank(bank, manifest):
    ids = set()
    flat = []
    ui = (ROOT / 'ManagerList/BookkeepingLearningView.swift').read_text()
    for item in manifest:
        questions = bank[item['slug']]
        assert len(questions) == item['target'], (item['route'], len(questions))
        if item in GRADE1:
            route = item['route']
            assert re.search(rf'route: \.{route}\b[^\n]*questionCount: {route}Questions\.count', ui)
            assert f'case .{route}: return .{route}' in ui
            assert f'case .{route}:\n            Grade1QuizView(questions: {route}Questions,' in ui
            catalog = (ROOT / 'Quiz/QuestionBankReviewCatalog.swift').read_text()
            assert f'(QuizLevel.{route}.description, {route}Questions)' in catalog
            for q in questions:
                assert q.get('sourceQuizLevel') == route, q
                assert q.get('id', '').startswith('boki-' + item['slug'] + '-'), q
            assert Counter(q['correctAnswerIndex'] for q in questions) == {i: item['target'] // 4 for i in range(4)}
        else:
            counts = re.findall(r'route: \.' + re.escape(item['route'])
                                + r'\b[^\n]*?questionCount: (\d+)', ui)
            assert counts and all(int(n) == len(questions) for n in counts), item['route']
        for q in questions:
            assert q['question'].strip() and q['explanation'].strip(), q
            assert len(q['choices']) == 4 and all(c.strip() for c in q['choices']), q
            assert len({normalize(c) for c in q['choices']}) == 4, q
            scalars = [s for c in q['choices'] if (s := scalar_choice(c)) is not None]
            assert len(scalars) == len(set(scalars)), q
            assert type(q['correctAnswerIndex']) is int and 0 <= q['correctAnswerIndex'] < 4, q
            if q.get('id') is not None:
                assert q['id'] not in ids, q['id']
                ids.add(q['id'])
        if item not in GRADE1:
            expected = json.loads((DATA / 'raw' / f'{item["slug"]}-100.json').read_text())
            expected_ids, _ = validate(expected, item['slug'])
            generated = [q for q in questions if q.get('id') in expected_ids]
            assert generated == expected, item['slug']
        flat.extend(questions)

    corrections = json.loads((ROOT / 'Docs/BookkeepingQuestionCorrections20261018.json').read_text())
    fields = ('question', 'choices', 'correctAnswerIndex', 'explanation')
    fingerprint = lambda q: json.dumps({f: q[f] for f in fields}, ensure_ascii=False, sort_keys=True)
    actual = Counter(map(fingerprint, flat))
    for correction in corrections['changes']:
        assert actual[fingerprint(correction['after'])] == 1, correction
        assert actual[fingerprint(correction['before'])] == 0, correction
    prompts = Counter(normalize(q['question']) for q in flat)
    for item in GRADE1:
        for q in bank[item['slug']]:
            assert prompts[normalize(q['question'])] == 1, q['id']
    return {
        'status': 'passed', 'courses': len(bank), 'questions': len(flat),
        'courseCounts': {slug: len(qs) for slug, qs in sorted(bank.items())},
        'correctedQuestionsChecked': len(corrections['changes']),
        'generatedQuestionsMatched': (len(manifest) - len(GRADE1)) * 100,
        'questionsWithoutID': sum(q.get('id') is None for q in flat),
        'duplicateNormalizedPromptGroups': sum(n > 1 for n in prompts.values()),
        'additionalDuplicatePromptOccurrences': sum(n - 1 for n in prompts.values() if n > 1),
        'checks': ['actual Swift model/array compilation', 'course and UI counts',
                   'four distinct nonempty choices', 'answer indices', 'nonempty explanations',
                   'non-null ID uniqueness', 'equivalent numeric choices',
                   'generated source JSON equality', 'Codable round trip',
                   'corrected content reachable; old content absent'],
        'limitation': 'Structural/integration checks do not independently solve every question.'
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path, help='Optional JSON result path')
    args = parser.parse_args()
    manifest = json.loads((DATA / 'manifest.json').read_text()) + GRADE1
    with tempfile.TemporaryDirectory(prefix='boki-question-bank-') as folder:
        bank = compile_bank(manifest, Path(folder))
    result = check_bank(bank, manifest)
    if args.report:
        args.report.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n')
    print(f'PASS: {result["courses"]} courses / {result["questions"]} questions; '
          f'{result["correctedQuestionsChecked"]} corrections / '
          f'{result["generatedQuestionsMatched"]} generated questions; '
          'course/UI counts, structure, IDs and Codable')


if __name__ == '__main__':
    main()
