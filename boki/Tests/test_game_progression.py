"""Execute production progression methods with deterministic Firebase/queue adapters.

Run: python3 -m unittest discover -s Tests -p 'test_game_progression.py'
No production account or data is modified.
"""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]

def declaration(source, signature):
    start = source.index(signature)
    end = source.index('{', start) + 1
    depth = 1
    while depth:
        if source[end] == '{':
            depth += 1
        elif source[end] == '}':
            depth -= 1
        end += 1
    return source[start:end]

STUBS = r'''
import Foundation
struct User { var uid: String = "test-user" }
struct Avatar { let name: String; let attack: Int; let health: Int; let usedFlag: Int; let count: Int }
enum InventoryItemType { case ticket; var userFieldKey: String { "ticket" } }
class ConnectivityMonitor { static let shared = ConnectivityMonitor(); var isConnected = true }
class DispatchQueue {
    static let main = DispatchQueue()
    static var tasks: [() -> Void] = []
    static var deferred: [() -> Void] = []
    static func now() -> Double { 0 }
    func async(execute body: @escaping () -> Void) { Self.tasks.append(body) }
    func asyncAfter(deadline: Double, execute body: @escaping () -> Void) { Self.deferred.append(body) }
    static func drain() { while !tasks.isEmpty { tasks.removeFirst()() } }
}
extension Double { static func now() -> Double { 0 } }
class UserDefaults {
    static let standard = UserDefaults()
    var values: [String: Any] = [:]
    func object(forKey key: String) -> Any? { values[key] }
    func data(forKey key: String) -> Data? { values[key] as? Data }
    func set(_ value: Any?, forKey key: String) { values[key] = value }
}
struct Animation { static func easeInOut(duration: Double) -> Animation { Animation() } }
func withAnimation(_ animation: Animation? = nil, _ body: () -> Void) { body() }
struct DataSnapshot { var value: Any? }
class MutableData { var value: Any?; init(_ value: Any?) { self.value = value } }
struct TransactionResult {
    let committed: Bool
    static func abort() -> TransactionResult { TransactionResult(committed: false) }
    static func success(withValue: MutableData) -> TransactionResult { TransactionResult(committed: true) }
}
enum DataEventType { case value }
class Database {
    static let shared = Database()
    static func database() -> Database { shared }
    func reference() -> DatabaseReference { DatabaseReference() }
    var data: [String: Any] = [:]
    var rejectWrites = false, rejectReads = false, deferReads = false, coldCache = false
    var retryData: [String: Any]?
    var reads: [() -> Void] = []
    func reset(_ data: [String: Any]) {
        self.data = data; rejectWrites = false; rejectReads = false
        deferReads = false; coldCache = false; reads = []; retryData = nil
        DispatchQueue.tasks = []; DispatchQueue.deferred = []
        UserDefaults.standard.values = [:]
        ConnectivityMonitor.shared.isConnected = true
    }
    func flushReads() { let pending = reads; reads = []; pending.forEach { $0() } }
}
class DatabaseReference {
    var key: String? { "new-avatar" }
    func child(_ key: String) -> DatabaseReference { self }
    func childByAutoId() -> DatabaseReference { self }
    func observeSingleEvent(of: DataEventType, with body: @escaping (DataSnapshot) -> Void, withCancel cancel: ((Error) -> Void)? = nil) {
        let db = Database.shared
        if db.rejectReads { cancel?(NSError(domain: "permission", code: 403)); return }
        let snapshot = DataSnapshot(value: db.data)
        if db.deferReads { db.reads.append { body(snapshot) } } else { body(snapshot) }
    }
    func getData(completion: @escaping (Error?, DataSnapshot?) -> Void) {
        let db = Database.shared
        if db.rejectReads { completion(NSError(domain: "permission", code: 403), nil); return }
        let snapshot = DataSnapshot(value: db.data)
        if db.deferReads { db.reads.append { completion(nil, snapshot) } } else { completion(nil, snapshot) }
    }
    func runTransactionBlock(_ body: (MutableData) -> TransactionResult, andCompletionBlock finish: (Error?, Bool, DataSnapshot?) -> Void, withLocalEvents: Bool = true) {
        let db = Database.shared
        if db.coldCache { _ = body(MutableData(nil)) }
        var data = MutableData(db.data)
        var result = body(data)
        if let retryData = db.retryData {
            db.retryData = nil; db.data = retryData; data = MutableData(retryData)
            result = body(data)
        }
        if db.rejectWrites { finish(NSError(domain: "permission", code: 403), false, nil); return }
        if result.committed { db.data = data.value as! [String: Any] }
        finish(nil, result.committed, DataSnapshot(value: db.data))
    }
}
class AuthManager {
    static let shared = AuthManager()
    var user: User? = User()
    var currentUserId: String? { user?.uid }
    var level = 1, experience = 0, money = 0, levelBeforeLastUpgrade = 1
    var coinBalanceError: String?
    var didLevelUp = false, pendingQuizRewardCount = 0
    var activeQuizRewardIDs = Set<String>()
    var activeGachaUserIDs = Set<String>()
    var pendingCoinCompletions: [String: (Bool) -> Void] = [:]
    func saveTitleForUser(userId: String, title: String) {}
    func setInventoryCount(_ count: Int, for type: InventoryItemType) {}
'''

CHECKS = r'''
var passed = 0
func check(_ result: @autoclosure () -> Bool, _ message: String) {
    precondition(result(), message); passed += 1; print("PASS: \(message)")
}
let db = Database.shared
let manager = AuthManager.shared
func reset(_ data: [String: Any]) {
    db.reset(data); manager.level = 1; manager.experience = 0; manager.money = 0
    manager.didLevelUp = false; manager.pendingQuizRewardCount = 0
    manager.activeQuizRewardIDs = []; manager.user = User()
}
reset(["level": 1, "experience": 90, "userMoney": 290])
manager.awardQuizRewards(experience: 20, coins: 20, rewardID: "level-boundary")
DispatchQueue.drain()
check(manager.level == 2 && manager.experience == 10 && manager.money == 310, "level and coins commit together at level boundary")
check(db.data["userAttack"] as? Int == 22 && db.data["userHp"] as? Int == 110, "stats use the new level")
check(manager.didLevelUp && manager.levelBeforeLastUpgrade == 1, "level-up notification is emitted after confirmation")
check(manager.pendingQuizRewardCount == 0, "successful awards leave the pending queue")
manager.didLevelUp = false
manager.awardQuizRewards(experience: 190, coins: 5, rewardID: "second-level")
DispatchQueue.drain()
check(manager.level == 3 && manager.didLevelUp && manager.levelBeforeLastUpgrade == 2, "second level-up can notify again")
let once = manager.money
manager.awardQuizRewards(experience: 190, coins: 5, rewardID: "second-level")
DispatchQueue.drain()
check(manager.level == 3 && manager.money == once, "duplicate reward ID cannot grant twice")
let receipts = db.data["quizRewardReceipts"] as? [String: Bool]
check(receipts?.count == 2 && receipts?.values.allSatisfy({ $0 }) == true &&
      manager.experience == 0 && db.data["experience"] as? Int == 0,
      "two distinct reward receipts grant exactly 210 experience, even after retry")
let jump = PlayerProgression.adding(points: 1000, level: 1, experience: 0)
check(jump.level == 5 && jump.experience == 0 && jump.attack == 28 && jump.health == 140, "multiple levels apply the correct final stats")
reset(["level": 1, "experience": 90, "userMoney": 100]); db.deferReads = true
manager.addExperience(points: 10, onSuccess: {}, onFailure: { _ in preconditionFailure() })
manager.addExperience(points: 10, onSuccess: {}, onFailure: { _ in preconditionFailure() })
db.flushReads(); DispatchQueue.drain()
check(manager.level == 2 && manager.experience == 10, "simultaneous experience grants are not lost")
reset(["level": 1, "experience": 90, "userMoney": 100])
db.retryData = ["level": 1, "experience": 95, "userMoney": 100]
manager.addExperience(points: 10, onSuccess: {}, onFailure: { _ in preconditionFailure() })
DispatchQueue.drain()
check(manager.level == 2 && manager.experience == 5, "transaction retry uses authoritative progress")
reset(["userMoney": 290]); manager.money = 290; db.rejectWrites = true
var saved: Bool?
manager.addMoney(amount: 20) { saved = $0 }; DispatchQueue.drain()
check(saved == false && manager.money == 290 && db.data["userMoney"] as? Int == 290, "failed coin save never inflates displayed balance")
reset(["level": 1, "experience": 90, "userMoney": 290])
ConnectivityMonitor.shared.isConnected = false
manager.awardQuizRewards(experience: 20, coins: 20, rewardID: "offline")
check(manager.pendingQuizRewardCount == 1 && db.data["userMoney"] as? Int == 290, "offline reward is durably queued")
let restarted = AuthManager(); ConnectivityMonitor.shared.isConnected = true
restarted.retryPendingQuizRewards(); DispatchQueue.drain()
check(restarted.level == 2 && restarted.money == 310 && restarted.pendingQuizRewardCount == 0, "queued reward survives restart and reconnect")
reset(["userMoney": 290]); db.rejectWrites = true
manager.awardQuizRewards(experience: 0, coins: 20, rewardID: "failed-retry")
DispatchQueue.drain()
check(manager.pendingQuizRewardCount == 1 && db.data["userMoney"] as? Int == 290, "save failure retains queued reward")
db.rejectWrites = false; manager.retryPendingQuizRewards(); DispatchQueue.drain()
check(manager.pendingQuizRewardCount == 0 && manager.money == 310, "retry applies saved reward once")
reset(["userMoney": 300]); db.rejectReads = true
var loaded = false
manager.loadUserMoney { result in if case .failure = result { loaded = true } }; DispatchQueue.drain()
check(loaded, "balance permission error finishes with explicit failure")
reset(["userMoney": "600"])
var balance = 0; manager.getUserMoney { balance = $0 }; DispatchQueue.drain()
check(balance == 600, "legacy numeric coin balance is decoded consistently")
reset(["userMoney": 300]); db.deferReads = true
var readCompletions = 0
manager.loadUserMoney { _ in readCompletions += 1 }
check(readCompletions == 0, "stalled balance read waits for response")
DispatchQueue.deferred.removeFirst()(); DispatchQueue.drain()
check(readCompletions == 1, "balance timeout completes exactly once")
db.flushReads(); DispatchQueue.drain()
check(readCompletions == 1 && manager.money == 0, "late balance response cannot publish after timeout")
reset(["userMoney": 300]); db.deferReads = true
manager.loadUserMoney { result in if case .failure = result { loaded = true } }
manager.user = User(uid: "different-user"); loaded = false
db.flushReads(); DispatchQueue.drain()
check(loaded && manager.money == 0, "account switch rejects the old balance response")
let avatar = Avatar(name: "test-avatar", attack: 20, health: 20, usedFlag: 0, count: 1)
for cost in [300, 600, 1000] {
    reset(["userMoney": cost]); saved = nil
    manager.commitGachaResult(avatar: avatar, coinCost: cost) { saved = $0 }; DispatchQueue.drain()
    check(saved == true && manager.money == 0 && (db.data["avatars"] as? [String: Any])?.count == 1, "gacha payment and avatar commit at \(cost) coins")
}
reset(["userMoney": 600])
var firstDraw: Bool?, duplicateDraw: Bool?
manager.commitGachaResult(avatar: avatar, coinCost: 300) { firstDraw = $0 }
manager.commitGachaResult(avatar: avatar, coinCost: 300) { duplicateDraw = $0 }
DispatchQueue.drain()
check(firstDraw == true && duplicateDraw == false && manager.money == 300, "rapid gacha taps cannot charge a second pending draw")
reset(["userMoney": 300]); ConnectivityMonitor.shared.isConnected = false
manager.commitGachaResult(avatar: avatar, coinCost: 300) { saved = $0 }
check(saved == false && db.data["userMoney"] as? Int == 300, "offline gacha fails immediately without consuming coins")
reset(["userMoney": 299]); saved = nil
manager.commitGachaResult(avatar: avatar, coinCost: 300) { saved = $0 }; DispatchQueue.drain()
check(saved == false && db.data["userMoney"] as? Int == 299 && db.data["avatars"] == nil, "insufficient coins cannot grant or consume")
reset(["userMoney": 600]); db.rejectWrites = true
manager.commitGachaResult(avatar: avatar, coinCost: 300) { saved = $0 }; DispatchQueue.drain()
check(saved == false && manager.money == 0 && db.data["userMoney"] as? Int == 600, "rejected gacha does not change confirmed local balance")
reset(["userMoney": 300]); db.coldCache = true
manager.commitGachaResult(avatar: avatar, coinCost: 300) { saved = $0 }; DispatchQueue.drain()
check(saved == true, "cold transaction cache supports gacha")
reset(["userMoney": 0, "ticket": 1])
manager.commitGachaResult(avatar: avatar, ticketType: .ticket) { saved = $0 }; DispatchQueue.drain()
check(saved == true && db.data["ticket"] as? Int == 0 && manager.money == 0, "ticket gacha works without coins")
reset(["position": 52, "stamina": 100]); let position = PositionViewModel(); position.userPosition = 52
position.incrementPosition(); DispatchQueue.drain()
check(position.userPosition == 53 && position.stamina == 90, "dungeon progresses from52 to53")
position.incrementPosition(from: 52); DispatchQueue.drain()
check(position.userPosition == 53 && position.stamina == 90, "repeated step does not charge stamina twice")
reset(["position": 53, "stamina": 90]); position.userPosition = 53; db.rejectWrites = true
position.incrementPosition { saved = $0 }; DispatchQueue.drain()
check(saved == false && position.userPosition == 53 && position.progressSaveError != nil && !position.isAdvancing, "failed dungeon save retains position and allows retry")
db.rejectWrites = false
position.incrementPosition { saved = $0 }; DispatchQueue.drain()
check(saved == true && position.userPosition == 54 && position.stamina == 80, "dungeon save retry succeeds")
reset(["position": 54, "stamina": 80]); position.userPosition = 54; db.deferReads = true
var outcomeCallbacks = 0
position.incrementPosition { _ in outcomeCallbacks += 1 }
DispatchQueue.deferred.removeFirst()()
check(!position.isAdvancing && position.progressSaveError != nil && outcomeCallbacks == 1, "stalled dungeon save times out and releases controls")
db.flushReads(); DispatchQueue.drain()
check(outcomeCallbacks == 1, "late save callback cannot complete a timed-out result twice")
db.deferReads = false
position.incrementPosition(from: 54) { saved = $0 }; DispatchQueue.drain()
check(saved == true && position.userPosition == 55 && position.stamina == 70, "retry after a late commit advances and charges only once")
reset(["position": 54, "stamina": 9]); position.userPosition = 54
position.incrementPosition { saved = $0 }; DispatchQueue.drain()
check(saved == false && position.userPosition == 54 && position.showStaminaAlert, "insufficient stamina cannot advance")
reset(["position": 149, "stamina": 10]); position.userPosition = 149
position.incrementPosition(); DispatchQueue.drain()
check(position.userPosition == 150 && position.stamina == 0, "final boss step reaches150")
position.incrementPosition { saved = $0 }; DispatchQueue.drain()
check(saved == true && position.userPosition == 150 && position.stamina == 0, "completed dungeon does not advance past map")
let battle = StoryQuizHarness(); battle.quizzes = [0]; battle.remainingSeconds = 0
battle.moveToNextQuiz()
check(battle.currentQuizIndex == 0 && battle.showCompletionMessage, "last-question timeout finishes without array overflow")
let next = StoryQuizHarness(); next.quizzes = [0, 1]; next.remainingSeconds = 0
next.moveToNextQuiz()
check(next.currentQuizIndex == 1 && !next.showCompletionMessage, "nonfinal timeout advances safely")
print("ALL \(passed) PRODUCTION-METHOD CHECKS PASSED")
'''

class GameProgressionTests(unittest.TestCase):
    def test_production_methods(self):
        auth = (ROOT / 'Managers/AuthManager.swift').read_text()
        story = (ROOT / 'Story/StoryView.swift').read_text()
        quiz = (ROOT / 'Quiz/StoryQuizView.swift').read_text()
        helpers = (ROOT / 'Quiz/DungeonBattlePolicy.swift').read_text() + '\n' + declaration(auth, 'struct PlayerProgression {') + '\n' + declaration(auth, 'struct PendingQuizReward:')
        helpers += '\n' + (ROOT / 'Gacha/LimitedGachaEvent.swift').read_text()
        helpers += '\n' + (ROOT / 'Gacha/GachaTransaction.swift').read_text()
        methods = [
            'func addExperience(', 'func addMoney(', 'func getUserMoney(', 'func loadUserMoney(', 'func fetchCoinBalance(',
            'func awardQuizRewards(', 'private func pendingQuizRewards(', 'private func savePendingQuizRewards(',
            'func retryPendingQuizRewards(', 'private func updatePlayerProgress(', 'private func intValue(',
            'private func firebaseSafeKey(', 'func commitGachaResult(', 'func commitGachaResults(',
        ]
        source = helpers + '\n' + STUBS + '\n'.join(declaration(auth, name) for name in methods) + '\n}\n'
        source += '''
class PositionViewModel {
    static let finalPosition = 150
    var stamina = 100, userPosition = 1
    var showStaminaAlert = false, isAdvancing = false
    var progressSaveError: String?
    var progressSaveAttemptID: UUID?
    var dbRef = Database.database().reference()
'''
        source += '\n'.join(declaration(story, name) for name in [
            'func incrementPosition(', 'func incrementUserPosition(', 'private func advancePosition(',
        ]) + '\n}\n'
        source += '''
class StoryQuizHarness {
    var itemRewards: [Int] = []
    var monsterHP = 100, playerHP = 100, showCompletionMessage = false
    var timer: Timer? = nil
    var correctAnswerCount = 0, answerCount = 0, playerExperience = 0, playerMoney = 0
    var quizLevel = 0, remainingSeconds = 30, currentQuizIndex = 0, selectedAnswerIndex: Int? = nil
    var quizzes = [0], userFlag = 1, showExplanationModal = false, hasAnswered = false
    let authManager = AuthManager.shared
    func startTimer() {}
'''
        source += declaration(quiz, 'func moveToNextQuiz(') + '\n}\n'
        source += '''
class RateManager {
    static let shared = RateManager()
    func updateQuizData(userId: String, quizType: Int, newCorrectAnswers: Int, newTotalAnswers: Int) {}
    func updateAnswerData(userId: String, quizType: Int, newTotalAnswers: Int) {}
}
''' + CHECKS
        with tempfile.TemporaryDirectory(prefix='boki-progression-tests-') as folder:
            path = Path(folder) / 'main.swift'
            path.write_text(source)
            result = subprocess.run(['xcrun', 'swift', str(path)], text=True, capture_output=True, timeout=180)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            print(result.stdout, end='')

    def test_restored_map_and_single_battle_presenter(self):
        source = (ROOT / 'Story/StoryView.swift').read_text()
        active = '\n'.join(line for line in source.splitlines() if not line.lstrip().startswith('//'))
        layout = active[active.index('struct PlatformsContainer:'):active.index('struct PlatformView:')]
        positions = [int(value) for value in re.findall(r'\bposition:\s*(\d+)', layout)]
        self.assertEqual(sorted(positions), list(range(1, 151)))
        treasures = [int(value) for value in re.findall(r'\btreasure:\s*(\d+)', layout)]
        self.assertEqual(len(treasures), len(set(treasures)), "treasure receipt IDs must be unique")
        self.assertTrue(all(1 <= value <= 30 for value in treasures))
        battle = (ROOT / 'Quiz/StoryQuizView.swift').read_text()
        for kind, prefix in [('monster', 'モンスター'), ('boss', 'ボス')]:
            identifiers = re.findall(r'\b' + kind + r':\s*(\d+)', layout)
            for identifier in identifiers:
                self.assertIn('"' + prefix + identifier + '": Monster(', battle)
        self.assertEqual(source.count('.fullScreenCover(isPresented: $viewModel.showMonsterQuizList)'), 1)
        self.assertIn('.id("dungeon.floor.\\(platformData.position)")', layout)
        self.assertIn('let nextPosition = viewModel.userPosition + 1', active)
        self.assertIn('let targetPosition = [52, 101, 150].contains(nextPosition) ? nextPosition : viewModel.userPosition', active)
        self.assertIn('proxy.scrollTo("dungeon.floor.\\(targetPosition)"', active)


if __name__ == '__main__':
    unittest.main()
