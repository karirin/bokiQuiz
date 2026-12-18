"""Install the generated dungeon sprites and render inspection contact sheets.

Run with the bundled Python runtime (Pillow). Image generation records and the
exact prompts live in GeneratedAssets/DungeonRedesign. sips downscales the source
PNGs to 640px while preserving alpha; Pillow is only used for inspection sheets.
Existing asset names stay stable across the map, encounter modal, and battle.
"""

import hashlib
import json
from pathlib import Path
import re
import subprocess
import unicodedata

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "GeneratedAssets/DungeonRedesign"
CATALOG = next(
    p for p in (ROOT / "Assets.xcassets").iterdir()
    if unicodedata.normalize("NFC", p.name) == "ダンジョン系"
)

# Match the rewards already defined by StoryCoinModalView. The treasure's asset
# remains the same identifier; higher rewards receive richer chest materials.
REWARDS = {
    1: 100, 2: 100, 3: 100, 4: 300, 5: 200, 6: 300, 7: 200,
    8: 500, 9: 400, 10: 400, 11: 400, 12: 400, 13: 800,
    14: 600, 15: 600, **dict.fromkeys(range(16, 23), 1000),
    **dict.fromkeys(range(23, 29), 1200), 29: 1500, 30: 2000,
    300: 2000,
}


def chest_tier(reward):
    if reward <= 300:
        return "wood"
    if reward <= 600:
        return "bronze"
    if reward <= 1000:
        return "silver"
    if reward <= 1500:
        return "crystal"
    return "royal"


def inspect_sprite(path):
    with Image.open(path) as image:
        assert image.mode == "RGBA", f"Missing alpha: {path}"
        assert image.width == image.height, f"Non-square sprite: {path}"
        alpha = image.getchannel("A")
        assert alpha.getextrema() == (0, 255), f"Invalid transparency: {path}"
        # Ignore near-transparent edge pixels introduced by image generation.
        # Validate the visible silhouette without altering the installed alpha.
        bbox = alpha.point(lambda value: 255 if value > 32 else 0).getbbox()
        assert bbox, f"Empty sprite: {path}"
        assert bbox[0] > 0 and bbox[1] > 0, f"Clipped sprite: {path}"
        assert bbox[2] < image.width and bbox[3] < image.height, f"Clipped sprite: {path}"
        return {"size": list(image.size), "alphaBounds": list(bbox)}


def asset_folder(name):
    return next(
        p for p in CATALOG.glob("*.imageset")
        if unicodedata.normalize("NFC", p.stem) == name
    )


def install_sprite(record, name):
    source = Path(record["generatedPath"])
    inspect_sprite(source)
    folder = asset_folder(name)
    metadata_path = folder / "Contents.json"
    metadata = json.loads(metadata_path.read_text())
    filenames = {image["filename"] for image in metadata["images"] if image.get("filename")}
    assert len(filenames) == 1, f"Unexpected asset layout: {folder}"
    destination = folder / next(iter(filenames))
    subprocess.run(
        ["sips", "-Z", "640", str(source), "--out", str(destination)],
        check=True, capture_output=True,
    )
    return {
        "assetName": name, "sourceKey": record["key"],
        "path": str(destination.relative_to(ROOT)),
        "sha256": hashlib.sha256(destination.read_bytes()).hexdigest(),
        **inspect_sprite(destination),
    }


def contact_sheet(items, path, columns=6, cell_width=180, cell_height=196):
    rows = (len(items) + columns - 1) // columns
    sheet = Image.new("RGB", (columns * cell_width, rows * cell_height), "#e6ede9")
    draw = ImageDraw.Draw(sheet)
    for i, item in enumerate(items):
        x, y = i % columns * cell_width, i // columns * cell_height
        with Image.open(ROOT / item["path"]) as source:
            preview = source.convert("RGBA")
            preview.thumbnail((cell_width - 20, cell_height - 36))
            sheet.paste(preview, (x + (cell_width - preview.width) // 2, y + 8), preview)
        prefix = "M" if item["assetName"].startswith("モンスター") else "B" if item["assetName"].startswith("ボス") else "T"
        number = re.search(r"\d+", item["assetName"]).group()
        draw.text((x + 12, y + cell_height - 24), f"{prefix}{number} / {item['sourceKey']}", fill="#243448")
    sheet.save(path, quality=92)


def map_scale_check(items):
    """Inspection collage at the map's actual 80-point image dimensions."""
    names = ("モンスター1", "モンスター8", "モンスター14", "宝箱1", "宝箱8")
    platform_folder = asset_folder("足場1")
    metadata = json.loads((platform_folder / "Contents.json").read_text())
    filename = next(image["filename"] for image in metadata["images"] if image.get("filename"))
    with Image.open(platform_folder / filename) as source:
        platform = source.convert("RGBA")
        platform.thumbnail((80, 80))
    sheet = Image.new("RGB", (600, 320))
    draw = ImageDraw.Draw(sheet)
    for row, color in enumerate(("#e9f5e7", "#17323a")):
        draw.rectangle((0, row * 160, 600, (row + 1) * 160), fill=color)
        for col, name in enumerate(names):
            x, y = col * 120 + 20, row * 160 + 10
            sheet.paste(platform, (x, y + 65), platform)
            item = next(item for item in items if item["assetName"] == name)
            with Image.open(ROOT / item["path"]) as source:
                preview = source.convert("RGBA")
                preview.thumbnail((80, 80))
                sheet.paste(preview, (x, y), preview)
            draw.text((x, y + 130), "80 x 80", fill="#243448" if row == 0 else "#e9f5e7")
    sheet.save(OUTPUT / "map-scale-check.jpg", quality=95)


def install():
    inventory = json.loads((OUTPUT / "inventory.json").read_text())
    records = json.loads((OUTPUT / "generation-records.json").read_text())
    indexed = {record["key"]: record for record in records}
    assert set(indexed) == {item["key"] for item in inventory}, "Incomplete generation"
    installed = []
    for item in inventory:
        if item["type"] in ("monster", "boss"):
            prefix = "モンスター" if item["type"] == "monster" else "ボス"
            installed.append(install_sprite(indexed[item["key"]], prefix + str(item["id"])))
    for treasure, reward in REWARDS.items():
        installed.append(install_sprite(indexed["chest-" + chest_tier(reward)], f"宝箱{treasure}"))
    # Ensure every monster/boss/chest in the live map points to an updated asset.
    story = (ROOT / "Story/StoryView.swift").read_text()
    names = {item["assetName"] for item in installed}
    for field, prefix in (("monster", "モンスター"), ("boss", "ボス"), ("treasure", "宝箱")):
        for number in re.findall(r"\b" + field + r":\s*(\d+)", story):
            assert prefix + number in names, f"Missing map asset: {prefix}{number}"
    manifest = {
        "tool": "built-in image_gen", "date": "2026-10-18",
        "generatedCount": len(records), "installedCount": len(installed),
        "chestTiers": {str(key): chest_tier(value) for key, value in REWARDS.items()},
        "assets": installed,
    }
    (OUTPUT / "generation-manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n")
    monsters = [item for item in installed if item["assetName"].startswith("モンスター")]
    for page, start in enumerate(range(0, len(monsters), 18), 1):
        contact_sheet(monsters[start:start + 18], OUTPUT / f"monsters-{page}.jpg")
    contact_sheet([item for item in installed if item["assetName"].startswith("ボス")], OUTPUT / "bosses.jpg", columns=3, cell_width=300, cell_height=320)
    chest_examples = [next(item for item in installed if item["sourceKey"] == "chest-" + tier) for tier in ("wood", "bronze", "silver", "crystal", "royal")]
    contact_sheet(chest_examples, OUTPUT / "chests.jpg", columns=5, cell_width=220, cell_height=240)
    map_scale_check(installed)
    print(f"Installed and validated {len(installed)} dungeon assets from {len(records)} generated sprites.")


if __name__ == "__main__":
    install()
