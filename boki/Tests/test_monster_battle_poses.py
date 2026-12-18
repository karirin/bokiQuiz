"""Regression checks for battle artwork selection and complete learning assets.

Run with bundled Python (Pillow) after installing the battle PNGs.
"""
from pathlib import Path
import json
import subprocess
import tempfile
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
source = (ROOT / 'Quiz/QuizMonsterMotion.swift').read_text()
start = source.index('enum QuizMonsterArtworkState {')
end = source.index('\n/// A single cancellable', start)
checks = '''
func pose(_ enabled: Bool = true, _ damaged: Bool = false, _ attacking: Bool = false,
          _ attack: Bool = true, _ damage: Bool = true) -> QuizMonsterArtworkState {
    .resolve(isEnabled: enabled, isDamaged: damaged, isAttacking: attacking,
             hasAttack: attack, hasDamage: damage)
}
assert(pose() == .idle)
assert(pose(true, false, true) == .attack)
assert(pose(true, true, false) == .damage)
assert(pose(true, true, true) == .damage)
assert(pose(false, true, true) == .idle)
assert(pose(true, false, true, false) == .idle)
assert(pose(true, true, true, true, false) == .idle)
assert(pose(true, false, false) == .idle)
print("PASS: idle, attack, damage priority, pause, missing artwork, recovery")

let poses: [QuizMonsterArtworkState] = [.idle, .attack, .damage]
for name in ["grade1CommercialMonster1", "grade1IndustrialMonster2", "grade1CostMonster1"] {
    assert(poses.map { $0.mirrorsHorizontally(for: name) } == [true, false, name == "grade1CostMonster1"])
}
for name in ["grade1CommercialMonster2", "grade1AccountingMonster1", "grade1AccountingMonster2",
             "grade1IndustrialMonster1", "grade1CostMonster2", "appliedBasicMonster1", "ReviewSageDentakun"] {
    assert(poses.allSatisfy { !$0.mirrorsHorizontally(for: name) })
}
print("PASS: grade 1 pose directions and unchanged legacy artwork")
'''
with tempfile.TemporaryDirectory() as directory:
    swift = Path(directory) / 'main.swift'
    swift.write_text(source[start:end] + '\n' + checks)
    subprocess.run(['swift', str(swift)], check=True)

categories = '''itBasic itStrategy itTechnology itManagement
infoBasic infoStrategy infoTechnology infoManagement
appliedBasic appliedStrategy appliedTechnology appliedManagement
grade1Commercial grade1Accounting grade1Industrial grade1Cost
kikaku sekkei kaihatu unyouhoshu computerSystem softHard netwarkTusin ESsecurity
itZeimu infoZeimu appliedZeimu zeimu'''.split()
missing = []
invalid = []
for category in categories:
    if category.startswith('grade1'):
        background = ROOT / 'Assets.xcassets/背景' / f'{category}Background.imageset'
        image = json.loads((background / 'Contents.json').read_text())['images'][0]
        with Image.open(background / image['filename']) as stage:
            assert stage.height > stage.width
    for tier in (1, 2):
        states = ('', '-attack', '-damage') if category.startswith('grade1') else ('-attack', '-damage')
        for state in states:
            folder = ROOT / 'Assets.xcassets/モンスター' / f'{category}Monster{tier}{state}.imageset'
            if not folder.exists():
                missing.append(folder.name)
                continue
            data = json.loads((folder / 'Contents.json').read_text())
            image_path = folder / data['images'][0]['filename']
            with Image.open(image_path) as image:
                assert image.width == image.height and image.width >= 1024, image_path
                assert image.mode == 'RGBA', image_path
                alpha = image.getchannel('A')
                assert alpha.getextrema() == (0, 255), image_path
                # Detect clipped sprites and accidental opaque backgrounds.
                assert max(alpha.getpixel(p) for p in [(0, 0), (image.width-1, 0), (0, image.height-1), (image.width-1, image.height-1)]) < 16, image_path
                # Ignore nearly transparent antialiasing speckles when checking the visible silhouette.
                box = alpha.point(lambda value: 255 if value >= 128 else 0).getbbox()
                if not (box and box[0] > 0 and box[1] > 0 and box[2] < image.width and box[3] < image.height):
                    invalid.append((str(image_path), box))
assert not invalid, f'Visible silhouette touches canvas edge: {invalid}'
assert not missing, f'Missing {len(missing)} assets: {missing}'
print(f'PASS: all {len(categories) * 2} learning monsters have attack/damage PNGs, transparency and clear canvas edges')
