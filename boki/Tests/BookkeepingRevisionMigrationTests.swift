import Foundation
struct DailyReviewProgress { let incorrectCount: Int; let questionCount: Int; let answeredCount: Int }
@main struct BookkeepingRevisionMigrationTests {
    static func main() throws {
        let old = QuizQuestion(id: "saved-id", question: "補助元帳に該当する帳簿はどれですか？", choices: ["現金出納帳", "売掛金元帳", "買掛金元帳", "すべて正しい"], correctAnswerIndex: 3, explanation: "補助元帳には、現金出納帳、売掛金元帳、買掛金元帳など、主要簿の内容を補完するための詳細な記録が含まれます。", sourceQuizLevel: "appliedStrategy")
        let current = QuizQuestion(id: "live-id", question: "次のうち、補助記入帳に分類される帳簿はどれですか？", choices: ["現金出納帳", "売掛金元帳", "買掛金元帳", "総勘定元帳"], correctAnswerIndex: 0, explanation: "現金出納帳は現金の収支を時系列に記録する補助記入帳です。売掛金元帳と買掛金元帳は補助元帳、総勘定元帳は主要簿に分類されます。", sourceQuizLevel: "appliedStrategy")

        let entries = [ReviewQuestionRevisionIndex.Entry(sourceLevel: "appliedStrategy", question: current)]
        let aliases = BookkeepingQuestionRevisions.aliases(for: entries)
        precondition(!aliases.isEmpty)
        ReviewQuestionContent.install { ReviewQuestionRevisionIndex(entries: entries, aliases: aliases) }
        let oldKey = ReviewQuestionRevisionIndex.rawKey(old)
        let newKey = ReviewQuestionRevisionIndex.rawKey(current)
        precondition(oldKey != newKey)
        precondition(ReviewQuestionContent.canonicalKey(oldKey) == newKey)
        let updated = ReviewQuestionContent.updated(old)
        precondition(updated.id == old.id && updated.correctAnswerIndex == current.correctAnswerIndex)
        precondition(updated.explanation == current.explanation)
        var otherCourse = old; otherCourse.sourceQuizLevel = "infoBasic"
        precondition(ReviewQuestionContent.updated(otherCourse) == otherCourse)
        precondition(ReviewQuestionContent.canonicalKey("unknown edition") == "unknown edition")
        let suite = "boki-revision-tests-" + UUID().uuidString
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }
        let now = Date()
        let state = DailyReviewState(dayKey: DailyReviewStore.dayKey(for: now), questionKeys: [oldKey], answeredKeys: [oldKey])
        let data = try JSONEncoder().encode(state)
        for prefix in ["dailyReviewState.v1.", "dailyQuickQuizState.v1."] { defaults.set(data, forKey: prefix + "owner") }
        let review = DailyReviewStore.load(userId: "owner", defaults: defaults)!
        let quick = DailyQuickQuizStore.load(userId: "owner", defaults: defaults)!
        precondition(review.questionKeys == [newKey] && review.answeredKeys == [newKey])
        precondition(quick == review)
        precondition(DailyReviewStore.remainingKeys(state: review, availableKeys: [newKey]).isEmpty)
        precondition(DailyQuickQuizStore.progress(state: quick, now: now)?.isCompleted == true)
        precondition(DailyQuickQuizStore.load(userId: "other", defaults: defaults) == nil)
        print("PASS: historical bookkeeping correction, source isolation, saved IDs and daily answered-key migration")
    }
}
