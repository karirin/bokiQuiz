"""Recompute explicit arithmetic in explanations without executing downloaded code."""
import ast
from decimal import Decimal
import json
from pathlib import Path
import re
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'Docs/QuestionGeneration2026'
TOKEN = r'(?:\d[\d,]*(?:\.\d+)?)(?:円|個|時間|kg|%|万円)?'
EXPRESSION = re.compile(r'(' + TOKEN + r'(?:\s*[+\-*/]\s*' + TOKEN + r')+)\s*=\s*(マイナス)?(-?\d[\d,]*(?:\.\d+)?)(円|個|時間|kg|%|万円)?')

def calculate(expression):
    expression = expression.replace(',', '')
    expression = re.sub(r'(\d+(?:\.\d+)?)万円', r'(\1*10000)', expression)
    expression = re.sub(r'(\d+(?:\.\d+)?)%', r'(\1/100)', expression)
    expression = re.sub(r'円|個|時間|kg', '', expression)
    def visit(node):
        if isinstance(node, ast.Constant) and type(node.value) in (int, float):
            return Decimal(str(node.value))
        if isinstance(node, ast.BinOp):
            left, right = visit(node.left), visit(node.right)
            if isinstance(node.op, ast.Add): return left + right
            if isinstance(node.op, ast.Sub): return left - right
            if isinstance(node.op, ast.Mult): return left * right
            if isinstance(node.op, ast.Div): return left / right
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub): return -visit(node.operand)
        raise ValueError('Unsupported arithmetic')
    return visit(ast.parse(expression, mode='eval').body)

def main():
    checked, mismatches, journal_entries, journal_mismatches, unsupported = [], [], [], [], []
    for path in sorted((DATA / 'raw').glob('*-100.json')):
        for q in json.loads(path.read_text()):
            explanation = unicodedata.normalize('NFKC', q['explanation'])
            explanation = explanation.replace('×', '*').replace('÷', '/').replace('−', '-')
            for match in EXPRESSION.finditer(explanation):
                # Do not treat a suffix after a parenthesized operand as a
                # complete expression, e.g. (400000-20000)*3%-5000=6400.
                prefix = explanation[:match.start()].rstrip()
                if prefix and prefix[-1] in '*/+-),.0123456789':
                    continue
                if explanation[match.end():].startswith('当たり'):
                    # A rate phrase such as "1時間当たり300円" is not a
                    # scalar equality to the first number on its right.
                    continue
                suffix = explanation[match.end():].lstrip()
                reason = None
                if re.match(r'[+\-*/]\s*\d', suffix):
                    reason = 'Right side is a compound expression, not a scalar'
                elif suffix.startswith('万'):
                    reason = 'Mixed Japanese monetary notation, such as 1万4,000円'
                elif prefix.endswith(('月数', '共通')):
                    reason = 'A prose label separates an earlier operand from this numeric suffix'
                if reason:
                    unsupported.append(dict(id=q['id'], expression=match[0], reason=reason))
                    continue
                expected = Decimal(match[3].replace(',', ''))
                if match[2]: expected = -expected
                # If all operands omit money units, compare amounts in the
                # displayed unit (e.g. 900-540=360万円), rather than yen.
                money_units_explicit = bool(re.search(r'万円|円', match[1]))
                if match[4] == '万円' and money_units_explicit: expected *= 10000
                percentage_points = match[4] == '%' and bool(re.search(r'\*\s*100$', match[1]))
                if match[4] == '%' and not percentage_points: expected /= 100
                actual = calculate(match[1])
                row = dict(id=q['id'], expression=match[0], actual=str(actual), expected=str(expected))
                if match[4] == '万円' and not money_units_explicit:
                    row['unitConvention'] = 'Operands inherit the displayed monetary unit'
                if percentage_points:
                    row['unitConvention'] = 'Percentage points; explicit multiplication by 100'
                checked.append(row)
                if abs(actual - expected) > Decimal('0.001'):
                    mismatches.append(row)
            answer = unicodedata.normalize('NFKC', q['choices'][q['correctAnswerIndex']])
            answer = answer.split('。', 1)[0]
            answer = answer.split('とし', 1)[0]
            entry = re.fullmatch(r'(?:借方\s*:|\(借\))(.+?)/(?:\s*貸方\s*:|\s*\(貸\))(.+)', answer)
            if entry:
                def amounts(side):
                    return [Decimal(n.replace(',', '')) * (10000 if unit == '万円' else 1)
                            for n, unit in re.findall(r'(\d[\d,]*(?:\.\d+)?)(万円|円)', side)]
                debit, credit = amounts(entry[1]), amounts(entry[2])
                if debit and credit:
                    row = dict(id=q['id'], debit=str(sum(debit)), credit=str(sum(credit)))
                    journal_entries.append(row)
                    if sum(debit) != sum(credit): journal_mismatches.append(row)
    report = dict(checked=len(checked), mismatches=mismatches,
                  balancedJournalEntries=len(journal_entries), journalMismatches=journal_mismatches,
                  skippedUnsupportedExpressions=unsupported,
                  scope='Explicit unparenthesized arithmetic only; does not verify accounting assumptions or rounded results.')
    (DATA / 'arithmetic-validation.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n')
    print(json.dumps(report, ensure_ascii=False))

if __name__ == '__main__': main()
