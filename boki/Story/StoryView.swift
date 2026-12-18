//
//  TestView.swift
//  it
//
//  Created by Apple on 2024/11/12.
//

import SwiftUI
import Firebase
import FirebaseAuth
import Combine
import UIKit

struct QuizStoryData: Identifiable {
    let id = UUID()
    let monsterName: String
    let backgroundName: String
}

struct DungeonBattleSnapshot: Codable, Hashable {
    let accuracy: Double
    let maxConsecutive: Int
    let correctCount: Int
    let totalCount: Int
    let didWin: Bool
    let winStreak: Int
    let recordedAt: TimeInterval
}

// PositionViewModel の定義
class PositionViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var userPosition: Int = 1
    @Published var coin: Int = 1
    @Published var monster: Int = 1
    @Published var nextStaminaRecoveryAt = Date().addingTimeInterval(60)
    @Published var stamina: Int = 100
    @Published var monsterName: String = "モンスター1"
    // Freeze the numbers shown when the player accepted the encounter.
    var acceptedMonster: (owner: String?, artwork: String, stats: MonsterLevelStats)?
    @Published var showStaminaAlert: Bool = false
    @Published var showCoinAlert: Bool = false
    @Published var showMonsterAlert: Bool = false
    @Published var isPositionFetched: Bool = false
    @Published var isAdvancing = false
    @Published var progressSaveError: String?
    private var progressSaveAttemptID: UUID?
    static let finalPosition = 150
    @Published var isStoryRankingModal: Bool = false
    @Published var showMonsterQuizList = false {
        didSet { if !showMonsterQuizList { acceptedMonster = nil } }
    }
    @Published var showUserStoryAlert = false
    @Published var showUserStoryQuiz = false
    @Published var selectedUser: User?
    @Published var latestBattleSnapshot: DungeonBattleSnapshot?

    @Published var avatarName: String = ""
    private let authManager = AuthManager.shared
    
    // MARK: - Private Properties
    private var dbRef: DatabaseReference
    private var handle: DatabaseHandle?
    private var cancellables = Set<AnyCancellable>()
    private var staminaRecoveryCancellable: AnyCancellable?
    @Published var storyUsers: [RankedUser] = []
    
    // MARK: - Constants
    struct Constants {
        static let maxStamina: Int = 100
        static let staminaRecoveryInterval: TimeInterval = 60 // 60秒 = 1分
        static let staminaRecoveryAmount: Int = 1
    }
    
    // MARK: - Singleton Instance
    static let shared: PositionViewModel = {
        let instance = PositionViewModel()
        return instance
    }()
    
    // MARK: - Initializer
    private init() {
        self.dbRef = Database.database().reference()
        
        // アバターの監視
        authManager.$avatars
            .receive(on: DispatchQueue.main)
            .sink { [weak self] avatars in
                if let firstUsedAvatar = avatars.first(where: { $0.usedFlag == 1 }) {
                    self?.avatarName = firstUsedAvatar.name
                } else {
                    self?.avatarName = "ネッキー" // デフォルト値
                }
            }
            .store(in: &cancellables)
        
        // 認証されたユーザーの監視
        authManager.$user
            .compactMap { $0?.uid }
            .sink { [weak self] userId in
                guard let self = self else { return }
                self.fetchPosition(for: userId)
                self.fetchUserStamina(for: userId)
                self.fetchAvatars(for: userId)
            }
            .store(in: &cancellables)
        
        // スタミナ回復タイマーの設定
        staminaRecoveryCancellable = Timer.publish(every: Constants.staminaRecoveryInterval, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.recoverStamina()
            }
    }
    
    // MARK: - Deinitializer
    deinit {
        staminaRecoveryCancellable?.cancel()
        // Remove observer when the view model is deallocated
        if let userId = authManager.currentUserId, let handle = handle {
            dbRef.child("storys").child(userId).child("position").removeObserver(withHandle: handle)
        }
    }
    
    // MARK: - Stamina Recovery
    private func recoverStamina() {
        nextStaminaRecoveryAt = Date().addingTimeInterval(60)
        guard !isAdvancing, stamina < Constants.maxStamina else { return }
        stamina = min(stamina + Constants.staminaRecoveryAmount, Constants.maxStamina)
        updateStaminaInFirebase()
    }
    
    // スタミナ回復のためのメソッド
    func recoverStaminaOnAppLaunch(completion: @escaping (Bool) -> Void) {
        stopStaminaRecoveryTimer()
        authManager.fetchLastActiveTimeFromFirebase { [weak self] lastActiveTimestamp in
            guard let self = self else {
                completion(false)
                return
            }

            let currentTime = Date().timeIntervalSince1970

            if let lastActive = lastActiveTimestamp {
                let elapsedTime = currentTime - lastActive
                let minutesPassed = Int(elapsedTime / Constants.staminaRecoveryInterval)

                guard minutesPassed > 0 else {
                    print("スタミナ回復の必要なし。経過時間: \(elapsedTime)秒")
                    completion(true)
                    self.startStaminaRecoveryTimer()
                    return
                }

                let staminaToRecover = minutesPassed * Constants.staminaRecoveryAmount
                let newStamina = min(self.stamina + staminaToRecover, Constants.maxStamina)
                let actualRecovered = newStamina - self.stamina

                if actualRecovered > 0 {
                    DispatchQueue.main.async {
                        self.stamina = newStamina
                        self.updateStaminaInFirebase()
                    }
                    print("\(actualRecovered)スタミナを回復しました。")
                } else {
                    print("スタミナの回復が必要ありません。")
                }
            } else {
                print("lastActiveTimeが存在しないため、スタミナ回復をスキップします。")
            }

            // 最後のアクティブ時刻を現在時刻に更新
            self.authManager.saveLastActiveTimeToFirebase { success in
                completion(success)
                self.startStaminaRecoveryTimer()
            }
        }
    }
    
    func recoverStamina(by amount: Int) {
        guard amount > 0 else { return }
        DispatchQueue.main.async {
            self.stamina = min(self.stamina + amount, Constants.maxStamina)
        }
        updateStaminaInFirebase()
    }
    
    // スタミナを更新するメソッド
    func updateStaminaInFirebase() {
        guard let userId = AuthManager.shared.currentUserId else { return }
        let storyRef = dbRef.child("storys").child(userId)
        let updates = ["stamina": stamina] as [String : Any]
        
        storyRef.updateChildValues(updates) { error, _ in
            if let error = error {
                print("スタミナの更新に失敗しました: \(error.localizedDescription)")
                // 必要に応じてエラーハンドリングを追加
            } else {
                print("スタミナが\(self.stamina)に回復しました")
            }
        }
    }
    
    // MARK: - Firebase Fetch Methods
    
    func fetchUserStamina(for userId: String) {
        let staminaRef = Database.database().reference().child("storys").child(userId).child("stamina")
        
        staminaRef.observeSingleEvent(of: .value) { snapshot in
            if let staminaValue = snapshot.value as? Int {
                DispatchQueue.main.async {
                    self.stamina = staminaValue
                }
            } else {
                // スタミナが存在しない場合は初期値を設定
                self.stamina = 100
                self.saveInitialStamina(for: userId)
            }
        }
    }
    
    private func saveInitialStamina(for userId: String) {
        let staminaRef = dbRef.child("storys").child(userId).child("stamina")
        staminaRef.setValue(self.stamina) { error, _ in
            if let error = error {
                print("初期スタミナの保存に失敗しました: \(error.localizedDescription)")
            } else {
                print("初期スタミナをFirebaseに保存しました: \(self.stamina)")
            }
        }
    }
    
    /// Fetch the position for a specific userId
    func fetchPosition(for userId: String) {
        // Remove existing observer if any
        if let handle = handle {
            dbRef.child("storys").child(userId).child("position").removeObserver(withHandle: handle)
        }
        
        // Observe the position value in Firebase
        handle = dbRef.child("storys").child(userId).child("position").observe(.value) { [weak self] snapshot in
            guard let self = self else { return }
            if let positionValue = snapshot.value as? Int {
                DispatchQueue.main.async {
                    self.userPosition = positionValue
                    self.isPositionFetched = true // フラグを設定
                    print("取得した position: \(positionValue)")
                }
            } else if let positionValue = snapshot.value as? Double {
                // FirebaseからDoubleとして取得される場合もあるため
                DispatchQueue.main.async {
                    self.userPosition = Int(positionValue)
                    self.isPositionFetched = true // フラグを設定
                    print("取得した position (Double): \(positionValue)")
                }
            } else {
                // position が存在しない場合は初期値を設定
                self.userPosition = 1
                self.isPositionFetched = true
                self.saveInitialPosition(for: userId)
                print("position が存在しないため、初期値を設定しました。")
            }
        }
    }

    private func saveInitialPosition(for userId: String) {
        let positionRef = dbRef.child("storys").child(userId).child("position")
        positionRef.setValue(self.userPosition) { error, _ in
            if let error = error {
                print("初期 position の保存に失敗しました: \(error.localizedDescription)")
            } else {
                print("初期 position をFirebaseに保存しました: \(self.userPosition)")
            }
        }
    }
    
    func fetchAvatars(for userId: String) {
        authManager.fetchAvatars() {}
    }
    
    func settleDungeonBattle(id: String, expectedPosition: Int, victory: Bool, isRival: Bool,
                             completion: @escaping (Result<Void, Error>) -> Void) {
        guard !isAdvancing else { completion(.failure(NSError(domain: "DungeonSettlement", code: 6))); return }
        guard let userID = authManager.currentUserId else {
            completion(.failure(NSError(domain: "DungeonSettlement", code: 1))); return
        }
        let reference = dbRef.child("storys").child(userID)
        let cost = victory && isRival ? 0 : 10
        isAdvancing = true
        var finished = false
        var applied = false
        func finish(_ result: Result<[String: Any], Error>) {
            DispatchQueue.main.async {
                guard !finished else { return }
                finished = true
                self.isAdvancing = false
                guard self.authManager.currentUserId == userID else {
                    completion(.failure(NSError(domain: "DungeonSettlement", code: 2))); return
                }
                switch result {
                case .failure(let error): completion(.failure(error))
                case .success(let data):
                    self.userPosition = DungeonSettlementMutation.integer(data["position"], fallback: expectedPosition)
                    self.stamina = DungeonSettlementMutation.integer(data["stamina"], fallback: self.stamina)
                    if victory && applied && expectedPosition < Self.finalPosition {
                        AuthManager.shared.recordDungeonStep(position: self.userPosition)
                    }
                    completion(.success(()))
                }
            }
        }
        reference.observeSingleEvent(of: .value, with: { snapshot in
            guard self.authManager.currentUserId == userID, let fetched = snapshot.value as? [String: Any] else {
                finish(.failure(NSError(domain: "DungeonSettlement", code: 3))); return
            }
            var seeded = false
            reference.runTransactionBlock({ current in
                let value: Any?
                if current.value is [String: Any] { value = current.value }
                else if !seeded { value = fetched; seeded = true }
                else { return .abort() }
                let before = value as? [String: Any]
                applied = victory && expectedPosition < Self.finalPosition
                    && DungeonSettlementMutation.integer(before?["position"], fallback: 1) == expectedPosition
                    && (before?["battleSettlementReceipts"] as? [String: Any])?[id] == nil
                guard let data = DungeonSettlementMutation.apply(id: id, expectedPosition: expectedPosition,
                    victory: victory, staminaCost: cost, finalFloor: Self.finalPosition, to: value) else { return .abort() }
                current.value = data
                return .success(withValue: current)
            }, andCompletionBlock: { error, committed, snapshot in
                if let error { finish(.failure(error)); return }
                guard committed, let data = snapshot?.value as? [String: Any] else {
                    finish(.failure(NSError(domain: "DungeonSettlement", code: 4))); return
                }
                finish(.success(data))
            }, withLocalEvents: false)
        }, withCancel: { error in finish(.failure(error)) })
        DispatchQueue.main.asyncAfter(deadline: .now() + 15) {
            finish(.failure(NSError(domain: "DungeonSettlement", code: 5)))
        }
    }

    func recordBattleSession(accuracy: Double, maxConsecutiveCorrect: Int, correctCount: Int, totalCount: Int, victory: Bool) {
        let newStreak = victory ? (latestBattleSnapshot?.winStreak ?? 0) + 1 : 0
        latestBattleSnapshot = DungeonBattleSnapshot(
            accuracy: accuracy,
            maxConsecutive: maxConsecutiveCorrect,
            correctCount: correctCount,
            totalCount: totalCount,
            didWin: victory,
            winStreak: newStreak,
            recordedAt: Date().timeIntervalSince1970
        )
        if let uid = authManager.currentUserId, let data = try? JSONEncoder().encode(latestBattleSnapshot) {
            UserDefaults.standard.set(data, forKey: "boki.dungeon.summary.\(uid)")
        }
    }

    /// ユーザーのポジションを増加させる
    func incrementPosition(from expectedPosition: Int? = nil, completion: ((Bool) -> Void)? = nil) {
        advancePosition(from: expectedPosition ?? userPosition, staminaCost: 10, completion: completion)
    }
    
    func incrementUserPosition(from expectedPosition: Int? = nil, completion: ((Bool) -> Void)? = nil) {
        advancePosition(from: expectedPosition ?? userPosition, staminaCost: 0, completion: completion)
    }

    private func advancePosition(from expectedPosition: Int, staminaCost: Int, completion: ((Bool) -> Void)?) {
        guard !isAdvancing else { completion?(false); return }
        guard let userID = AuthManager.shared.currentUserId else {
            progressSaveError = "ログイン状態を確認できませんでした。通信状態を確認して、もう一度お試しください。"
            completion?(false)
            return
        }
        guard expectedPosition < Self.finalPosition else {
            completion?(true)
            return
        }
        isAdvancing = true
        progressSaveError = nil
        let attemptID = UUID()
        progressSaveAttemptID = attemptID
        DispatchQueue.main.asyncAfter(deadline: .now() + 15) {
            guard self.progressSaveAttemptID == attemptID else { return }
            self.progressSaveAttemptID = nil
            self.isAdvancing = false
            if AuthManager.shared.currentUserId == userID {
                self.progressSaveError = "保存の応答を確認できませんでした。通信状態を確認して、もう一度お試しください。"
            }
            completion?(false)
        }
        let storyRef = dbRef.child("storys").child(userID)
        storyRef.observeSingleEvent(of: .value, with: { snapshot in
            let fetched = snapshot.value as? [String: Any] ?? [:]
            var usedFetched = false
            var insufficientStamina = false
            storyRef.runTransactionBlock({ currentData in
                var data: [String: Any]
                if let cached = currentData.value as? [String: Any] {
                    data = cached
                } else if !usedFetched {
                    data = fetched
                    usedFetched = true
                } else {
                    return TransactionResult.abort()
                }
                let position = (data["position"] as? NSNumber)?.intValue ?? 1
                let stamina = (data["stamina"] as? NSNumber)?.intValue ?? 100
                insufficientStamina = false
                // A delayed callback or a second device must not charge the same step twice.
                if position > expectedPosition {
                    currentData.value = data
                    return TransactionResult.success(withValue: currentData)
                }
                guard position == expectedPosition else { return TransactionResult.abort() }
                guard stamina >= staminaCost else {
                    insufficientStamina = true
                    return TransactionResult.abort()
                }
                data["position"] = position + 1
                data["stamina"] = stamina - staminaCost
                currentData.value = data
                return TransactionResult.success(withValue: currentData)
            }, andCompletionBlock: { error, committed, snapshot in
                DispatchQueue.main.async {
                    guard self.progressSaveAttemptID == attemptID else { return }
                    self.progressSaveAttemptID = nil
                    self.isAdvancing = false
                    guard AuthManager.shared.currentUserId == userID else {
                        completion?(false)
                        return
                    }
                    guard error == nil, committed, let data = snapshot?.value as? [String: Any] else {
                        if insufficientStamina {
                            self.showStaminaAlert = true
                        }
                        self.progressSaveError = insufficientStamina
                            ? "スタミナが足りません。回復後にもう一度お試しください。"
                            : "進行状況を保存できませんでした。通信状態を確認して、もう一度お試しください。"
                        completion?(false)
                        return
                    }
                    withAnimation(.easeInOut(duration: 0.5)) {
                        self.userPosition = (data["position"] as? NSNumber)?.intValue ?? expectedPosition + 1
                        self.stamina = (data["stamina"] as? NSNumber)?.intValue ?? self.stamina
                    }
                    completion?(true)
                }
            }, withLocalEvents: false)
        }, withCancel: { _ in
            DispatchQueue.main.async {
                guard self.progressSaveAttemptID == attemptID else { return }
                self.progressSaveAttemptID = nil
                self.isAdvancing = false
                self.progressSaveError = "進行状況を取得できませんでした。通信状態を確認して、もう一度お試しください。"
                completion?(false)
            }
        })
    }

    /// スタミナを減少させる関数
    func decreaseStamina(by amount: Int = 10) {
        guard let userId = authManager.currentUserId else {
            print("ユーザーがログインしていません。")
            return
        }
        
        // スタミナが十分か確認
        guard self.stamina >= amount else {
            DispatchQueue.main.async {
                self.showStaminaAlert = true
            }
            return
        }
        
        let newStamina = self.stamina - amount
        
        // ローカルの状態を即時に更新し、アニメーションをトリガー
        DispatchQueue.main.async {
            withAnimation(.easeInOut(duration: 0.5)) { // アニメーションの調整
                self.stamina = newStamina
            }
        }
        
        let storyRef = dbRef.child("storys").child(userId)
        
        // スタミナのみを更新するためのデータ構造
        let updates = [
            "stamina": newStamina
        ] as [String : Any]
        
        // Firebase にスタミナを更新
        storyRef.updateChildValues(updates) { error, _ in
            if let error = error {
                print("スタミナの更新に失敗しました: \(error.localizedDescription)")
                // 必要に応じてローカルの状態を元に戻す処理を追加
                DispatchQueue.main.async {
                    withAnimation {
                        self.stamina = newStamina + amount
                    }
                }
            } else {
                print("スタミナが更新されました: stamina=\(newStamina)")
            }
        }
    }
    
    func saveLastActiveTimeToFirebase() {
        guard let userId = authManager.currentUserId else { return }
        let lastActiveRef = dbRef.child("storys").child(userId).child("lastActiveTime")
        let currentTime = Date().timeIntervalSince1970 // Unixタイムスタンプとして保存
        
        lastActiveRef.setValue(currentTime) { error, _ in
            if let error = error {
                print("FirebaseへのlastActiveTimeの保存に失敗しました: \(error.localizedDescription)")
            } else {
                print("FirebaseにlastActiveTimeを保存しました")
            }
        }
    }

    // saveLastActiveTime 関数を拡張してFirebaseにも保存
    func saveLastActiveTime(completion: @escaping (Bool) -> Void) {
        authManager.saveLastActiveTimeToFirebase { success in
            if success {
                print("最後のアクティブ時刻を保存しました。")
            } else {
                print("最後のアクティブ時刻の保存に失敗しました。")
            }
            completion(success)
        }
    }
    
    func startStaminaRecoveryTimer() {
        guard staminaRecoveryCancellable == nil else { return }
        nextStaminaRecoveryAt = Date().addingTimeInterval(60) // 既にタイマーが動作中の場合は無視
        
        staminaRecoveryCancellable = Timer.publish(every: Constants.staminaRecoveryInterval, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.recoverStamina()
            }
    }
    
    /// スタミナ回復タイマーを停止する
    func stopStaminaRecoveryTimer() {
        staminaRecoveryCancellable?.cancel()
        staminaRecoveryCancellable = nil
    }

    private var storys: [String: Story] = [:]
    private var users: [User] = []

    struct Story: Codable {
        let lastActiveTime: Double?
        let position: Int
        let stamina: Int
    }

    func fetchUsers(completion: @escaping (Bool) -> Void) {
        let usersRef = Database.database().reference().child("users")
        usersRef.observeSingleEvent(of: .value, with: { (snapshot) in
            var users: [User] = []

            guard let usersData = snapshot.value as? [String: [String: Any]] else {
                print("Error: Could not parse users data")
                return
            }

            for (userId, data) in usersData {
                if let userName = data["userName"] as? String,
                   let userMoney = data["userMoney"] as? Int,
                   let userHp = data["userHp"] as? Int,
                   let userAttack = data["userAttack"] as? Int,
                   let level = data["level"] as? Int,
                   let experience = data["experience"] as? Int {

                    let rankMatchPoint = data["rankMatchPoint"] as? Int ?? 100
                    let rank = data["rank"] as? Int ?? 1

                    var filteredAvatars: [[String: Any]] = []
                    if let avatarsData = data["avatars"] as? [String: [String: Any]] {
                        for (_, avatarData) in avatarsData {
                            if avatarData["usedFlag"] as? Int == 1 {
                                filteredAvatars.append(avatarData)
                            }
                        }
                    }

                    let user = User(id: userId,
                                    userName: userName,
                                    level: level,
                                    experience: experience,
                                    avatars: filteredAvatars,
                                    userMoney: userMoney,
                                    userHp: userHp,
                                    userAttack: userAttack,
                                    userFlag: 1,
                                    adminFlag: 0,
                                    rankMatchPoint: rankMatchPoint,
                                    rank: rank)
                    users.append(user)
                    
                }
            }

            self.users = users.sorted { $0.level > $1.level }
            completion(true)
//            self.rankedUsers = users.sorted { $0.rankMatchPoint > $1.rankMatchPoint }

            DispatchQueue.main.async {
//                self.calculateLevelRankings()
//                self.calculateRankRankings()
            }
//            self.fetchMonthlyAnswers()
        }) { (error) in
            print("Error getting users: \(error.localizedDescription)")
        }
    }

    func fetchStorys() {
        Database.database().reference().child("storys").observeSingleEvent(of: .value) { [weak self] snapshot in
            var tempStorys: [String: Story] = [:]
            for child in snapshot.children {
                if let childSnapshot = child as? DataSnapshot,
                   let value = childSnapshot.value as? [String: Any],
                   let position = value["position"] as? Int,
                   let stamina = value["stamina"] as? Int {
                    let lastActiveTime = value["lastActiveTime"] as? Double

                    let story = Story(lastActiveTime: lastActiveTime, position: position, stamina: stamina)
                    tempStorys[childSnapshot.key] = story
                }
            }
            DispatchQueue.main.async {
                self?.storys = tempStorys
                self?.updateRankedUsers() { success in
                    if success {
                        self!.storyUsers = self!.storyUsers.sorted { $0.position > $1.position }
                        self!.assignRanks()
                    }
                }
            }
        }
    }

    private func assignRanks() {
        var currentRank = 1
        var previousPosition: Int? = nil
        var sameRankCount = 0
        for (index, user) in storyUsers.enumerated() {
            if let prevPos = previousPosition {
                if user.position == prevPos {
                    storyUsers[index].rank = currentRank
                    sameRankCount += 1
                } else {
                    currentRank += sameRankCount + 1
                    storyUsers[index].rank = currentRank
                    sameRankCount = 0
                }
            } else {
                storyUsers[index].rank = currentRank
            }
            previousPosition = user.position
        }
    }

    func updateRankedUsers(completion: @escaping (Bool) -> Void) {
        let ranked = users.compactMap { user -> RankedUser? in
            guard let story = storys[user.id] else { return nil }
            return RankedUser(user: user, position: story.position)
        }
        .sorted { $1.position < $0.position } // positionが小さいほど上位

        DispatchQueue.main.async {
            self.storyUsers = ranked
            self.updateCurrentUserRank()
            completion(true)
        }
    }

    func updateCurrentUserRank() {
        // ここで現在のユーザーIDを取得します。例えば、Firebase Authenticationを使用している場合：
        guard let currentUserID = Auth.auth().currentUser?.uid else { return }
        if let index = storyUsers.firstIndex(where: { $0.user.id == currentUserID }) {
//            currentUserLevelRank = index + 1
        }
    }

    // MARK: - App lifecycle shims (called from TopView)
    func handleAppWentToBackground() {
        stopStaminaRecoveryTimer()
        saveLastActiveTimeToFirebase()
    }

    func handleAppBecameActive() {
        recoverStaminaOnAppLaunch { _ in }
    }
}

// Viewの中心に近いPlatformViewを特定するためのPreferenceKey
struct ViewOffsetKey: PreferenceKey {
    typealias Value = [Int: CGFloat]
    
    static var defaultValue: [Int: CGFloat] = [:]
    
    static func reduce(value: inout [Int: CGFloat], nextValue: () -> [Int: CGFloat]) {
        value.merge(nextValue(), uniquingKeysWith: { $1 })
    }
}

struct DownArrowPositionKey: PreferenceKey {
    typealias Value = CGPoint?
    static var defaultValue: CGPoint? = nil

    static func reduce(value: inout CGPoint?, nextValue: () -> CGPoint?) {
        if let next = nextValue() {
            value = next
        }
    }
}

struct ScrollOffsetKey: PreferenceKey {
    typealias Value = CGFloat

    static var defaultValue: CGFloat = 0

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

// TestView の定義
struct StoryView: View {
    @StateObject var viewModel = PositionViewModel.shared
    @ObservedObject var authManager = AuthManager.shared
    @ObservedObject var audioManager = AudioManager.shared
    @EnvironmentObject private var appState: AppState
    @EnvironmentObject private var connectivity: ConnectivityMonitor
    @Environment(\.scenePhase) private var scenePhase
    @Namespace private var animationNamespace
    @Binding var isReturnActive: Bool
    @Binding var isPresented: Bool
    @State private var hasAppeared = false
    @State private var isVisible = false
    @State private var mapZoom: CGFloat = 1
    @GestureState private var pinchMagnification: CGFloat = 1
    @State private var mapContentHeight: CGFloat = 0
    @State private var currentVisiblePosition = 1
    @State private var isStoryFlag = false
    @State private var isTutorialStart = false
    @State private var csFlag = false

    private var isLocalPreview: Bool {
#if DEBUG
        ProcessInfo.processInfo.arguments.contains("-BokiParityPreview")
#else
        false
#endif
    }
    private var displayedMapZoom: CGFloat { min(2, max(0.4, mapZoom * pinchMagnification)) }
    private var canPresentEncounter: Bool { !viewModel.showMonsterQuizList && !viewModel.showUserStoryQuiz }

    var body: some View {
        NavigationStack {
            ScrollViewReader { proxy in
                ZStack {
                    Image(backgroundImageName(for: currentVisiblePosition))
                        .resizable().ignoresSafeArea()
                    VStack(spacing: 0) {
                        if appState.shouldShowAds && connectivity.isConnected { BannerStortyView() }
                        adventureHUD.padding(.horizontal, 18).padding(.vertical, 8)
                        GeometryReader { mapGeometry in
                            ScrollView {
                                PlatformsContainer(viewModel: viewModel, namespace: animationNamespace)
                                    .padding(.top, 120).padding(.bottom, 60)
                                    .background(GeometryReader { geometry in
                                        Color.clear.preference(key: DungeonMapHeightKey.self, value: geometry.size.height)
                                    })
                                    .scaleEffect(displayedMapZoom, anchor: .top)
                                    .frame(height: mapContentHeight > 0 ? mapContentHeight * displayedMapZoom : nil, alignment: .top)
                            }
                            .simultaneousGesture(mapZoomGesture)
                            .accessibilityLabel("ダンジョンマップ")
                            .accessibilityValue("拡大率 \(Int(displayedMapZoom * 100))パーセント")
                            .accessibilityHint("2本の指で拡大・縮小できます")
                            .onPreferenceChange(DungeonMapHeightKey.self) { mapContentHeight = $0 }
                            .onPreferenceChange(ViewOffsetKey.self) { offsets in
                                let viewportMidY = mapGeometry.frame(in: .global).midY
                                if let closest = offsets.min(by: { abs($0.value - viewportMidY) < abs($1.value - viewportMidY) }) {
                                    currentVisiblePosition = closest.key
                                }
                            }
                        }
                    }
                    if viewModel.showStaminaAlert { StorySutaminaModalView(isPresented: $viewModel.showStaminaAlert) }
                    if viewModel.showCoinAlert { StoryCoinModalView(coin: viewModel.coin, isPresented: $viewModel.showCoinAlert) }
                    if viewModel.showMonsterAlert {
                        StoryMonsterModalView(monster: $viewModel.monster, isPresented: $viewModel.showMonsterAlert,
                            showQuizList: $viewModel.showMonsterQuizList, audioManager: audioManager, viewModel: viewModel)
                    }
                    if viewModel.showUserStoryAlert, let user = viewModel.selectedUser {
                        StoryUserModalView(viewModel: viewModel, isPresented: $viewModel.showUserStoryAlert,
                            showQuizList: $viewModel.showUserStoryQuiz, audioManager: audioManager, user: user)
                    }
                    if isStoryFlag { TutorialStoryModalView(isPresented: $isStoryFlag, isTutorialStart: $isTutorialStart) }
                    if isTutorialStart {
                        VStack(spacing: 16) {
                            Image("電太くん")
                                .resizable().scaledToFit()
                                .frame(width: 84, height: 84)
                                .accessibilityHidden(true)
                            Text("次のマスの下矢印をタップして進みます").font(.headline)
                            Text("モンスターや宝箱を確認しながら、150階を目指しましょう。")
                            Button("はじめる") { isTutorialStart = false }
                                .buttonStyle(.borderedProminent)
                        }
                        .padding(24).background(.regularMaterial, in: RoundedRectangle(cornerRadius: 24)).padding(24)
                    }
                    if csFlag { HelpStoryModalView(audioManager: audioManager, isPresented: $csFlag) }
                }
                .onAppear {
                    isVisible = true
                    if !isLocalPreview { authManager.startDungeonBattlePlayerPreload() }
                    if !hasAppeared && !isLocalPreview {
                        hasAppeared = true
                        isStoryFlag = !UserDefaults.standard.bool(forKey: "hasLaunchedStoryOnappear")
                        UserDefaults.standard.set(true, forKey: "hasLaunchedStoryOnappear")
                        authManager.fetchUserStoryCsFlag()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            guard isVisible, canPresentEncounter, authManager.userStoryCsFlag == 0 else { return }
                            executeProcessEveryfifTimes()
                        }
                        viewModel.fetchUsers { success in if success { viewModel.fetchStorys() } }
                        if let uid = authManager.currentUserId { viewModel.fetchUserStamina(for: uid) }
                    }
                    scrollToCurrent(proxy)
                }
                .onChange(of: viewModel.isPositionFetched) { if $0 { scrollToCurrent(proxy) } }
                .onChange(of: viewModel.userPosition) { _ in scrollToCurrent(proxy) }
                .onChange(of: canPresentEncounter) { ready in
                    if ready { if !isLocalPreview { authManager.startDungeonBattlePlayerPreload() }; scrollToCurrent(proxy) }
                }
            }
        }
        .interactiveSwipeBackEnabled(isReturnActive && canPresentEncounter && !viewModel.isAdvancing, onBack: { isPresented = false })
        .fullScreenCover(isPresented: $viewModel.showMonsterQuizList) { monsterQuestions }
        .fullScreenCover(isPresented: $viewModel.showUserStoryQuiz) {
            if let user = viewModel.selectedUser {
                BookkeepingDungeonBattleEntry(viewModel: viewModel, isPresenting: $viewModel.showUserStoryQuiz, rival: user)
            }
        }
        .alert("進行状況を保存できません", isPresented: Binding(
            get: { viewModel.progressSaveError != nil && canPresentEncounter },
            set: { if !$0 { viewModel.progressSaveError = nil } }
        )) { Button("OK", role: .cancel) { viewModel.progressSaveError = nil } }
        message: { Text(viewModel.progressSaveError ?? "") }
        .onDisappear {
            isVisible = false
            if canPresentEncounter { authManager.stopDungeonBattlePlayerPreload() }
        }
        .onChange(of: isPresented) { if !$0 { authManager.stopDungeonBattlePlayerPreload() } }
        .onChange(of: authManager.user?.uid) { _ in
            viewModel.selectedUser = nil
            if isVisible { if !isLocalPreview { authManager.startDungeonBattlePlayerPreload() } }
        }
        .onChange(of: scenePhase) { phase in
            if phase == .active && (isVisible || !canPresentEncounter) { if !isLocalPreview { authManager.startDungeonBattlePlayerPreload() } }
            else { authManager.stopDungeonBattlePlayerPreload() }
        }
    }

    func executeProcessEveryfifTimes() {
        // UserDefaultsからカウンターを取得
        let count = UserDefaults.standard.integer(forKey: "launchStoryCSCount") + 1
        
        // カウンターを更新
        UserDefaults.standard.set(count, forKey: "launchStoryCSCount")
        
        // 3回に1回の割合で処理を実行
        if count % 10 == 0 {
            csFlag = true
        }
    }

    private var adventureHUD: some View {
        HStack(spacing: 12) {
            if isReturnActive {
                Button { generateHapticFeedback(); isPresented = false; audioManager.playCancelSound() } label: {
                    Label("戻る", systemImage: "chevron.left").font(.subheadline.bold())
                        .padding(12).background(.black.opacity(0.28), in: Capsule())
                }.buttonStyle(.plain)
            }
            Spacer(minLength: 0)
            StoryInlineStatusChip(iconName: "bolt.fill", title: "スタミナ",
                value: "\(viewModel.stamina)/100", colors: [Color(hex: "f7971e"), Color(hex: "ffd200")],
                progress: Double(viewModel.stamina) / 100)
        }.foregroundStyle(.white)
    }

    private var mapZoomGesture: some Gesture {
        MagnificationGesture(minimumScaleDelta: 0.01)
            .updating($pinchMagnification) { value, state, _ in state = value }
            .onEnded { mapZoom = min(2, max(0.4, mapZoom * $0)) }
    }

    private func scrollToCurrent(_ proxy: ScrollViewProxy) {
        DispatchQueue.main.async {
            guard isVisible else { return }
            // Keep the entire boss and its large platform visible before entering battle.
            let nextPosition = viewModel.userPosition + 1
            let targetPosition = [52, 101, 150].contains(nextPosition) ? nextPosition : viewModel.userPosition
            proxy.scrollTo("dungeon.floor.\(targetPosition)", anchor: .center)
        }
    }

    @ViewBuilder private var monsterQuestions: some View {
        BookkeepingDungeonBattleEntry(viewModel: viewModel, isPresenting: $viewModel.showMonsterQuizList,
                                      monsterName: viewModel.monsterName)
    }

    func backgroundImageName(for position: Int) -> String {
        BookkeepingDungeonArtwork.mapBackground(at: position)
    }
}

private struct DungeonMapHeightKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = nextValue() }
}



struct PlatformData: Identifiable {
    var id: Int { position }
    let imageName: String
    let position: Int
    let padding: EdgeInsets?
    let padding1: EdgeInsets?
    let paddingMonster: EdgeInsets?
    let paddingTreasure: EdgeInsets?
    let boss: Int?
    let treasure: Int?
    let monster: Int?
    
    init(
        imageName: String,
        position: Int,
        padding: EdgeInsets? = nil,
        padding1: EdgeInsets? = nil,
        paddingMonster: EdgeInsets? = nil,
        paddingTreasure: EdgeInsets? = nil,
        boss: Int = 0,
        treasure: Int = 0,
        monster: Int = 0
    ) {
        self.imageName = imageName
        self.position = position
        self.padding = padding
        self.padding1 = padding1
        self.paddingMonster = paddingMonster
        self.paddingTreasure = paddingTreasure
        self.boss = boss
        self.treasure = treasure
        self.monster = monster
    }
}

// PlatformsContainer の定義
struct PlatformsContainer: View {
    let platformImageName: String
    @ObservedObject var viewModel: PositionViewModel
    let namespace: Namespace.ID
    let platformDatas: [[PlatformData]]
    
    // カスタムイニシャライザ
    init(viewModel: PositionViewModel, namespace: Namespace.ID) {
        self.viewModel = viewModel
        self.namespace = namespace
        self.platformImageName = "足場1"
        self.platformDatas = [
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 150,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    boss: 35
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 147,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 148,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 149,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 146,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingTreasure: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    treasure: 30
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 145,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 144,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 141,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 142,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 143,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 49
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 140,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 48
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 139,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 138,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 25
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 135,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 136,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 137,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 47
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 134,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 46
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 133,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 132,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 129,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    treasure: 24
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 130,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 131,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 45
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 128,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 44
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 127,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 126,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 43
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 123,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 124,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 23
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 125,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 122,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -150, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 121,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 120,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 41
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 117,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 40
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 118,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 119,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 116,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 115,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 22
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 114,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 111,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 30, trailing: 0),
                    monster: 39
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 112,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 113,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 150, trailing: 0),
                    monster: 38
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 110,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 109,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 37
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 108,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 21
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 105,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 30, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 106,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 107,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 150, trailing: 0),
                    monster: 36
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position:104,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 103,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 20
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 102,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 101,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    boss: 16
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 98,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 99,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 100,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 97,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingTreasure: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    treasure: 19
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 96,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 95,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 92,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 93,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 94,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 34
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 91,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 33
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 90,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 89,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 18
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 86,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 87,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 88,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 30
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 85,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 31
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 84,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 83,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 80,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    treasure: 17
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 81,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 82,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 29
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 79,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 25
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 78,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 77,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 24
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 74,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 75,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 16
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 76,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 73,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -150, leading: 0, bottom: 0, trailing: 0),
                    monster: 26
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 72,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 71,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    monster: 23
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 68,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    monster: 22
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 69,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 70,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 67,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 66,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 15
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 65,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 62,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 30, trailing: 0),
                    monster: 20
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 63,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 64,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 150, trailing: 0),
                    monster: 21
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position:61,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 60,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    monster: 19
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 59,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 14
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 56,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 30, trailing: 0),
                    monster: 17
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 57,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 58,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 150, trailing: 0),
                    monster: 18
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position:55,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 54,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 13
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 53,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 52,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    boss: 15
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 49,
                    padding: EdgeInsets(top: 0, leading: 30, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 60, bottom: 0, trailing: 0),
                    treasure: 12
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 50,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 51,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 30),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 30)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 48,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 14
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 47,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 46,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 13
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 43,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 44,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    treasure: 11
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 45,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 42,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 12
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 41,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 40,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 10
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 37,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    treasure: 9
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 38,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingMonster: EdgeInsets(top: -90, leading: 0, bottom: 0, trailing: 0),
                    monster: 11
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 39,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 36,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 35,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingMonster: EdgeInsets(top: -90, leading: 0, bottom: 0, trailing: 0),
                    monster: 10
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 34,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 8
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 31,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    monster: 9
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 32,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 33,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 30,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 29,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingTreasure: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    treasure: 7
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 28,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 25,
                    padding: EdgeInsets(top: 0, leading: 60, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 60, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 26,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 30, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 27,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 60),
                    padding1: EdgeInsets(top: 0, leading: -50, bottom: 120, trailing: 0)
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 24,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 7
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 23,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 22,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    treasure: 5
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 19,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    treasure: 4
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 20,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    paddingMonster: EdgeInsets(top: -90, leading: 0, bottom: 0, trailing: 0),
                    monster: 6
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 21,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0)
                )
            ],
            [

                PlatformData(
                    imageName: self.platformImageName,
                    position: 18,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 5
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 17,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 16,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 13,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    treasure: 3
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 14,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 15,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: 0, leading: 0, bottom: 180, trailing: 0),
                    monster: 8
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 12,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingMonster: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    monster: 4
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 11,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 10,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: nil,
                    paddingMonster: EdgeInsets(top: -30, leading: 0, bottom: 0, trailing: 0),
                    monster: 3
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 7,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: -30, leading: 0, bottom: 0, trailing: 0),
                    monster: 1
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 8,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 9,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 120, trailing: 0),
                    paddingTreasure: EdgeInsets(top: -120, leading: 0, bottom: 0, trailing: 0),
                    treasure: 2
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 6,
                    padding: EdgeInsets(top: -30, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 90, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 5,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: 0, leading: 0, bottom: 60, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 4,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: -30, trailing: 0),
                    padding1: nil,
                    paddingTreasure: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    treasure: 1
                )
            ],
            [
                PlatformData(
                    imageName: self.platformImageName,
                    position: 1,
                    padding: EdgeInsets(top: 30, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: -30, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 2,
                    padding: EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: -40, leading: 0, bottom: 0, trailing: 0)
                ),
                PlatformData(
                    imageName: self.platformImageName,
                    position: 3,
                    padding: EdgeInsets(top: -30, leading: 0, bottom: 0, trailing: 0),
                    padding1: EdgeInsets(top: -60, leading: 0, bottom: 0, trailing: 0),
                    paddingMonster: EdgeInsets(top: -110, leading: 0, bottom: 0, trailing: 0),
                    monster: 2
                )
            ],
        ]
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 0){
                // 外側のForEachをインデックスで回す
                ForEach(platformDatas.indices, id: \.self) { index in
                    let platformSet = platformDatas[index]
                    HStack(spacing: 30) {
                        // 内側のForEachはPlatformDataがIdentifiableなのでid不要
                        ForEach(platformSet) { platformData in
                            ZStack{
                                PlatformView(
                                    imageName: platformData.imageName,
                                    position: platformData.position,
                                    padding: platformData.padding ?? EdgeInsets(),
                                    userPosition: viewModel.userPosition,
                                    onArrowTap: (platformData.position == viewModel.userPosition + 1) ? { viewModel.incrementPosition() } : nil,
                                    namespace: namespace,
                                    treasure: platformData.treasure ?? 0,
                                    monster: platformData.monster ?? 0,
                                    boss: platformData.boss ?? 0,
                                    viewModel: viewModel
                                )
                                .id("dungeon.floor.\(platformData.position)")
                            }
                        }
                    }
                }
            }
        }
    }
}

// PlatformView の定義
struct PlatformView: View {
//    let imageName: String
    let position: Int
    let padding: EdgeInsets
    let userPosition: Int
    let onArrowTap: (() -> Void)?
    let treasure: Int?
    let monster: Int?
    let boss: Int?
    let namespace: Namespace.ID
    @State private var isMovingUp = false
    @State private var isPulsing = false
    @State private var avatarName: String = ""
    @State private var showStaminaAlert: Bool = false
    @State private var isPresentingQuizStory = false
    @ObservedObject var viewModel: PositionViewModel
    @State private var monsterName: String = ""
    @State private var quizStoryData: QuizStoryData? = nil
    @State private var coin: Int = 1
    private var otherUser: RankedUser? {
        viewModel.storyUsers.first { $0.position == position && $0.user.id != AuthManager.shared.currentUserId && position != 2 }
    }
    private var canFightRival: Bool { (treasure ?? 0) == 0 && (monster ?? 0) == 0 && (boss ?? 0) == 0 }
    private var platformArtworkWidth: CGFloat { [52, 101, 150].contains(position) ? 400 : 80 }
    private var tileOpacity: Double {
        switch abs(position - userPosition) { case 0...1: return 1; case 2...5: return 0.88; case 6...10: return 0.66; default: return 0.42 }
    }

    private var audioManager = AudioManager.shared
    var imageName: String {
        BookkeepingDungeonArtwork.platform(at: position)
    }
    
    var backgroundName: String {
        BookkeepingDungeonArtwork.battleBackground(at: position)
    }

    
    init(imageName: String, position: Int, padding: EdgeInsets = EdgeInsets(), userPosition: Int, onArrowTap: (() -> Void)? = nil, namespace: Namespace.ID, treasure: Int? = 0, monster: Int? = 0, boss: Int? = 0, viewModel: PositionViewModel) {
//        self.imageName = imageName
        self.position = position
        self.padding = padding
        self.userPosition = userPosition
        self.onArrowTap = onArrowTap
        self.namespace = namespace
        self.treasure = treasure
        self.monster = monster
        self.boss = boss
        self.viewModel = viewModel
    }
    
    var body: some View {
        // Only the platform determines the tile's layout size. Every occupant shares
        // its coordinate space, so encounters cannot move the platform or adjacent rows.
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: platformArtworkWidth)
            .overlay {
                ZStack {
                    if position == userPosition {
                        groundedArtwork(viewModel.avatarName)
                    }

                    if canFightRival, let rival = otherUser, position > userPosition {
                        Button { startRival(rival.user) } label: {
                            groundedArtwork(rival.user.avatars.first?["name"] as? String ?? "defaultIcon", userName: rival.user.userName)
                        }
                        .buttonStyle(.plain)
                        .disabled(position != userPosition + 1 || viewModel.isAdvancing)
                        .accessibilityLabel("\(rival.user.userName)と対戦")
                    }

                    if let treasure, treasure != 0 && userPosition < position {
                        groundedArtwork("宝箱\(treasure)")
                            .onTapGesture { handleTreasureTap(treasure: treasure) }
                    }

                    if let monster, monster != 0 && userPosition < position {
                        groundedArtwork("モンスター\(monster)")
                            .onTapGesture { handleMonsterTap(monster: monster) }
                    }

                    if let boss, boss != 0 && userPosition < position {
                        groundedArtwork("ボス\(boss)", width: boss == 16 ? 200 : 250, shadowRadius: 10)
                            .onTapGesture { handleBossTap(boss: boss) }
                    }

                    if position == userPosition + 1 {
                        DownArrowView(isPulsing: $isPulsing, surfaceY: platformSurfaceY) {
                            handleDownArrowTap()
                        }
                    }
                }
            }
            .padding(padding)
            .background {
                GeometryReader { geometry in
                    Color.clear
                        .preference(key: ViewOffsetKey.self, value: [position: geometry.frame(in: .global).midY])
                }
            }
            .opacity(tileOpacity)
    }

    private var platformSurfaceY: CGFloat {
        let height = DungeonCharacterFootprint.height(of: imageName, width: platformArtworkWidth)
        return height * (BookkeepingDungeonArtwork.surfaceDepth(at: position) - 0.5)
    }

    private func groundedArtwork(_ name: String, userName: String? = nil, width: CGFloat = 80, shadowRadius: CGFloat = 0) -> some View {
        Image(otomo: name)
            .resizable()
            .scaledToFit()
            .frame(width: width, height: DungeonCharacterFootprint.height(of: name, width: width))
            .shadow(radius: shadowRadius)
            .overlay(alignment: .top) {
                if let userName {
                    Text(userName)
                        .font(.system(size: fontSize(for: userName, isIPad: true), weight: .bold))
                        .padding(5)
                        .foregroundColor(.white)
                        .background(Color.black.opacity(position == userPosition + 1 ? 0.72 : 0.45))
                        .cornerRadius(10)
                        .fixedSize()
                        .offset(y: -12)
                }
            }
            .offset(y: platformSurfaceY - DungeonCharacterFootprint.bottom(of: name, width: width))
    }

    private func startRival(_ user: User) {
        guard position == userPosition + 1, !viewModel.isAdvancing else { return }
        guard viewModel.stamina >= 10 else { viewModel.showStaminaAlert = true; return }
        viewModel.selectedUser = user
        viewModel.showUserStoryAlert = true
        audioManager.playSound()
    }

    func fontSize(for text: String, isIPad: Bool) -> CGFloat {
        let baseFontSize: CGFloat = isIPad ? 16 : 16 // iPad用のベースフォントサイズを大きくする

        let englishAlphabet = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
        let textCharacterSet = CharacterSet(charactersIn: text)
//print(text)
//        print(baseFontSize)
        if englishAlphabet.isSuperset(of: textCharacterSet) {
            return baseFontSize
        } else {
            if text.count >= 8 {
                return baseFontSize - 8
            }  else if text.count >= 6 {
                return baseFontSize - 4
            } else if text.count >= 4 {
                return baseFontSize - 2
            } else {
                return baseFontSize
            }
        }
    }
    
    // モンスタータップ時の処理
    func handleMonsterTap(monster: Int) {
        if viewModel.stamina >= 10 {
            if position == userPosition + 1 {
                let data = QuizStoryData(monsterName: "モンスター\(monster)", backgroundName: backgroundName)
                viewModel.monsterName = "モンスター\(monster)"
                viewModel.monster = monster
                viewModel.showMonsterAlert = true
            }
        } else {
            viewModel.showStaminaAlert = true
        }
    }
    
    // ボスタップ時の処理
    func handleBossTap(boss: Int) {
        if viewModel.stamina >= 10 {
            if position == userPosition + 1 {
                let data = QuizStoryData(monsterName: "ボス\(boss)", backgroundName: backgroundName)
                viewModel.monsterName = "ボス\(boss)"
                viewModel.monster = boss
                viewModel.showMonsterAlert = true
            }
        } else {
            viewModel.showStaminaAlert = true
        }
    }
    
    // 下矢印タップ時の処理
    func handleDownArrowTap() {
        guard !viewModel.isAdvancing else { return }
        if viewModel.stamina >= 10 {
            if canFightRival, let rival = otherUser { startRival(rival.user); return }
            if let treasure = treasure, treasure != 0 {
                handleTreasureTap(treasure: treasure)
                return
            }
            if let boss = boss, boss != 0 {
                audioManager.playSound()
                let data = QuizStoryData(monsterName: "ボス\(boss)", backgroundName: backgroundName)
                viewModel.monsterName = "ボス\(boss)"
                viewModel.monster = boss
                viewModel.showMonsterAlert = true
            }
            if let monster = monster, monster != 0 {
                audioManager.playSound()
                let data = QuizStoryData(monsterName: "モンスター\(monster)", backgroundName: backgroundName)
                viewModel.monsterName = "モンスター\(monster)"
                viewModel.monster = monster
                viewModel.showMonsterAlert = true
            }
            print("monster      :\(monster)")
            print("handleDownArrowTap()")
            if let monster = monster, monster == 0, let boss = boss, boss == 0 {
                audioManager.playSound()
                triggerHaptic()
                onArrowTap?()
            }
        } else {
            viewModel.showStaminaAlert = true
        }
    }
    
    func handleTreasureTap(treasure: Int) {
        guard !viewModel.isAdvancing, position == userPosition + 1 else { return }
        guard viewModel.stamina >= 10 else {
            viewModel.showStaminaAlert = true
            return
        }
        guard StoryCoinModalView.prepareTreasure(coin: treasure, position: position) else { return }
        audioManager.playTittleSound()
        viewModel.coin = treasure
        viewModel.showCoinAlert = true
    }
    
    func triggerHaptic() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()
    }
}

struct DownArrowView: View {
    @Binding var isPulsing: Bool
    let surfaceY: CGFloat
    let onTap: () -> Void
    
    var body: some View {
        Image("下矢印")
            .resizable()
            .frame(width: 50, height: 50)
            .scaleEffect(isPulsing ? 1.4 : 1.0)
            .background(
                GeometryReader { geometry in
                    Color.clear
                        .preference(key: DownArrowPositionKey.self, value: CGPoint(
                            x: geometry.frame(in: .named("StoryViewCoordinateSpace")).midX,
                            y: geometry.frame(in: .named("StoryViewCoordinateSpace")).midY
                        ))
                }
            )
            .onAppear {
                withAnimation(Animation.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                    isPulsing.toggle()
                }
            }
            .onTapGesture {
                onTap()
            }
            .offset(y: surfaceY - 45)
    }
}


struct AvatarView: View {
    let avatarName: String
    let padding1: EdgeInsets?
    
    @State private var isMovingUp = false
    
    var body: some View {
        Image("\(avatarName)")
            .resizable()
            .scaledToFit()
            .frame(width: 80)
            .padding(.top, -45)
            .padding(padding1 ?? EdgeInsets())
            .offset(y: isMovingUp ? -3 : 3)
            .onAppear {
                withAnimation(Animation.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                    isMovingUp.toggle()
                }
            }
    }
}


// EdgeInsets の拡張
extension EdgeInsets {
    static func leading(_ value: CGFloat) -> EdgeInsets {
        return EdgeInsets(top: 0, leading: value, bottom: 0, trailing: 0)
    }
    
    static func bottom(_ value: CGFloat) -> EdgeInsets {
        return EdgeInsets(top: 0, leading: 0, bottom: value, trailing: 0)
    }
    
    static func trailing(_ value: CGFloat) -> EdgeInsets {
        return EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: value)
    }
    
    static func bottom(_ value: CGFloat, trailing: CGFloat) -> EdgeInsets {
        return EdgeInsets(top: 0, leading: 0, bottom: value, trailing: trailing)
    }
}

// プレビューの定義
struct StoryViewView_Previews: PreviewProvider {
    static var previews: some View {
        StoryView(isReturnActive: .constant(true), isPresented: .constant(false))
    }
}

struct StoryInlineStatusChip: View {
    let iconName: String
    let title: String
    let value: String
    let colors: [Color]
    let progress: Double?

    init(
        iconName: String,
        title: String,
        value: String,
        colors: [Color],
        progress: Double? = nil
    ) {
        self.iconName = iconName
        self.title = title
        self.value = value
        self.colors = colors
        self.progress = progress
    }

    var body: some View {
        VStack(spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: iconName)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.white)

                Text(title)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white.opacity(0.74))

                Text(value)
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
            }

            if let progress {
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.white.opacity(0.22))

                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: colors,
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geometry.size.width * min(max(progress, 0), 1))
                    }
                }
                .frame(height: 5)
            }
        }
        .frame(minWidth: progress == nil ? nil : 132)
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(
                    LinearGradient(
                        colors: [
                            colors.first?.opacity(0.26) ?? Color.white.opacity(0.14),
                            Color.black.opacity(0.12)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .overlay(
                    Capsule()
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title) \(value)")
    }
}

private enum DungeonCharacterFootprint {
    private static let bottoms = NSCache<NSString, NSNumber>()

    static func height(of name: String, width: CGFloat) -> CGFloat {
        guard let image = UIImage(named: OtomoArtwork.imageName(for: name)), image.size.width > 0 else { return width }
        return width * image.size.height / image.size.width
    }

    static func bottom(of name: String, width: CGFloat) -> CGFloat {
        if let cached = bottoms.object(forKey: name as NSString) {
            return width * CGFloat(cached.doubleValue)
        }
        guard let image = UIImage(named: OtomoArtwork.imageName(for: name))?.cgImage else { return width / 2 }
        let maskWidth = 128
        let maskHeight = max(1, Int((CGFloat(maskWidth) * CGFloat(image.height) / CGFloat(image.width)).rounded()))
        var rgba = [UInt8](repeating: 0, count: maskWidth * maskHeight * 4)
        let bottom = rgba.withUnsafeMutableBytes { bytes -> CGFloat in
            guard let context = CGContext(
                data: bytes.baseAddress, width: maskWidth, height: maskHeight,
                bitsPerComponent: 8, bytesPerRow: maskWidth * 4, space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue | CGBitmapInfo.byteOrder32Big.rawValue
            ) else { return CGFloat(image.height) / CGFloat(image.width) / 2 }
            context.draw(image, in: CGRect(x: 0, y: 0, width: maskWidth, height: maskHeight))
            let pixels = bytes.bindMemory(to: UInt8.self)
            for row in stride(from: maskHeight - 1, through: 0, by: -1) {
                // Ignore faint edge pixels when locating the visible feet.
                if (0..<maskWidth).contains(where: { pixels[(row * maskWidth + $0) * 4 + 3] > 32 }) {
                    return (CGFloat(row + 1) / CGFloat(maskHeight) - 0.5)
                        * CGFloat(image.height) / CGFloat(image.width)
                }
            }
            return CGFloat(image.height) / CGFloat(image.width) / 2
        }
        bottoms.setObject(NSNumber(value: Double(bottom)), forKey: name as NSString)
        return width * bottom
    }
}
