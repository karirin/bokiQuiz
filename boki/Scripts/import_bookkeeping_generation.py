"""Validate externally generated question JSON before producing Swift or connecting it."""
import argparse
from collections import Counter
from decimal import Decimal
import json
from pathlib import Path
import re
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'Docs/QuestionGeneration2026'
OUTPUT = ROOT / 'Quiz/QuizList/ChatGPTGenerated'
FIELDS = {'id', 'question', 'choices', 'correctAnswerIndex', 'explanation'}

def normalize(value):
    return re.sub(r'\s+', '', unicodedata.normalize('NFKC', value))

def scalar_choice(value):
    match = re.fullmatch(r'([+-]?\d+(?:\.\d+)?)(円|万円|千円|%|個|時間|倍)?',
                         normalize(value).replace(',', ''))
    if not match:
        return None
    amount, unit = Decimal(match[1]), match[2] or ''
    if unit in ('円', '万円', '千円'):
        amount *= {'円': 1, '万円': 10000, '千円': 1000}[unit]
        unit = '円'
    return amount, unit

def validate(questions, slug):
    if not isinstance(questions, list) or len(questions) != 100:
        raise ValueError(f'{slug}: exactly 100 questions required')
    ids, prompts, distribution = set(), set(), Counter()
    for number, q in enumerate(questions, 1):
        if not isinstance(q, dict) or set(q) != FIELDS:
            raise ValueError(f'{slug} #{number}: unexpected fields')
        expected = f'boki-chatgpt-20261007-{slug}-{number:03d}'
        if q['id'] != expected or q['id'] in ids:
            raise ValueError(f'{slug} #{number}: invalid ID')
        for field in ('question', 'explanation'):
            if not isinstance(q[field], str) or not q[field].strip():
                raise ValueError(f'{expected}: empty {field}')
        choices = q['choices']
        if not isinstance(choices, list) or len(choices) != 4 or any(
            not isinstance(c, str) or not c.strip() for c in choices
        ) or len({normalize(c) for c in choices}) != 4:
            raise ValueError(f'{expected}: four distinct choices required')
        scalar_values = [value for c in choices if (value := scalar_choice(c)) is not None]
        if len(set(scalar_values)) != len(scalar_values):
            raise ValueError(f'{expected}: equivalent numeric choices')
        answer = q['correctAnswerIndex']
        if type(answer) is not int or not 0 <= answer < 4:
            raise ValueError(f'{expected}: invalid answer index')
        prompt = normalize(q['question'])
        if prompt in prompts:
            raise ValueError(f'{expected}: duplicate question')
        ids.add(q['id'])
        prompts.add(prompt)
        distribution[answer] += 1
    if distribution != Counter({0: 25, 1: 25, 2: 25, 3: 25}):
        raise ValueError(f'{slug}: uneven answer distribution {dict(distribution)}')
    return ids, prompts

def swift_string(value):
    literal = json.dumps(value, ensure_ascii=False)
    return re.sub(r'\\u([0-9a-fA-F]{4})', lambda m: '\\u{' + m[1] + '}', literal)

def swift_source(route, questions):
    rows = ['// Generated from reviewed ChatGPT JSON. See Docs/QuestionGeneration2026.',
            'extension ChatGPTBookkeeping2026Questions {',
            f'    static let {route}: [QuizQuestion] = [']
    for q in questions:
        rows += ['        QuizQuestion(',
                 f'            id: {swift_string(q["id"])},',
                 f'            question: {swift_string(q["question"])},',
                 '            choices: [' + ', '.join(swift_string(x) for x in q['choices']) + '],',
                 f'            correctAnswerIndex: {q["correctAnswerIndex"]},',
                 f'            explanation: {swift_string(q["explanation"])}',
                 '        ),']
    return '\n'.join(rows + ['    ]', '}', ''])

def existing_questions():
    prompts, ids = set(), set()
    for path in (ROOT / 'Quiz').rglob('*.swift'):
        if OUTPUT in path.parents:
            continue
        text = path.read_text()
        ids.update(re.findall(r'\bid:\s*"([^"\n]+)"', text))
        for match in re.finditer(r'\bquestion:\s*("(?:[^"\\]|\\.)*")', text):
            try:
                prompts.add(normalize(json.loads(match[1])))
            except json.JSONDecodeError:
                pass
        # The prior 168 questions are authored as tuples rather than QuizQuestion literals.
        if path.name == 'ReviewedBookkeeping2026Questions.swift':
            for match in re.finditer(r'^\s*\(\s*("(?:[^"\\]|\\.)*")\s*,\s*\[', text, re.MULTILINE):
                prompts.add(normalize(json.loads(match[1])))
    return ids, prompts

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--write', action='store_true', help='Generate Swift and connect validated categories')
    parser.add_argument('--require-all', action='store_true')
    args = parser.parse_args()
    manifest = json.loads((DATA / 'manifest.json').read_text())
    old_ids, old_prompts = existing_questions()
    all_ids, all_prompts, loaded, changes = set(), set(), [], []
    connected_categories = 0
    learning_path = ROOT / 'ManagerList/BookkeepingLearningView.swift'
    learning = learning_path.read_text()
    for item in manifest:
        path = DATA / 'raw' / f'{item["slug"]}-100.json'
        if not path.exists():
            if args.require_all:
                raise ValueError(f'Missing {path.name}')
            continue
        questions = json.loads(path.read_text())
        ids, prompts = validate(questions, item['slug'])
        if ids & (old_ids | all_ids):
            raise ValueError(f'{item["slug"]}: existing or cross-category ID collision')
        if prompts & (old_prompts | all_prompts):
            raise ValueError(f'{item["slug"]}: existing or cross-category question duplication')
        all_ids |= ids
        all_prompts |= prompts
        source_path = ROOT / item['file']
        original = source_path.read_text()
        anchor = 'ReviewedBookkeeping2026Questions.' + item['route']
        addition = ' + ChatGPTBookkeeping2026Questions.' + item['route']
        if original.count(anchor) != 1:
            raise ValueError(f'{item["route"]}: expected one integration anchor')
        updated = original if anchor + addition in original else original.replace(anchor, anchor + addition)
        pattern = r'(route: \.' + re.escape(item['route']) + r'\b[^\n]*?questionCount: )(\d+)'
        counts = re.findall(pattern, learning)
        if not counts or any(int(count) not in (item['before'], item['target']) for _, count in counts):
            raise ValueError(f'{item["route"]}: unexpected UI count; inspect concurrent edits')
        generated_path = OUTPUT / f'{item["route"]}.swift'
        generated = swift_source(item['route'], questions)
        if (anchor + addition in original and generated_path.exists()
                and generated_path.read_text() == generated
                and all(int(count) == item['target'] for _, count in counts)):
            connected_categories += 1
        learning = re.sub(pattern, lambda m: m[1] + str(item['target']), learning)
        changes.append((source_path, updated))
        changes.append((generated_path, generated))
        loaded.append(dict(slug=item['slug'], route=item['route'], count=len(questions),
                           distribution=dict(Counter(q['correctAnswerIndex'] for q in questions))))
    # All validation finishes before any application sources are written.
    if args.write and loaded:
        OUTPUT.mkdir(parents=True, exist_ok=True)
        (OUTPUT / 'ChatGPTBookkeeping2026Questions.swift').write_text('enum ChatGPTBookkeeping2026Questions {}\n')
        for path, content in changes:
            path.write_text(content)
        learning_path.write_text(learning)
    integrated = len(loaded) if args.write else connected_categories
    report = dict(imported=bool(args.write), categories=len(loaded), questions=len(all_ids),
                  integratedCategories=integrated, integratedQuestions=integrated * 100,
                  existingQuestionsChecked=len(old_prompts), results=loaded)
    (DATA / 'validation.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n')
    print(json.dumps(report, ensure_ascii=False))

if __name__ == '__main__':
    main()
