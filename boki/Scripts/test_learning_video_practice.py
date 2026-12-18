"""Compile the exact quiz banks referenced by the video library without the iOS UI."""
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
QUIZ = ROOT / "Quiz"


def main():
    # Use the production course types and exercises, omitting unrelated review and UI dependencies.
    course = (QUIZ / "WeaknessCourse.swift").read_text()
    catalog = (QUIZ / "WeaknessCourseCatalog.swift").read_text()
    declarations = (
        course[:course.index("extension CourseQuestion")]
        + course[course.index("struct WeaknessCourseTopic"):course.index("enum CourseStage")]
        + catalog[:catalog.index("    static func source(")]
        + catalog[catalog.index("    private static func q("):]
    )
    mapping = QUIZ / "LearningVideoPracticeQuestions.swift"
    generated = QUIZ / "QuizList/ChatGPTGenerated"
    names = re.findall(r"ChatGPTBookkeeping2026Questions\.(\w+)", mapping.read_text())
    with tempfile.TemporaryDirectory(prefix="video-practice-") as folder:
        scratch = Path(folder)
        exercises = scratch / "CourseExercises.swift"
        exercises.write_text(declarations)
        sources = [
            QUIZ / "QuizQuestion.swift", QUIZ / "LearningVideoCatalog.swift", mapping, exercises,
            QUIZ / "QuizList/ReviewedBookkeeping2026Questions.swift",
            generated / "ChatGPTBookkeeping2026Questions.swift",
            *(generated / f"{name}.swift" for name in names),
            *sorted((QUIZ / "QuizList").glob("Grade*Questions.swift")),
            ROOT / "Tests/LearningVideoPracticeQuestionsTests.swift",
        ]
        binary = scratch / "practice"
        subprocess.run(["swiftc", "-whole-module-optimization", *sources, "-o", binary], check=True)
        subprocess.run([binary, QUIZ / "learning-videos-manifest.json", QUIZ / "learning-videos-2kyu-manifest.json"], check=True)


if __name__ == "__main__":
    main()
