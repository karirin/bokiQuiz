"""Run through codex-heavy-task. Compile the real practice setup and dungeon table offline."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
quiz = (root / 'Quiz/QuizView.swift').read_text()
story = (root / 'Quiz/StoryQuizView.swift').read_text()
levels = (root / 'App/PentagonShape.swift').read_text()
source = 'import Foundation\n' + levels[levels.index('enum QuizLevel:'):levels.index('extension QuizLevel')]
source += story[story.index('struct Monster:'):story.index('struct StoryQuizView:')]
source += '''
final class PracticeHarness {
    var monsterHP = 0, monsterUnderHP = 0, monsterAttack = 0, userHp = 200, playerHP = 200
    var monsterDifficulty: MonsterDifficulty?
    var monsterBackground = "", playerExperience = 0, playerMoney = 0
    var quizLevel = QuizLevel.itBasic
'''
start = quiz.index('    func configureMonster(for')
source += quiz[start:quiz.index('\n}', start)] + '\n}\n'
with tempfile.TemporaryDirectory() as directory:
    harness = Path(directory) / 'PracticeHarness.swift'
    harness.write_text(source)
    binary = Path(directory) / 'levels'
    subprocess.run(['xcrun', 'swiftc', '-j', '2', 'Tests/MonsterDifficultyTests.swift',
                    'Quiz/MonsterDifficulty.swift', 'Quiz/MonsterNames.swift',
                    'QuestParity/Story/QuestParityOtomoProgress.swift', harness, '-o', binary],
                   cwd=root, check=True)
    subprocess.run([binary], cwd=root, check=True)
