"""Run the production name-save state through timeout and callback races.

Run with: python3 -m unittest discover -s Tests -p 'test_name_registration_save.py'
The app has no XCTest target, so the Foundation-only state is compiled directly.
"""

from pathlib import Path
import subprocess
import tempfile
import unittest


CHECKS = r'''
func check(_ condition: @autoclosure () -> Bool, _ message: String) {
    precondition(condition(), message)
}

private func runChecks() {
var state = NameRegistrationSaveState()
let first = state.begin(name: "最初の名前", userID: "user-a")!
check(state.isSaving, "saving begins")
check(state.begin(name: "連打", userID: "user-a") == nil, "duplicate taps cannot start another save")
check(state.timeOut(first), "a missing callback times out")
check(!state.isSaving && state.result == .timedOut, "timeout releases the waiting state")
let retry = state.begin(name: "再試行の名前", userID: "user-a")!
check(!state.complete(first, success: true, currentUserID: "user-a"), "late success after timeout is ignored")
check(!state.timeOut(first), "an old timer cannot cancel the retry")
check(state.activeAttempt == retry && state.result == nil, "the retry remains active")
check(state.complete(retry, success: true, currentUserID: "user-a"), "retry can succeed")
check(state.result == .saved(retry), "success retains the submitted name")
check(!state.complete(retry, success: false, currentUserID: "user-a"), "duplicate callbacks cannot change success")
check(!state.timeOut(retry), "a late timer cannot change success")
print("PASS: timeout, retry, stale callbacks, and submitted-name capture")

state = NameRegistrationSaveState()
let pending = state.begin(name: "通信待ち", userID: "user-a")!
check(state.dismiss(), "skip works while saving")
check(!state.isSaving && state.isDismissing, "skip releases the waiting state immediately")
check(!state.complete(pending, success: true, currentUserID: "user-a"), "dismissed screens ignore late saves")
check(!state.timeOut(pending), "dismissed screens ignore late timeouts")
check(!state.dismiss(), "duplicate dismissals are ignored")
check(state.begin(name: "閉じた後", userID: "user-a") == nil, "a closing screen cannot start a save")
check(state.result == nil, "no alert result survives dismissal")
print("PASS: skip during a stalled save and callbacks after dismissal")

state = NameRegistrationSaveState()
let reopened = state.begin(name: "開き直した名前", userID: "user-a")!
check(!state.complete(pending, success: true, currentUserID: "user-a"), "an old screen cannot complete a new screen's save")
check(state.activeAttempt == reopened, "reopening has an independent request identity")
check(state.complete(reopened, success: false, currentUserID: "user-a"), "a server failure is reported")
check(!state.isSaving && state.result == .failed, "server failure releases saving controls")
print("PASS: reopening and server failure")

state = NameRegistrationSaveState()
let accountSave = state.begin(name: "アカウントA", userID: "user-a")!
check(state.complete(accountSave, success: true, currentUserID: "user-b"), "an account change finishes the waiting state")
check(!state.isSaving && state.result == .failed, "the old account's name is not applied to the new account")
print("PASS: account changes cannot apply another account's saved name")
}
runChecks()
'''


class NameRegistrationSaveTests(unittest.TestCase):
    def test_timeout_and_callback_races(self):
        root = Path(__file__).resolve().parents[1]
        source = (root / "App/ChangeNameView.swift").read_text()
        start = source.index("private struct NameRegistrationSaveState {")
        end = source.index("\nstruct ChangeNameView: View {", start)
        with tempfile.TemporaryDirectory(prefix="boki-name-save-") as directory:
            swift_file = Path(directory) / "SaveStateChecks.swift"
            swift_file.write_text("import Foundation\n" + source[start:end] + CHECKS)
            result = subprocess.run(
                ["xcrun", "swift", str(swift_file)],
                text=True, capture_output=True, timeout=120,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            print(result.stdout, end="")


if __name__ == "__main__":
    unittest.main()
