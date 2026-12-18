"""Run production playback, review timing, backup journaling and ownership regression tests."""
from pathlib import Path
import subprocess
import tempfile
ROOT = Path(__file__).resolve().parents[1]
CASES = {
    'lesson': ['Tests/BookkeepingLessonPlaybackTests.swift', 'Quiz/BookkeepingLessonPlayback.swift'],
    'review': ['Tests/AppReviewPolicyTests.swift', 'Quiz/AppReviewPolicy.swift'],
    'backup': ['Tests/LocalCloudBackupTests.swift', 'Quiz/LocalCloudBackup.swift'],
    'ownership': ['Tests/GlossaryBookmarkOwnershipTests.swift', 'Quiz/Glossary/GlossaryBookmarkStore.swift',
                  'Quiz/Glossary/GlossaryTerm.swift', 'Quiz/Glossary/GlossaryTermsBookkeeping.swift',
                  'Quiz/LearningLibraryAccessPolicy.swift', 'Quiz/QuestionBankReviewCatalog.swift',
                  'Quiz/QuizQuestion.swift'],
}
# Glossary related-question lookup lives in a large shipped question catalog. The ownership
# tests never call it; supply only that lookup boundary while compiling the real store/terms.
with tempfile.TemporaryDirectory(prefix='boki-complete-tests-') as directory:
    scratch = Path(directory)
    lookup = scratch / 'Catalog.swift'
    lookup.write_text('import Foundation\nenum QuestionBankReviewCatalog { static let allQuestions: [QuizQuestion] = [] }\n')
    for name, files in CASES.items():
        sources = [str(ROOT / f) for f in files if f != 'Quiz/QuestionBankReviewCatalog.swift']
        if name == 'ownership': sources.append(str(lookup))
        binary = scratch / name
        subprocess.run(['xcrun', 'swiftc', *sources, '-o', str(binary)], check=True)
        subprocess.run([str(binary)], check=True)
subprocess.run(['python3', str(ROOT / 'Tests/test_quiz_battle_effects.py')], check=True)
