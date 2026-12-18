import Foundation

@main
struct LocalCloudBackupTests {
    static func main() throws {
        var checks = 0
        func check(_ value: @autoclosure () -> Bool, _ message: String) {
            checks += 1; precondition(value(), message)
        }
        func rejects(_ message: String, _ work: () throws -> Void) {
            checks += 1
            do { try work(); preconditionFailure(message) } catch {}
        }
        let suite = "LocalCloudBackupTests." + UUID().uuidString
        let defaults = UserDefaults(suiteName: suite)!
        let temporary = FileManager.default.temporaryDirectory.appendingPathComponent(suite)
        try FileManager.default.createDirectory(at: temporary, withIntermediateDirectories: true)
        defer { defaults.removePersistentDomain(forName: suite); try? FileManager.default.removeItem(at: temporary) }
        let disk = LocalBackupDiskStore(defaults: defaults, directory: temporary.appendingPathComponent("Recovery"))
        check(Set(LocalBackupSection.allCases) == [.chapter1, .chapter2, .chapter3, .chapter4, .chapter5, .reviews, .glossary, .firstWeek], "All story chapters and learning sections are available")
        for (index, section) in [LocalBackupSection.chapter1, .chapter2, .chapter3, .chapter4, .chapter5].enumerated() {
            let uid = "story-owner-\(index)"
            let suffix = Data(uid.utf8).base64EncodedString()
            let expected = index == 0 ? "storyAdventure.progress.v1.\(suffix)" : "storyAdventure.chapterMap\(String(format: "%02d", index + 1)).v1.\(suffix)"
            check(section.defaultsKey(field: "progress", userID: uid) == expected, "Backup addresses the actual native story save")
            let source = Data("{\"chapter\":\(index + 1),\"battle\":null,\"cleared\":[0,1]}".utf8)
            defaults.set(source, forKey: expected)
            let captured = try disk.capture(section: section, userID: uid)!
            check(captured.fields == ["progress": source], "Capture exact story bytes")
            let snapshot = try LocalBackupEnvelope(userID: uid, section: section, payload: captured)
            let restored = try LocalBackupEnvelope.decode(snapshot.remoteValue, userID: uid, section: section)!
            let next = Data("{\"chapter\":\(index + 1),\"cleared\":[0,1,2]}".utf8)
            defaults.set(next, forKey: expected)
            try disk.stageRestore(restored, userID: uid)
            check(defaults.data(forKey: expected) == next, "Story restore waits for cold start")
            _ = try disk.applyPendingRestore(userID: uid)
            check(defaults.data(forKey: expected) == source, "Cold start restores the selected chapter")
            check(defaults.data(forKey: section.defaultsKey(field: "progress", userID: uid + "-other")!) == nil, "Story backup never writes another account")
        }
        let owner = "alice", other = "bob"
        let old = Data("{\"position\":3,\"hp\":80}".utf8)
        let newer = Data("{\"position\":5,\"hp\":60}".utf8)
        let key = LocalBackupSection.reviews.defaultsKey(field: "schedule", userID: owner)!
        let otherKey = LocalBackupSection.reviews.defaultsKey(field: "schedule", userID: other)!
        defaults.set(old, forKey: key)
        defaults.set(newer, forKey: otherKey)
        defaults.set(9999, forKey: "userMoney")
        defaults.set(Data("pending rewards".utf8), forKey: "pendingQuizRewards.alice")
        let captured = try disk.capture(section: .reviews, userID: owner)!
        check(captured.fields == ["schedule": old], "Capture only allowlisted, owner-scoped values")
        let absent = try disk.capture(section: .glossary, userID: owner)
        check(absent == nil, "Never upload an empty default over a real save")
        let envelope = try LocalBackupEnvelope(userID: owner, section: .reviews, payload: captured, revision: "revision1")
        let decoded = try LocalBackupEnvelope.decode(envelope.remoteValue, userID: owner, section: .reviews)
        check(decoded == envelope, "Codec round trip preserves exact bytes, empty values and dates")
        rejects("Wrong UID") { _ = try LocalBackupEnvelope.decode(envelope.remoteValue, userID: other, section: .reviews) }
        rejects("Wrong section") { _ = try LocalBackupEnvelope.decode(envelope.remoteValue, userID: owner, section: .glossary) }
        var corrupt = envelope.remoteValue; corrupt["checksum"] = "broken"
        rejects("Checksum mismatch") { _ = try LocalBackupEnvelope.decode(corrupt, userID: owner, section: .reviews) }
        corrupt = envelope.remoteValue; corrupt["schema"] = 2
        rejects("Future schema") { _ = try LocalBackupEnvelope.decode(corrupt, userID: owner, section: .reviews) }
        corrupt = envelope.remoteValue; corrupt["payload"] = "AA=="
        rejects("Damaged compressed bytes") { _ = try LocalBackupEnvelope.decode(corrupt, userID: owner, section: .reviews) }
        corrupt = envelope.remoteValue; corrupt["encoding"] = "unknown"
        rejects("Unknown compression") { _ = try LocalBackupEnvelope.decode(corrupt, userID: owner, section: .reviews) }
        let large = LocalBackupPayload(fields: ["schedule": Data(repeating: 65, count: 1_000_000)])
        let compressed = try LocalBackupEnvelope(userID: owner, section: .reviews, payload: large)
        let expanded = try LocalBackupEnvelope.decode(compressed.remoteValue, userID: owner, section: .reviews)
        check(expanded?.payload == large && (compressed.remoteValue["payload"] as! String).count < 10_000,
              "Large text snapshots preserve every original byte while reducing transfer size")
        rejects("Unallowlisted field") {
            _ = try LocalBackupEnvelope(userID: owner, section: .reviews, payload: .init(fields: ["userMoney": old]))
        }
        rejects("Oversized payload") {
            _ = try LocalBackupEnvelope(userID: owner, section: .reviews,
                payload: .init(fields: ["schedule": Data(repeating: 1, count: 12_000_001)]))
        }
        let proposed = try LocalBackupEnvelope(userID: owner, section: .reviews,
            payload: .init(fields: ["schedule": newer]), revision: "revision2")
        check(LocalBackupConflictPolicy.mayWrite(remote: nil, proposed: proposed, acknowledgedRevision: nil), "First migration")
        check(!LocalBackupConflictPolicy.mayWrite(remote: envelope, proposed: proposed, acknowledgedRevision: nil), "Do not guess on first migration conflict")
        check(LocalBackupConflictPolicy.mayWrite(remote: envelope, proposed: proposed, acknowledgedRevision: "revision1"), "CAS for known base")
        check(!LocalBackupConflictPolicy.mayWrite(remote: envelope, proposed: proposed, acknowledgedRevision: "other"), "Stale device cannot overwrite")
        check(!LocalBackupConflictPolicy.mayWrite(remote: nil, proposed: proposed, acknowledgedRevision: "revision1"), "Remote deletion is not new installation")
        check(LocalBackupConflictPolicy.mayWrite(remote: envelope, proposed: envelope, acknowledgedRevision: nil), "Lost response retry is idempotent")
        try disk.preserve(captured, section: .reviews, userID: owner, name: "before-migration")
        try disk.stageRestore(proposed, userID: owner)
        check(defaults.data(forKey: key) == old, "Staging never alters a running feature")
        check(disk.hasPendingRestore(userID: owner) && !disk.hasPendingRestore(userID: other), "Journal UID isolation")
        let noOtherRestore = try disk.applyPendingRestore(userID: other)
        check(noOtherRestore == nil && defaults.data(forKey: otherKey) == newer, "Other account cannot apply journal")
        _ = try disk.applyPendingRestore(userID: owner)
        check(defaults.data(forKey: key) == newer && !disk.hasPendingRestore(userID: owner), "Cold-start restore")
        check(defaults.integer(forKey: "userMoney") == 9999, "Never modify balances")
        check(defaults.data(forKey: "pendingQuizRewards.alice") == Data("pending rewards".utf8), "Never copy or modify reward outboxes")
        _ = try disk.applyPendingRestore(userID: owner)
        check(defaults.data(forKey: key) == newer, "Restore can only be consumed once")
        try disk.stageRestore(envelope, userID: owner)
        let playedAfterStaging = Data("{\"position\":9}".utf8)
        defaults.set(playedAfterStaging, forKey: key)
        rejects("New play after confirmation must not be rolled back") { _ = try disk.applyPendingRestore(userID: owner) }
        check(defaults.data(forKey: key) == playedAfterStaging, "A failed validation changes nothing")
        try disk.cancelPendingRestore(userID: owner)
        check(!disk.hasPendingRestore(userID: owner), "Cancel an unapplied restore")
        disk.validateContent = { _, _ in throw LocalBackupError.invalid }
        rejects("Invalid feature model") { try disk.stageRestore(envelope, userID: owner) }
        check(!disk.hasPendingRestore(userID: owner), "No partial staging for unreadable records")
        disk.validateContent = { _, _ in }
        let currentAllowance = Data("{\"day\":\"2026-10-29\",\"answeredKeys\":[\"one\"],\"consumedCount\":4}".utf8)
        let oldAllowance = Data("{\"day\":\"2026-10-29\",\"answeredKeys\":[\"two\"],\"consumedCount\":1}".utf8)
        let merged = try LocalBackupDiskStore.mergeAllowance(current: currentAllowance, incoming: oldAllowance)
        let usage = try JSONSerialization.jsonObject(with: merged) as! [String: Any]
        check(usage["consumedCount"] as? Int == 4, "Restoring cannot refund today's free usage")
        check(Set(usage["answeredKeys"] as! [String]) == ["one", "two"], "Merge consumed question identities")
        let lastDay = Data("{\"day\":\"2026-10-28\",\"answeredKeys\":[]}".utf8)
        let kept = try LocalBackupDiskStore.mergeAllowance(current: currentAllowance, incoming: lastDay)
        check(kept == currentAllowance, "Old day cannot reset today's allowance")
        // A durable started journal is replayable even after a crash between mutations.
        defaults.set(newer, forKey: key)
        try disk.stageRestore(envelope, userID: owner)
        let journalURL = temporary.appendingPathComponent("Recovery")
            .appendingPathComponent(LocalBackupPayload.hash(Data(owner.utf8))).appendingPathComponent("pending-restore.json")
        var journal = try JSONSerialization.jsonObject(with: Data(contentsOf: journalURL)) as! [String: Any]
        journal["started"] = true
        try JSONSerialization.data(withJSONObject: journal).write(to: journalURL)
        defaults.set(old, forKey: key) // first mutation completed before simulated process death
        _ = try disk.applyPendingRestore(userID: owner)
        check(defaults.data(forKey: key) == old && !disk.hasPendingRestore(userID: owner), "Crash journal replays to completion")
        let preserved = try FileManager.default.subpathsOfDirectory(atPath: temporary.path)
        check(preserved.contains { $0.contains("before-migration-reviews") }
            && preserved.contains { $0.contains("before-restore-") }, "Migration and restore recovery copies survive")

        let weekOwner = "week-a", weekOther = "week-b"
        let weekQuestion = QuizQuestion(id: "first", question: "最初の問題", choices: ["A", "B"], correctAnswerIndex: 0, explanation: "解説")
        let assignment = Date(timeIntervalSince1970: 1_800_000_000)
        let week = OtomoWeekExperiment(defaults: defaults, chooseArm: { .bubble }, emit: { _ in })
        week.enroll(userID: weekOwner, completedAt: assignment, initialMistake: weekQuestion, initialHadMistakes: true)
        week.enroll(userID: weekOther, completedAt: assignment, initialMistake: nil, initialHadMistakes: false)
        let weekKey = LocalBackupSection.firstWeek.defaultsKey(field: "state", userID: weekOwner)!
        let otherWeekKey = LocalBackupSection.firstWeek.defaultsKey(field: "state", userID: weekOther)!
        let otherWeek = defaults.data(forKey: otherWeekKey)!
        let nativeWeek = try disk.capture(section: .firstWeek, userID: weekOwner)!
        check(nativeWeek.fields["state"] == defaults.data(forKey: weekKey), "Capture actual first-week assignment bytes")
        let weekEnvelope = try LocalBackupEnvelope(userID: weekOwner, section: .firstWeek, payload: nativeWeek)
        let weekRoundTrip = try LocalBackupEnvelope.decode(weekEnvelope.remoteValue, userID: weekOwner, section: .firstWeek)!
        check(weekRoundTrip.schema == 1, "Existing schema supports first-week section")
        var incoming = try JSONSerialization.jsonObject(with: nativeWeek.fields["state"]!) as! [String: Any]
        var incomingDays = incoming["days"] as! [String: Any]
        var sourceDay = incomingDays["0"] as! [String: Any]
        sourceDay["taskQuestions"] = [try JSONSerialization.jsonObject(with: JSONEncoder().encode(weekQuestion))]
        sourceDay["taskAnswerCount"] = 1; sourceDay["taskCorrectCount"] = 1
        sourceDay["startedTask"] = true; sourceDay["finishedTask"] = true
        incomingDays["1"] = sourceDay; incoming["days"] = incomingDays
        let incomingBytes = try JSONSerialization.data(withJSONObject: incoming, options: [.sortedKeys])
        var current = incoming
        var currentDays = incomingDays, currentDay = sourceDay
        let differentQuestion = QuizQuestion(id: "different", question: "別の問題", choices: ["A", "B"], correctAnswerIndex: 0, explanation: "別の解説")
        currentDay["taskQuestions"] = [try JSONSerialization.jsonObject(with: JSONEncoder().encode(differentQuestion)), try JSONSerialization.jsonObject(with: JSONEncoder().encode(weekQuestion))]
        currentDay["taskAnswerCount"] = 1; currentDay["taskCorrectCount"] = 0
        currentDay["finishedTask"] = false; currentDay["startedTask"] = false
        currentDays["1"] = currentDay; current["days"] = currentDays
        defaults.set(try JSONSerialization.data(withJSONObject: current), forKey: weekKey)
        let completedOnAnotherDevice = try LocalBackupEnvelope(userID: weekOwner, section: .firstWeek, payload: .init(fields: ["state": incomingBytes]))
        try disk.stageRestore(completedOnAnotherDevice, userID: weekOwner)
        _ = try disk.applyPendingRestore(userID: weekOwner)
        let afterWeek = try JSONSerialization.jsonObject(with: defaults.data(forKey: weekKey)!) as! [String: Any]
        let mergedDay = (afterWeek["days"] as! [String: Any])["1"] as! [String: Any]
        check(mergedDay["finishedTask"] as? Bool == true && mergedDay["startedTask"] as? Bool == true, "Different question arrays never reissue an already finished day")
        check(mergedDay["taskAnswerCount"] as? Int == 1 && (mergedDay["taskQuestions"] as! [Any]).count == 2, "Keep local cursor and question array")
        let assigned = defaults.data(forKey: weekKey)!
        incoming["arm"] = "control"
        let reassigned = try LocalBackupEnvelope(userID: weekOwner, section: .firstWeek, payload: .init(fields: ["state": JSONSerialization.data(withJSONObject: incoming)]))
        try disk.stageRestore(reassigned, userID: weekOwner); _ = try disk.applyPendingRestore(userID: weekOwner)
        check(defaults.data(forKey: weekKey) == assigned, "Restore never changes an existing assignment")
        defaults.set(Data([255]), forKey: weekKey)
        rejects("Normal first-week restore preserves corrupted local bytes") { try OtomoWeekExperiment(defaults: defaults).restoreBackup(incomingBytes, userID: weekOwner) }
        check(defaults.data(forKey: weekKey) == Data([255]), "No implicit corruption overwrite")
        // Explicit cold-journal restore keeps a durable raw recovery copy before repair.
        try disk.stageRestore(completedOnAnotherDevice, userID: weekOwner)
        _ = try disk.applyPendingRestore(userID: weekOwner)
        try OtomoWeekExperiment.validateBackup(defaults.data(forKey: weekKey)!)
        defaults.set(Data(), forKey: weekKey)
        rejects("An empty first-week incoming payload is invalid") { _ = try LocalBackupEnvelope(userID: weekOwner, section: .firstWeek, payload: .init(fields: ["state": Data()])) }
        try disk.stageRestore(completedOnAnotherDevice, userID: weekOwner)
        _ = try disk.applyPendingRestore(userID: weekOwner)
        check(!(defaults.data(forKey: weekKey) ?? Data()).isEmpty, "Explicit cold restore preserves an empty raw original and recovers a valid cloud state")

        check(defaults.data(forKey: weekKey) != Data([255]), "Explicit cloud restore can recover corrupt local first-week data")
        check(defaults.data(forKey: otherWeekKey) == otherWeek && defaults.integer(forKey: "userMoney") == 9999, "First-week restore preserves other UID and economy")
        let savedPaths = try FileManager.default.subpathsOfDirectory(atPath: temporary.path)
        let rawPreserved = savedPaths.filter { $0.contains("before-restore-") && $0.hasSuffix("-firstWeek.json") }.contains { relative in
            guard let bytes = try? Data(contentsOf: temporary.appendingPathComponent(relative)), let value = try? JSONDecoder().decode(LocalBackupPayload.self, from: bytes) else { return false }
            return value.fields["state"] == Data([255])
        }
        check(rawPreserved, "Corrupt original remains in owner-scoped recovery copy")

        print("LocalCloudBackupTests passed (\(checks) checks)")
    }
}
