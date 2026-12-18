"""Compile and run companion skill checks. Run through codex-heavy-task."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
SOURCES = [
    ROOT / 'Tests/OtomoSkillTests.swift',
    ROOT / 'Gacha/LimitedGachaEvent.swift',
    ROOT / 'QuestParity/Story/QuestParityOtomoSkill.swift',
    ROOT / 'QuestParity/Story/QuestParityOtomoBattle.swift',
]

if __name__ == '__main__':
    with tempfile.TemporaryDirectory(prefix='boki-otomo-skills-') as directory:
        binary = Path(directory) / 'otomo-skills-tests'
        subprocess.run(['xcrun', 'swiftc', *map(str, SOURCES), '-o', str(binary)], check=True)
        subprocess.run([str(binary)], check=True)
