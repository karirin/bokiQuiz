"""Verify compact artwork, adaptive 3/4 choices, and expanded question cards.

Run through codex-heavy-task. Uses the existing designated, booted simulator.
"""
from pathlib import Path
import hashlib
import json
import plistlib
import shutil
import subprocess
import time

from PIL import Image, ImageChops
import verify_practice_battle_background as ui

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT.parent / "build/PracticeReadingBank-20261213"


def verify_pinned_examples(bundle, results):
    capture_started = time.time()
    ui.simctl("launch", "--terminate-running-process", ui.DEVICE, bundle,
              "-BokiParityPreview", "-ParityScreen", "reading", "-PracticeReadingCapture",
              "-quiz.questionTermLookup.introductionPresented.v2", "YES")
    directory = Path(ui.simctl("get_app_container", ui.DEVICE, bundle, "data")) / "Documents/PracticeReadingVerification"
    examples = {"01-inventory": 3, "02-sales-return": 3, "03-balances": 3,
                "04-transactions": 4, "05-travel": None, "06-closing": 3}
    for example in examples:
        for suffix in ("", "-end"):
            name = example + suffix + ".png"
            source = directory / name
            for _ in range(60):
                if source.exists() and source.stat().st_mtime > capture_started:
                    break
                time.sleep(0.5)
            else:
                raise AssertionError(f"Missing new capture {name}")
            dest = OUTPUT / name
            shutil.copyfile(source, dest)
    for example in examples:
        paths = [OUTPUT / (example + suffix + ".png") for suffix in ("", "-end")]
        for path in paths:
            results[path.name] = ui.visible_cards(path, examples[example])
        before, after = [Image.open(path).convert("RGB") for path in paths]
        width, height = before.size
        bands = results[paths[0].name]["cardBands"]
        assert bands == results[paths[1].name]["cardBands"], "Question or answers moved"
        # Footer holds the prompt and expand button. It and all answer text must stay still.
        bottom = bands[0][1]
        pinned = (0, bottom - round(width * 48/402), width, height - round(width * 34/402))
        scroll = (100, bands[0][0]+12, width-100, bottom - round(width * 72/402))
        diff = ImageChops.difference(before, after)
        assert diff.crop(pinned).getbbox() is None, f"{example}: pinned content moved"
        moved = diff.crop(scroll).getbbox() is not None
        assert moved or example == "05-travel", f"{example}: conditions did not scroll"
        print(f"PASS: {example}: scrolled={moved}, prompt and {len(bands)-1} answers stayed fixed", flush=True)


def main():
    ui.OUTPUT = OUTPUT
    ui.APP = OUTPUT / "boki.app"
    devices = json.loads(ui.simctl("list", "devices", "--json"))["devices"]
    device = next(d for group in devices.values() for d in group if d["udid"] == ui.DEVICE)
    assert device["name"] == "Boki Learning UI 20261212"
    assert device["isAvailable"] and device["state"] == "Booted"
    assert device["deviceTypeIdentifier"].endswith(".iPhone-17")
    manifest = json.loads((OUTPUT / "source-manifest.json").read_text())
    assert all(hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == digest
               for name, digest in manifest.items()), "Build inputs changed"
    build_log = (OUTPUT / "simulator-build.log").read_text()
    assert "** BUILD SUCCEEDED **" in build_log and ui.DEVICE in build_log
    policy_log = (OUTPUT / "choice-policy.log").read_text()
    bank_log = OUTPUT / "bank-expanded.log"
    assert "PASS: 12 source-index taps" in policy_log
    assert "manually reviewed layouts" in (bank_log.read_text() if bank_log.exists() else policy_log)
    built = ROOT.parent / "build/DD/Build/Products/Debug-iphonesimulator/boki.app"
    binary = built / "boki.debug.dylib"
    assert binary.stat().st_mtime >= (OUTPUT / "source-manifest.json").stat().st_mtime
    if not ui.APP.exists():
        subprocess.run(["ditto", str(built), str(ui.APP)], check=True)
        subprocess.run(["codesign", "--force", "--deep", "--sign", "-", str(ui.APP)], check=True)
    assert (ui.APP / binary.name).stat().st_mtime >= binary.stat().st_mtime, "Stale signed copy"
    subprocess.run(["codesign", "--verify", "--deep", "--strict", str(ui.APP)], check=True)
    bundle = plistlib.loads((ui.APP / "Info.plist").read_bytes())["CFBundleIdentifier"]
    assert bundle == "Swift-Beginners-app.boki"
    report = {"simulatorUDID": ui.DEVICE, "simulatorWorkInProgress": True,
              "simulatorWorkComplete": False,
              "scope": "local source and simulator only; no App Store submission"}
    (OUTPUT / "verification.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n")
    try:
        ui.simctl("install", ui.DEVICE, str(ui.APP))
        results = {
            "short-four-choices.png": ui.capture(bundle, "short-four-choices.png", "kaihatuBackground", "kaihatuMonster1", True),
            "long-adaptive-choices.png": ui.capture(bundle, "long-adaptive-choices.png", "kaihatuBackground", "kaihatuMonster1", False, None),
            "extended-three-choices.png": ui.capture(bundle, "extended-three-choices.png", "kaihatuBackground", "kaihatuMonster1", False, 3, True),
        }
        short_band = results["short-four-choices.png"]["cardBands"][0]
        long_band = results["extended-three-choices.png"]["cardBands"][0]
        assert long_band[0] < short_band[0], "Compact stage did not free space"
        assert long_band[1] - long_band[0] > short_band[1] - short_band[0]
        verify_pinned_examples(bundle, results)
        report.update(displayChecks=results, fixedPromptsAndChoices=True, expandedQuestionVerified=True,
                      simulatorInstalledAndVerified=True, simulatorWorkComplete=True)
        print("PASS: 4 choices on short text, 3 choices on extended text, table and paragraph scroll verified", flush=True)
    finally:
        report["simulatorWorkInProgress"] = False
        (OUTPUT / "verification.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
