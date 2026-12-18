import Foundation

@main
struct StudyToolGuideTests {
    static func main() {
        let suite = "StudyToolGuideTests." + UUID().uuidString
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }
        func guide(_ user: String? = "learner") -> StudyToolGuide {
            StudyToolGuide(userID: user, defaults: defaults)
        }
        precondition(guide().beginPractice() == .introduction)
        for interval in [20, 60, 180] {
            precondition(guide().beginPractice() == nil)
            for _ in 1..<interval { guide().recordAnswer() }
            precondition(guide().beginPractice() == nil)
            guide().recordAnswer()
            precondition(guide().beginPractice() == .reminder)
        }
        for _ in 0..<1000 { guide().recordAnswer() }
        precondition(guide().beginPractice() == nil)
        precondition(guide(nil).beginPractice() == .introduction)
        for _ in 0..<200 { guide(nil).recordAnswer() }
        precondition(guide(nil).beginPractice() == .reminder)
        precondition(guide(nil).beginPractice() == nil)
        guide(nil).recordUse()
        for _ in 0..<1000 { guide(nil).recordAnswer() }
        precondition(guide(nil).beginPractice() == nil)
        guide("alreadyUsed").recordUse()
        precondition(guide("alreadyUsed").beginPractice() == nil)
        precondition(guide("other").beginPractice() == .introduction)
        for _ in 0..<20 { guide("other").recordAnswer() }
        guide("other").recordUse()
        precondition(guide("other").beginPractice() == nil)
        print("Passed study tool introduction, increasing intervals, cap, tool use and user isolation")
        QuizCalculatorTests.run()
    }
}
