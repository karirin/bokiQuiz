import Foundation

@main
struct WeaknessRecoveryTests {
    static func main() throws {
        let now = Date(timeIntervalSince1970: 1_792_368_000)
        let day: TimeInterval = 86400
        let topics = WeaknessCourseCatalog.topics
        precondition(topics.count == 10 && Set(topics.map(\.id)).count == 10)

        let unclaimed = CourseAccountState()
        for topic in topics {
            precondition(unclaimed.cloud.canAccess(topic.id, subscribed: false), "Any one theme may be chosen")
            precondition(!unclaimed.cloud.canReadContent(topic.id, subscribed: false), "No lessons before choosing")
            precondition(unclaimed.cloud.canReadContent(topic.id, subscribed: true), "Premium can read every lesson")
        }

        // Both newly added ID-based questions and legacy questions lead to real themes.
        for (id, topicID) in CourseQuestionIndex.tags {
            guard let question = CourseQuestionIndex.question(id) else {
                preconditionFailure("Missing tagged question: \(id)")
            }
            precondition(CourseQuestionIndex.source(prompt: question.prompt, choices: question.choices,
                correctIndex: question.correctIndex, explanation: question.explanation)?.topicID == topicID)
        }
        for topic in topics {
            precondition(!CourseQuestionIndex.candidates(topicID: topic.id).isEmpty, topic.id)
            precondition((topic.practice + topic.checks).allSatisfy(\.isValid))
            var state = CourseAccountState()
            let original = CourseQuestionIndex.candidates(topicID: topic.id)[0]
            state.recordMistake(topicID: topic.id, question: original, selectedIndex: -1, now: now)
            let previousProgress = state.cloud.progress
            precondition(state.claimFreeTheme(topic, now: now))
            precondition(state.activeSession == nil, "Choosing reveals the lesson before starting the exercise")
            precondition(state.cloud.progress == previousProgress, "Choosing preserves existing mistakes and progress")
            precondition(state.cloud.canReadContent(topic.id, subscribed: false))
            for other in topics where other.id != topic.id {
                precondition(!state.cloud.canReadContent(other.id, subscribed: false), "Other lessons stay locked")
                precondition(!state.claimFreeTheme(other, now: now), "The free theme cannot be changed")
            }
            let claimed = state
            precondition(state.claimFreeTheme(topic, now: now.addingTimeInterval(day)))
            precondition(state == claimed, "Repeated selection cannot reset the claim or learning progress")
            let claimRestored = try JSONDecoder().decode(CourseAccountState.self,
                from: JSONEncoder().encode(state))
            precondition(claimRestored.cloud.canReadContent(topic.id, subscribed: false))
            precondition(topics.filter { claimRestored.cloud.canReadContent($0.id, subscribed: false) }.count == 1,
                         "Only the selected lesson remains free after restoring")

            func complete(at date: Date) -> CourseCompletion {
                guard let session = state.begin(topic: topic, subscribed: false, now: date) else {
                    preconditionFailure("Cannot start \(topic.id)")
                }
                precondition(session.questions.count == (session.kind == .practice ? 3 : 2))
                if session.kind == .practice {
                    precondition(session.questions.first == original)
                } else {
                    precondition(!session.questions.contains(where: { $0.prompt == original.prompt }))
                }
                while let question = state.activeSession?.currentQuestion {
                    state.activeSession?.answer(question.correctIndex)
                    state.activeSession?.advance()
                }
                guard let result = state.finish(sessionID: session.id, now: date) else {
                    preconditionFailure("Cannot finish \(topic.id)")
                }
                precondition(state.finish(sessionID: session.id, now: date) == nil, "Completion is idempotent")
                return result
            }

            let practice = complete(at: now)
            precondition(practice.progress.stage == .waiting)
            precondition(practice.progress.nextReviewAt == now.addingTimeInterval(day))
            precondition(state.begin(topic: topic, subscribed: false, now: now) == nil)
            let another = topics.first { $0.id != topic.id }!
            precondition(state.begin(topic: another, subscribed: false, now: now) == nil, "Only one free theme")
            precondition(state.cloud.canAccess(another.id, subscribed: true), "Premium unlocks other themes")
            precondition(state.cloud.canReadContent(another.id, subscribed: true))
            precondition(!state.cloud.canReadContent(another.id, subscribed: false),
                         "After subscription ends, other lessons are locked again")

            let firstCheck = complete(at: now.addingTimeInterval(day))
            precondition(firstCheck.progress.confirmedCount == 1)
            precondition(firstCheck.progress.nextReviewAt == now.addingTimeInterval(4 * day))
            let mastered = complete(at: now.addingTimeInterval(4 * day))
            precondition(mastered.progress.stage == .mastered && mastered.progress.masteredAt != nil)
            let restored = try JSONDecoder().decode(CourseAccountState.self, from: JSONEncoder().encode(state))
            precondition(restored == state, "Mastery and free theme survive persistence")
            state.recordMistake(topicID: topic.id, question: original, selectedIndex: -1,
                                now: now.addingTimeInterval(5 * day))
            precondition(state.cloud.progress[topic.id]?.stage == .needsPractice, "A new mistake reopens training")
        }

        var newAccount = CourseAccountState()
        precondition(newAccount.claimFreeTheme(topics[0], now: now))
        precondition(newAccount.cloud.progress[topics[0].id]?.stage == .needsPractice)
        precondition(newAccount.activeSession == nil)
        precondition(newAccount.begin(topic: topics[0], subscribed: false, now: now) != nil,
                     "A theme chosen without prior mistakes can begin practice")

        // Every entry shares the same five-question allowance, with next-day reset.
        let suite = "boki-recovery-tests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }
        let questions = Array(BookkeepingQuestionBank.all.prefix(6))
        precondition(ReviewAccessPolicy.available(questions, userID: "test", subscribed: false,
                                                now: now, defaults: defaults).count == 5)
        for question in questions.prefix(5) {
            precondition(ReviewAccessPolicy.record(question, userID: "test", subscribed: false,
                                                  now: now, defaults: defaults))
        }
        precondition(!ReviewAccessPolicy.record(questions[5], userID: "test", subscribed: false,
                                               now: now, defaults: defaults))
        precondition(ReviewAccessPolicy.remaining(userID: "test", now: now.addingTimeInterval(day),
                                                 defaults: defaults) == 5)
        precondition(ReviewAccessPolicy.available(questions, userID: "test", subscribed: true,
                                                now: now, defaults: defaults).count == 6)

        var progress = LocalReviewProgress(nextReviewAt: now)
        precondition(!progress.answer(correct: true, now: now))
        precondition(progress.nextReviewAt == now.addingTimeInterval(3 * day))
        precondition(!progress.answer(correct: true, now: now.addingTimeInterval(3 * day)))
        precondition(progress.nextReviewAt == now.addingTimeInterval(10 * day))
        precondition(progress.answer(correct: true, now: now.addingTimeInterval(10 * day)))
        precondition(progress.masteredAt != nil)

        // A theme checkup remains available when the problem-review allowance is exhausted.
        let checkup = ReviewDueTheme(topicID: "journal", checkupNumber: 1)
        let input = ReviewHomeInput(subscribed: false, activeSession: nil, dueReviewCount: 3,
            availableReviewCount: 0, availableFinalStageCount: 0, freeRemaining: 0,
            dueThemes: [checkup], hasReviewHistory: true, hasThemeProgress: true,
            todayActivities: [], upcoming: [])
        precondition(ReviewHomeResolver.resolve(input).state == .themeCheckup(checkup, isFreeAlternative: true))
        print("PASS: 10 themes; free-theme selection and lesson locks, downgrade and persistence; \(CourseQuestionIndex.tags.count) current-question mappings; practice, spaced checkups, mastery, retry, shared free allowance and recommendations")
    }
}
