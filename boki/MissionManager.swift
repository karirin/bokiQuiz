//
//  MissionManager.swift
//  boki
//

import Foundation
import Firebase

class MissionManager: ObservableObject {
    @Published var missions: [Mission] = []
    @Published var isLoading = false
    @Published var selectedCategory: MissionCategory = .daily

    static let shared = MissionManager()
    private let authManager = AuthManager.shared
    private var loadedUserId: String?
    private var isLoadingInitialState = false
    private var pendingInitialLoadCompletions: [(Bool) -> Void] = []

    @Published var lastDailyReset: Date?
    @Published var lastWeeklyReset: Date?

    private init() {
        setupDefaultMissions()
    }

    // MARK: - Filtered Missions

    var dailyMissions: [Mission]  { missions.filter { $0.category == .daily } }
    var weeklyMissions: [Mission] { missions.filter { $0.category == .weekly } }
    var normalMissions: [Mission] { missions.filter { $0.category == .normal } }

    func missionsForCategory(_ category: MissionCategory) -> [Mission] {
        missions.filter { $0.category == category }
    }

    // MARK: - Completion Bonus

    var isDailyAllCompleted: Bool {
        let d = dailyMissions; return !d.isEmpty && d.allSatisfy { $0.isCompleted }
    }

    var isWeeklyAllCompleted: Bool {
        let w = weeklyMissions; return !w.isEmpty && w.allSatisfy { $0.isCompleted }
    }

    func completedCount(for category: MissionCategory) -> Int {
        missionsForCategory(category).filter { $0.isCompleted && !$0.isClaimed }.count
    }

    var totalClaimableCount: Int {
        missions.filter { $0.isCompleted && !$0.isClaimed }.count
    }

    // MARK: - Reset Timer

    var nextDailyReset: Date {
        let cal = Calendar.current
        let now = Date()
        var c = cal.dateComponents([.year, .month, .day], from: now)
        c.hour = 0; c.minute = 0; c.second = 0
        guard let midnight = cal.date(from: c) else { return now }
        return now >= midnight ? (cal.date(byAdding: .day, value: 1, to: midnight) ?? now) : midnight
    }

    var nextWeeklyReset: Date {
        let cal = Calendar.current
        let now = Date()
        var c = cal.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now)
        c.weekday = 2; c.hour = 0; c.minute = 0; c.second = 0
        guard let monday = cal.date(from: c) else { return now }
        return now >= monday ? (cal.date(byAdding: .weekOfYear, value: 1, to: monday) ?? now) : monday
    }

    func timeUntilReset(for category: MissionCategory) -> TimeInterval {
        switch category {
        case .daily:  return max(nextDailyReset.timeIntervalSince(Date()), 0)
        case .weekly: return max(nextWeeklyReset.timeIntervalSince(Date()), 0)
        case .normal: return 0
        }
    }

    // MARK: - Default Missions

    private func setupDefaultMissions() {
        missions = defaultDailyMissions() + defaultWeeklyMissions() + defaultNormalMissions()
    }

    private func defaultDailyMissions() -> [Mission] {
        [
            Mission(type: .answer,
                    category: .daily,
                    title: "問題を5回解こう",
                    description: "今日中に問題を5回解答しましょう",
                    targetCount: 5,
                    rewardCoin: 50,
                    rewardIcon: "ミッション問題"),

            Mission(type: .correctAnswer,
                    category: .daily,
                    title: "正解を3回しよう",
                    description: "今日中に問題に3回正解しましょう",
                    targetCount: 3,
                    rewardCoin: 30,
                    rewardIcon: "ミッション正解"),

            Mission(type: .gacha,
                    category: .daily,
                    title: "ガチャを1回引こう",
                    description: "今日中にガチャを1回引きましょう",
                    targetCount: 1,
                    rewardCoin: 20,
                    rewardIcon: "ミッションガチャ"),
        ]
    }

    private func defaultWeeklyMissions() -> [Mission] {
        [
            Mission(type: .answer,
                    category: .weekly,
                    title: "問題を30回解こう",
                    description: "今週中に問題を30回解答しましょう",
                    targetCount: 30,
                    rewardCoin: 200,
                    rewardIcon: "ミッション問題",
                    rewardItemType: .staminaPotion,
                    rewardItemAmount: 2),

            Mission(type: .correctAnswer,
                    category: .weekly,
                    title: "正解を15回しよう",
                    description: "今週中に問題に15回正解しましょう",
                    targetCount: 15,
                    rewardCoin: 150,
                    rewardIcon: "ミッション正解",
                    rewardItemType: .normalGachaTicket,
                    rewardItemAmount: 1),

            Mission(type: .story,
                    category: .weekly,
                    title: "ストーリーを3回クリアしよう",
                    description: "今週中にストーリーモードを3回クリアしましょう",
                    targetCount: 3,
                    rewardCoin: 200,
                    rewardIcon: "ミッション問題",
                    rewardItemType: .rareGachaTicket,
                    rewardItemAmount: 1),

            Mission(type: .dailyComplete,
                    category: .weekly,
                    title: "デイリーミッションを3日全クリアしよう",
                    description: "デイリーミッションを3日間すべてクリアしましょう",
                    targetCount: 3,
                    rewardCoin: 300,
                    rewardIcon: "デイリー全クリア",
                    rewardItemType: .mekaGachaTicket,
                    rewardItemAmount: 1),
        ]
    }

    private func defaultNormalMissions() -> [Mission] {
        [
            Mission(type: .answer,
                    category: .normal,
                    title: "問題を14回解こう",
                    description: "問題を14回解答しましょう",
                    targetCount: 14,
                    rewardCoin: 100,
                    rewardIcon: "ミッション問題",
                    rewardItemType: .staminaPotion,
                    rewardItemAmount: 1),

            Mission(type: .correctAnswer,
                    category: .normal,
                    title: "正解を4回しよう",
                    description: "問題に4回正解しましょう",
                    targetCount: 4,
                    rewardCoin: 50,
                    rewardIcon: "ミッション正解",
                    rewardItemType: .normalGachaTicket,
                    rewardItemAmount: 1),

            Mission(type: .avatar,
                    category: .normal,
                    title: "おともを9体仲間にしよう",
                    description: "ガチャでおともを9体獲得しましょう",
                    targetCount: 9,
                    rewardCoin: 200,
                    rewardIcon: "ライムル",
                    rewardItemType: .rareGachaTicket,
                    rewardItemAmount: 1),

            Mission(type: .gacha,
                    category: .normal,
                    title: "ガチャを10回引こう",
                    description: "ガチャを10回引いてみましょう",
                    targetCount: 10,
                    rewardCoin: 150,
                    rewardIcon: "ミッションガチャ",
                    rewardItemType: .rareGachaTicket,
                    rewardItemAmount: 1),

            Mission(type: .level,
                    category: .normal,
                    title: "レベル4に到達しよう",
                    description: "経験値を貯めてレベル4に到達しましょう",
                    targetCount: 4,
                    rewardCoin: 300,
                    rewardIcon: "ミッションレベル",
                    rewardItemType: .boostTicket,
                    rewardItemAmount: 1),

            Mission(type: .experience,
                    category: .normal,
                    title: "経験値を500獲得しよう",
                    description: "問題に答えて経験値を500獲得しましょう",
                    targetCount: 500,
                    rewardCoin: 250,
                    rewardIcon: "ミッション経験値",
                    rewardItemType: .staminaPotion,
                    rewardItemAmount: 2),

            Mission(type: .money,
                    category: .normal,
                    title: "コインを1000枚集めよう",
                    description: "様々な方法でコインを1000枚集めましょう",
                    targetCount: 1000,
                    rewardCoin: 500,
                    rewardIcon: "ミッションコイン",
                    rewardItemType: .mekaGachaTicket,
                    rewardItemAmount: 1),

            Mission(type: .login,
                    category: .normal,
                    title: "7日連続ログインしよう",
                    description: "7日連続でログインしましょう",
                    targetCount: 7,
                    rewardCoin: 200,
                    rewardIcon: "ミッションログイン",
                    rewardItemType: .normalGachaTicket,
                    rewardItemAmount: 2),

            Mission(type: .dungeonStep,
                    category: .normal,
                    title: "ダンジョンを30コマ進もう",
                    description: "ダンジョンで30コマ以上進みましょう",
                    targetCount: 30,
                    rewardCoin: 200,
                    rewardIcon: "足場1",
                    rewardItemType: .staminaPotion,
                    rewardItemAmount: 2),
        ]
    }

    private func allDefaultMissions() -> [Mission] {
        defaultDailyMissions() + defaultWeeklyMissions() + defaultNormalMissions()
    }

    private func configuredMission(for type: MissionType, category: MissionCategory) -> Mission? {
        allDefaultMissions().first { $0.type == type && $0.category == category }
    }

    private func applyRewardConfig(to mission: Mission) -> Mission {
        guard let configured = configuredMission(for: mission.type, category: mission.category) else { return mission }
        return Mission(id: mission.id, type: mission.type, category: mission.category,
                       title: mission.title, description: mission.description,
                       targetCount: mission.targetCount, currentCount: mission.currentCount,
                       rewardCoin: configured.rewardCoin, rewardIcon: configured.rewardIcon,
                       rewardItemType: configured.rewardItemType,
                       rewardItemAmount: configured.rewardItemAmount,
                       isCompleted: mission.isCompleted, isClaimed: mission.isClaimed)
    }

    func itemRewards(for mission: Mission) -> [InventoryReward] {
        guard let type = mission.rewardItemType, mission.rewardItemAmount > 0 else { return [] }
        return [InventoryReward(type: type, amount: mission.rewardItemAmount)]
    }

    private func mergedRewards(_ rewards: [InventoryReward]) -> [InventoryReward] {
        let totals = rewards.reduce(into: [InventoryItemType: Int]()) { $0[$1.type, default: 0] += $1.amount }
        return InventoryItemType.allCases.compactMap { type in
            guard let amount = totals[type], amount > 0 else { return nil }
            return InventoryReward(type: type, amount: amount)
        }
    }

    // MARK: - Firebase Operations

    func fetchMissions(completion: @escaping (Bool) -> Void) {
        guard let userId = authManager.currentUserId else { completion(false); return }
        isLoading = true
        let ref = Database.database().reference().child("missions").child(userId)

        ref.observeSingleEvent(of: .value) { [weak self] snapshot in
            guard let self = self else { return }

            if let resetData = (snapshot.value as? [String: Any])?["resetDates"] as? [String: Any] {
                if let s = resetData["lastDailyReset"]  as? String { self.lastDailyReset  = ISO8601DateFormatter().date(from: s) }
                if let s = resetData["lastWeeklyReset"] as? String { self.lastWeeklyReset = ISO8601DateFormatter().date(from: s) }
            }

            if let list = (snapshot.value as? [String: Any])?["list"] as? [[String: Any]] {
                self.loadedUserId = userId
                self.missions = list.compactMap { self.parseMission($0) }.map { self.applyRewardConfig(to: $0) }
                self.checkAndResetMissions()
            } else {
                self.loadedUserId = userId
                self.syncMissionsWithCurrentProgress { success in
                    if !success { self.loadedUserId = nil }
                    completion(success)
                }
                return
            }

            self.isLoading = false
            completion(true)
        }
    }

    private func parseMission(_ dict: [String: Any]) -> Mission? {
        guard let id          = dict["id"]           as? String,
              let typeStr     = dict["type"]         as? String,
              let type        = MissionType(rawValue: typeStr),
              let title       = dict["title"]        as? String,
              let description = dict["description"]  as? String,
              let target      = dict["targetCount"]  as? Int,
              let current     = dict["currentCount"] as? Int,
              let coin        = dict["rewardCoin"]   as? Int,
              let icon        = dict["rewardIcon"]   as? String,
              let completed   = dict["isCompleted"]  as? Bool,
              let claimed     = dict["isClaimed"]    as? Bool else { return nil }

        let catStr     = dict["category"]        as? String ?? "normal"
        let category   = MissionCategory(rawValue: catStr) ?? .normal
        let itemType   = (dict["rewardItemType"] as? String).flatMap(InventoryItemType.init(rawValue:))
        let itemAmount = dict["rewardItemAmount"] as? Int ?? 0

        return Mission(id: id, type: type, category: category, title: title, description: description,
                       targetCount: target, currentCount: current, rewardCoin: coin, rewardIcon: icon,
                       rewardItemType: itemType, rewardItemAmount: itemAmount,
                       isCompleted: completed, isClaimed: claimed)
    }

    // MARK: - Reset Logic

    func checkAndResetMissions() {
        let cal = Calendar.current
        let now = Date()

        if let last = lastDailyReset {
            if !cal.isDate(last, inSameDayAs: now) { resetDailyMissions() }
        } else { lastDailyReset = now }

        if let last = lastWeeklyReset {
            let lw = cal.component(.weekOfYear, from: last)
            let cw = cal.component(.weekOfYear, from: now)
            let ly = cal.component(.year, from: last)
            let cy = cal.component(.year, from: now)
            if lw != cw || ly != cy { resetWeeklyMissions() }
        } else { lastWeeklyReset = now }
    }

    private func resetDailyMissions() {
        if isDailyAllCompleted {
            updateMissionProgress(type: .dailyComplete, category: .weekly, increment: 1) { _ in }
        }
        missions.removeAll { $0.category == .daily }
        missions.append(contentsOf: defaultDailyMissions())
        lastDailyReset = Date()
        saveMissions { _ in }
    }

    private func resetWeeklyMissions() {
        missions.removeAll { $0.category == .weekly }
        missions.append(contentsOf: defaultWeeklyMissions())
        lastWeeklyReset = Date()
        saveMissions { _ in }
    }

    // MARK: - Save

    func saveMissions(completion: @escaping (Bool) -> Void) {
        guard let userId = authManager.currentUserId else { completion(false); return }
        let fmt = ISO8601DateFormatter()
        let list = missions.map { m -> [String: Any] in
            [
                "id": m.id, "type": m.type.rawValue, "category": m.category.rawValue,
                "title": m.title, "description": m.description,
                "targetCount": m.targetCount, "currentCount": m.currentCount,
                "rewardCoin": m.rewardCoin, "rewardIcon": m.rewardIcon,
                "rewardItemType": m.rewardItemType?.rawValue ?? "",
                "rewardItemAmount": m.rewardItemAmount,
                "isCompleted": m.isCompleted, "isClaimed": m.isClaimed
            ]
        }
        let data: [String: Any] = [
            "list": list,
            "resetDates": [
                "lastDailyReset":  fmt.string(from: lastDailyReset  ?? Date()),
                "lastWeeklyReset": fmt.string(from: lastWeeklyReset ?? Date())
            ]
        ]
        Database.database().reference().child("missions").child(userId).setValue(data) { error, _ in
            completion(error == nil)
        }
    }

    // MARK: - Sync with Current Progress

    func syncMissionsWithCurrentProgress(completion: ((Bool) -> Void)? = nil) {
        guard authManager.currentUserId != nil else { completion?(false); return }
        let group = DispatchGroup()

        group.enter()
        authManager.fetchUserExperienceAndLevel()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            if let lv = self?.authManager.level { self?.updateAllMatchingMissions(type: .level, value: lv) }
            if let ex = self?.authManager.experience { self?.updateAllMatchingMissions(type: .experience, value: ex) }
            group.leave()
        }

        group.enter()
        authManager.getUserMoney { [weak self] money in
            self?.updateAllMatchingMissions(type: .money, value: money)
            group.leave()
        }

        group.enter()
        authManager.fetchAvatars { [weak self] in
            let count = self?.authManager.avatars.reduce(0) { $0 + $1.count } ?? 0
            self?.updateAllMatchingMissions(type: .avatar, value: count)
            group.leave()
        }

        group.notify(queue: .main) { [weak self] in
            self?.lastDailyReset  = Date()
            self?.lastWeeklyReset = Date()
            self?.saveMissions { success in
                self?.isLoading = false
                completion?(success)
            }
        }
    }

    private func updateAllMatchingMissions(type: MissionType, value: Int) {
        for i in missions.indices where missions[i].type == type && !missions[i].isCompleted {
            missions[i].currentCount = value
            if missions[i].currentCount >= missions[i].targetCount { missions[i].isCompleted = true }
        }
    }

    // MARK: - Progress Updates

    func updateMissionProgress(type: MissionType, increment: Int = 1, completion: @escaping (Bool) -> Void) {
        ensureMissionsLoaded { [weak self] success in
            guard let self, success else { completion(false); return }
            self.updateLoadedMissionProgress(type: type, increment: increment, completion: completion)
        }
    }

    func updateMissionProgress(type: MissionType, category: MissionCategory, increment: Int = 1, completion: @escaping (Bool) -> Void) {
        ensureMissionsLoaded { [weak self] success in
            guard let self, success else { completion(false); return }
            self.updateLoadedMissionProgress(type: type, category: category, increment: increment, completion: completion)
        }
    }

    func updateMissionProgressWithValue(type: MissionType, currentValue: Int, completion: @escaping (Bool) -> Void) {
        ensureMissionsLoaded { [weak self] success in
            guard let self, success else { completion(false); return }
            var updated = false
            for i in self.missions.indices where self.missions[i].type == type && !self.missions[i].isCompleted {
                self.missions[i].currentCount = currentValue
                if self.missions[i].currentCount >= self.missions[i].targetCount { self.missions[i].isCompleted = true }
                updated = true
            }
            guard updated else { completion(false); return }
            self.saveMissions(completion: completion)
        }
    }

    private func ensureMissionsLoaded(completion: @escaping (Bool) -> Void) {
        guard let userId = authManager.currentUserId else { completion(false); return }
        if loadedUserId == userId { completion(true); return }

        pendingInitialLoadCompletions.append(completion)
        guard !isLoadingInitialState else { return }
        isLoadingInitialState = true

        fetchMissions { [weak self] success in
            guard let self else { return }
            self.isLoadingInitialState = false
            if success { self.loadedUserId = userId }
            let completions = self.pendingInitialLoadCompletions
            self.pendingInitialLoadCompletions.removeAll()
            completions.forEach { $0(success) }
        }
    }

    private func updateLoadedMissionProgress(type: MissionType, increment: Int, completion: @escaping (Bool) -> Void) {
        var updated = false
        for i in missions.indices where missions[i].type == type && !missions[i].isCompleted {
            missions[i].currentCount += increment
            if missions[i].currentCount >= missions[i].targetCount { missions[i].isCompleted = true }
            updated = true
        }
        guard updated else { completion(false); return }
        saveMissions(completion: completion)
    }

    private func updateLoadedMissionProgress(type: MissionType, category: MissionCategory, increment: Int, completion: @escaping (Bool) -> Void) {
        guard let i = missions.firstIndex(where: { $0.type == type && $0.category == category && !$0.isCompleted }) else {
            completion(false); return
        }
        missions[i].currentCount += increment
        if missions[i].currentCount >= missions[i].targetCount { missions[i].isCompleted = true }
        saveMissions(completion: completion)
    }

    // MARK: - Claim Rewards

    func claimReward(missionId: String, completion: @escaping (Bool, Int, [InventoryReward]) -> Void) {
        guard let i = missions.firstIndex(where: { $0.id == missionId }),
              missions[i].isCompleted && !missions[i].isClaimed else {
            completion(false, 0, []); return
        }
        let coin  = missions[i].rewardCoin
        let items = itemRewards(for: missions[i])
        missions[i].isClaimed = true
        authManager.addMoney(amount: coin)
        authManager.addItems(items) { _ in
            self.saveMissions { success in completion(success, coin, items) }
        }
    }

    func claimAllRewards(for category: MissionCategory? = nil, completion: @escaping (Bool, Int, [InventoryReward]) -> Void) {
        let targets: [Mission]
        if let cat = category {
            targets = missions.filter { $0.category == cat && $0.isCompleted && !$0.isClaimed }
        } else {
            targets = missions.filter { $0.isCompleted && !$0.isClaimed }
        }
        let totalCoin  = targets.reduce(0) { $0 + $1.rewardCoin }
        let totalItems = mergedRewards(targets.flatMap { itemRewards(for: $0) })
        guard totalCoin > 0 || !totalItems.isEmpty else { completion(false, 0, []); return }

        for i in missions.indices {
            if let cat = category {
                if missions[i].category == cat && missions[i].isCompleted && !missions[i].isClaimed { missions[i].isClaimed = true }
            } else {
                if missions[i].isCompleted && !missions[i].isClaimed { missions[i].isClaimed = true }
            }
        }
        authManager.addMoney(amount: totalCoin)
        authManager.addItems(totalItems) { _ in
            self.saveMissions { success in completion(success, totalCoin, totalItems) }
        }
    }

    // MARK: - Refresh

    func refreshAllMissions() {
        guard authManager.currentUserId != nil else { return }
        checkAndResetMissions()
        updateMissionProgressWithValue(type: .level,      currentValue: authManager.level)      { _ in }
        updateMissionProgressWithValue(type: .experience, currentValue: authManager.experience) { _ in }
        authManager.getUserMoney { [weak self] money in
            self?.updateMissionProgressWithValue(type: .money, currentValue: money) { _ in }
        }
        let avatarCount = authManager.avatars.reduce(0) { $0 + $1.count }
        updateMissionProgressWithValue(type: .avatar, currentValue: avatarCount) { _ in }
    }
}

// MARK: - AuthManager Extension

extension AuthManager {
    func recordAnswer(isCorrect: Bool) {
        MissionManager.shared.updateMissionProgress(type: .answer, increment: 1) { _ in }
        if isCorrect {
            MissionManager.shared.updateMissionProgress(type: .correctAnswer, increment: 1) { _ in }
        }
    }

    func recordGachaUsed() {
        MissionManager.shared.updateMissionProgress(type: .gacha, increment: 1) { _ in }
    }

    func recordAvatarObtained() {
        let count = self.avatars.reduce(0) { $0 + $1.count }
        MissionManager.shared.updateMissionProgressWithValue(type: .avatar, currentValue: count) { _ in }
    }

    func recordStoryCompleted() {
        MissionManager.shared.updateMissionProgress(type: .story, increment: 1) { _ in }
    }

    func recordDungeonStep(position: Int) {
        MissionManager.shared.updateMissionProgressWithValue(type: .dungeonStep, currentValue: position) { _ in }
    }
}
