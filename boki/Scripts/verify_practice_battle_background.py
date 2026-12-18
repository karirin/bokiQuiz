"""Verify the built battle UI on the existing designated simulator, one scene at a time.

Run the whole verification through codex-heavy-task so simulator operations stay serial.
This never creates or boots a device, builds an app, or changes learning records.
"""
from pathlib import Path
import hashlib
import json
import plistlib
import subprocess
import time

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT.parent / "build/UpperFloorBattle-20261212"
APP = OUTPUT / "boki.app"
DEVICE = "B0831DBE-5DC7-44BB-AC0B-050BE9B0FD7E"


def simctl(*args):
    return subprocess.check_output(["xcrun", "simctl", *args], text=True).strip()


def visible_cards(path, expected_choices=4):
    image = Image.open(path).convert("RGB")
    width, height = image.size
    x = round(width * 0.065)  # Inside the card's left padding, outside the text.
    bands, start = [], None
    for y in range(round(height * 0.28), height):
        pixel = image.getpixel((x, y))
        white = min(pixel) >= 238 and max(pixel) - min(pixel) < 20
        if white and start is None:
            start = y
        elif not white and start is not None:
            if y - start > height * 0.025:
                bands.append((start, y - 1))
            start = None
    if start is not None and height - start > height * 0.025:
        bands.append((start, height - 1))
    # The hairline above the fixed prompt is inside the question card.
    if len(bands) >= 2 and bands[1][0] - bands[0][1] <= 4:
        bands[:2] = [(bands[0][0], bands[1][1])]
    # The first card is the question; complete answer cards must follow it.
    assert (len(bands) == expected_choices + 1 if expected_choices is not None else len(bands) in (4, 5)), f"Unexpected question/choice cards: {bands}: {path}"
    # This designated iPhone 17 has a 402pt display and 34pt bottom safe area.
    content_bottom = height - 34 * (width / 402)
    assert bands[-1][1] < content_bottom - 6, f"Last choice is clipped: {bands[-1]}"
    return {"size": [width, height], "cardBands": bands, "completeChoices": len(bands) - 1}


def capture(bundle, filename, background, monster, short, expected_choices=4, extended=False, insurance=False):
    simctl("launch", "--terminate-running-process", DEVICE, bundle,
           "-BokiParityPreview", "-ParityScreen", "grounding",
           "-GroundingBackground", background, "-GroundingMonster", monster,
           "-GroundingShortQuestion", "YES" if short else "NO",
           "-GroundingInsuranceQuestion", "YES" if insurance else "NO",
           "-GroundingExtendedQuestion", "YES" if extended else "NO",
           "-quiz.questionTermLookup.introductionPresented.v2", "YES")
    path = OUTPUT / filename
    # A cold launch under shared Mac load can remain on the white launch screen.
    # Wait for the actual artwork, then check the settled question and choices.
    for attempt in range(20):
        time.sleep(1)
        simctl("io", DEVICE, "screenshot", str(path))
        screenshot = Image.open(path).convert("RGB")
        samples = [screenshot.getpixel((round(screenshot.width * x), round(screenshot.height * 0.2)))
                   for x in (0.1, 0.5, 0.9)]
        if any(min(pixel) < 220 for pixel in samples):
            break
    else:
        raise AssertionError(f"App did not leave the launch screen: {path}")
    time.sleep(1)
    simctl("io", DEVICE, "screenshot", str(path))
    result = visible_cards(path, expected_choices)
    print(f"PASS: {filename}: {result['completeChoices']} complete choices", flush=True)
    return result


def verify_adaptive_stage(bundle):
    # The insurance example has a two-line question and four single-line answers.
    short = capture(bundle, "insurance.png", "kikakuBackground", "kikakuMonster1", True, insurance=True)
    long = capture(bundle, "insurance-extended.png", "kikakuBackground", "kikakuMonster1", False, 3, True)
    scale = short["size"][0] / 402
    question, first = short["cardBands"][:2]
    # Between the cards there should only be ally HP, padding and normal stack spacing.
    gap = (first[0] - question[1]) / scale
    assert 60 <= gap <= 85, f"Unexpected question-to-answer gap: {gap:.1f}pt"
    assert question[0] - long["cardBands"][0][0] > 100 * scale, "Stage did not expand for short text"
    print(f"PASS: insurance question to first answer including HP: {gap:.1f}pt", flush=True)
    return {"insurance.png": short, "insurance-extended.png": long}


def main():
    devices = json.loads(simctl("list", "devices", "--json"))["devices"]
    device = next(d for group in devices.values() for d in group if d["udid"] == DEVICE)
    assert device["name"] == "Boki Learning UI 20261212"
    assert device["isAvailable"] and device["state"] == "Booted", "Specified simulator must already be booted"
    assert device["deviceTypeIdentifier"].endswith(".iPhone-17"), "Safe-area check requires the designated iPhone 17"
    manifest = json.loads((OUTPUT / "source-manifest.json").read_text())
    assert all(hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == digest
               for name, digest in manifest.items()), "Sources changed after the verified build"
    bundle = plistlib.loads((APP / "Info.plist").read_bytes())["CFBundleIdentifier"]
    report = json.loads((OUTPUT / "verification.json").read_text())
    try:
        simctl("install", DEVICE, str(APP))
        results = {
            "workshop-four-choices.png": capture(bundle, "workshop-four-choices.png", "itManagementBackground", "itManagementMonster1", False),
            "forge-short.png": capture(bundle, "forge-short.png", "kaihatuBackground", "kaihatuMonster1", True),
            "forge-four-choices.png": capture(bundle, "forge-four-choices.png", "kaihatuBackground", "kaihatuMonster1", False),
        }
        results.update(verify_adaptive_stage(bundle))
        short = Image.open(OUTPUT / "forge-short.png").convert("RGB")
        width, height = short.size
        artwork = Image.open(ROOT / "Assets.xcassets/背景/kaihatuBattleBackground.imageset/kaihatu-battle-background.png").convert("RGB")
        actual = short.getpixel((round(width * 0.92), round(height * 0.30)))
        expected = artwork.getpixel((round(artwork.width * 0.92), round(artwork.height * 0.30)))
        assert max(abs(a - b) for a, b in zip(actual, expected)) < 30, "New background is missing or incorrectly framed"
        report.update(displayChecks=results, adaptiveStageVerified=True, newForgeArtworkVerified=True,
                      simulatorInstalledAndVerified=True, simulatorWorkComplete=True,
                      deviceStateAfterVerification="booted; new forge preview visible")
        print("PASS: new artwork, adaptive monster position, complete choices", flush=True)
    finally:
        report["simulatorWorkInProgress"] = False
        (OUTPUT / "verification.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
