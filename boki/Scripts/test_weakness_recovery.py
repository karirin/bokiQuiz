"""Exercise recovery with the question arrays actually used by the app."""
from pathlib import Path
import subprocess
import tempfile

from validate_bookkeeping_question_bank import array_initializer

ROOT = Path(__file__).resolve().parents[1]


def main():
    # Replace only SwiftUI view construction with the exact same array expressions.
    bank = (ROOT / "Quiz/BookkeepingQuestionBank.swift").read_text()
    index = bank[bank.index("private struct CourseQuestionKey"):]
    definitions = []
    for name, view in [("basic", "Basic"), ("strategy", "Strategy"),
                       ("technology", "Technology"), ("management", "Management")]:
        source = (ROOT / f"Quiz/QuizList/QuizIT{view}ListView.swift").read_text()
        expression = array_initializer(source)
        assert expression
        if name == "management":
            expression += " + grade2CostStandardCVPQuestions"
        definitions.append(f"static let {name}: [QuizQuestion] = {expression}")
    scaffold = ("import Foundation\nenum BookkeepingQuestionBank {\n"
                + "\n".join(definitions)
                + "\nstatic let all = basic + technology + strategy + management\n}\n" + index)

    with tempfile.TemporaryDirectory(prefix="boki-recovery-") as directory:
        scratch = Path(directory)
        (scratch / "Bank.swift").write_text(scaffold)
        sources = [ROOT / "Quiz" / name for name in [
            "QuizQuestion.swift", "ReviewQuestionContent.swift", "CourseCloudCodec.swift", "WeaknessCourse.swift",
            "WeaknessCourseCatalog.swift", "HomeLearningActivity.swift",
            "DailyReviewStore.swift", "DailyQuickQuizStore.swift", "LearningEntryContext.swift",
            "ReviewAccessPolicy.swift", "ReviewHomeState.swift", "ReviewDailyActivityLog.swift",
        ]]
        sources += [ROOT / "Quiz/QuizList/ReviewedBookkeeping2026Questions.swift",
                    ROOT / "Quiz/QuizList/Grade2CostStandardCVPQuestions.swift"]
        generated = ROOT / "Quiz/QuizList/ChatGPTGenerated"
        sources += [generated / f"{name}.swift" for name in [
            "ChatGPTBookkeeping2026Questions", "grade3Journal", "grade3Books",
            "grade3Closing", "grade2CostFoundation",
        ]]
        sources += [scratch / "Bank.swift", ROOT / "Tests/WeaknessRecoveryTests.swift"]
        binary = scratch / "recovery-tests"
        subprocess.run(["xcrun", "swiftc", "-whole-module-optimization", *map(str, sources),
                        "-o", str(binary)], check=True)
        subprocess.run([str(binary)], check=True)


if __name__ == "__main__":
    main()
