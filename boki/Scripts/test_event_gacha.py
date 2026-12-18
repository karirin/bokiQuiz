"""Run via codex-heavy-task. Compile the actual model without SwiftUI or live Firebase."""
from pathlib import Path
import os
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def section(file, start, end):
    text = (ROOT / file).read_text()
    offset = text.index(start)
    return text[offset:text.index(end, offset)]


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="boki-event-") as directory:
        model = Path(directory) / "Model.swift"
        model.write_text(
            "import Foundation\n"
            + section("Gacha/GachaView.swift", "enum GachaRarity:", "    var gradientColors:") + "}\n"
            + section("Gacha/GachaView.swift", "enum GachaMode:", "enum GachaCatalogTier:")
            + section("Managers/AuthManager.swift", "struct Avatar:", "enum UserInitializationResult:")
            + section("Gacha/GachaFiveDrawView.swift", "struct GachaFiveReward:", "// MARK:")
            + section("App/HomeH1/HomeOtomoSpeechStyle.swift", "enum HomeOtomoSpeechStyle:", "    /// 親しみやすい") + "}\n"
        )
        binary = Path(directory) / "event-tests"
        subprocess.run(["xcrun", "swiftc", model, "Gacha/LimitedGachaEvent.swift",
                        "Gacha/GachaTransaction.swift", "Modal/AppUpdate.swift",
                        "QuestParity/Story/QuestParityOtomoSkill.swift",
                        "Tests/EventGachaTests.swift", "-o", binary], cwd=ROOT, check=True)
        for zone in ["UTC", "America/Los_Angeles"]:
            subprocess.run([binary], cwd=ROOT, env={**os.environ, "TZ": zone}, check=True)
