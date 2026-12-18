"""Install generated battle poses and produce contact sheets for visual review.

Uses the per-image generation records in GeneratedAssets/MonsterBattlePoses.
Existing base sprites are never changed. Run with the bundled Python (Pillow).
"""
from pathlib import Path
import hashlib
import json
import shutil
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / 'GeneratedAssets/MonsterBattlePoses'
ASSETS = ROOT / 'Assets.xcassets/モンスター'


def install():
    inventory = json.loads((OUTPUT / 'inventory.json').read_text())
    installed = []
    for monster in inventory:
        for state in ('attack', 'damage'):
            name = monster['name']
            record_path = OUTPUT / f'{name}-{state}.json'
            if not record_path.exists():
                continue
            record = json.loads(record_path.read_text())
            source = Path(record['generatedPath'])
            with Image.open(source) as image:
                assert image.width == image.height and image.width >= 1024, source
                assert image.mode == 'RGBA', source
                alpha = image.getchannel('A')
                assert alpha.getextrema() == (0, 255), source
                assert alpha.getbbox(), source
            folder = ASSETS / f'{name}-{state}.imageset'
            folder.mkdir(exist_ok=True)
            destination = folder / 'sprite.png'
            if destination.exists():
                assert hashlib.sha256(destination.read_bytes()).digest() == hashlib.sha256(source.read_bytes()).digest(), destination
            else:
                shutil.copy2(source, destination)
            (folder / 'Contents.json').write_text(json.dumps({
                'images': [{'filename': 'sprite.png', 'idiom': 'universal'}],
                'info': {'author': 'xcode', 'version': 1}
            }, indent=2) + '\n')
            installed.append({**record, 'assetPath': str(destination.relative_to(ROOT))})
    (OUTPUT / 'generation-manifest.json').write_text(json.dumps({
        'scope': '学習モード24カテゴリ・48体',
        'tool': 'built-in image_gen', 'assets': installed
    }, ensure_ascii=False, indent=2) + '\n')
    for page, start in enumerate(range(0, len(inventory), 8), 1):
        # Contact sheets are inspection artifacts; installed images retain their original pixels.
        sheet = Image.new('RGB', (1200, 8 * 185), (240, 242, 247))
        draw = ImageDraw.Draw(sheet)
        for row, monster in enumerate(inventory[start:start + 8]):
            name = monster['name']
            for column, state in enumerate(('idle', 'attack', 'damage')):
                path = Path(monster['path']) if state == 'idle' else ASSETS / f'{name}-{state}.imageset/sprite.png'
                if not path.exists():
                    continue
                with Image.open(path) as image:
                    image = image.convert('RGBA')
                    image.thumbnail((210, 165))
                    x = column * 400 + (400-image.width)//2
                    sheet.paste(image, (x, row*185), image)
                draw.text((column*400+8, row*185+167), f'{name} / {state}', fill='black')
        sheet.save(OUTPUT / f'comparison-{page}.jpg')
    print(f'Installed {len(installed)} / {len(inventory)*2} battle poses')


if __name__ == '__main__':
    install()
