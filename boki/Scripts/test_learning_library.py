"""Compile the shipped library models and verify bookkeeping-specific integration rules."""
from pathlib import Path
import subprocess
import tempfile
ROOT = Path(__file__).resolve().parents[1]
with tempfile.TemporaryDirectory(prefix="boki-library-") as directory:
    scratch = Path(directory)
    source = (ROOT / "Quiz/QuestionPremises.swift").read_text()
    core = source[:source.index("/// Badges straddle")].replace("import SwiftUI", "import Foundation")
    premises = scratch / "Premises.swift"
    premises.write_text(core)
    files = [ROOT / name for name in [
        "Tests/LearningLibraryTests.swift", "Quiz/QuizQuestion.swift",
        "Quiz/ReviewQuestionContent.swift", "Quiz/LearningLibraryAccessPolicy.swift",
        "Quiz/Glossary/GlossaryTerm.swift", "Quiz/Glossary/GlossaryTermsBookkeeping.swift",
    ]]
    binary = scratch / "library-tests"
    subprocess.run(["xcrun", "swiftc", *map(str, files), str(premises), "-o", str(binary)], check=True)
    subprocess.run([str(binary)], check=True)
