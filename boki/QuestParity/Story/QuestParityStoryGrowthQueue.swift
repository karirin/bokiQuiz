import Foundation
import Combine
import FirebaseDatabase

/// A durable, account-scoped queue. The receipt and companion XP commit in the same server transaction.
@MainActor final class QuestParityStoryGrowthQueue: ObservableObject {
    static let shared = QuestParityStoryGrowthQueue()
    typealias Pending = QuestParityGrowthReceipt
    @Published private(set) var revision = 0
    private var savingAccount: String?
    private var retryTask: Task<Void, Never>?
    private func key(_ userID: String) -> String { "questParity.companion.pending.v1.\(userID)" }
    private func cacheKey(_ userID: String) -> String { "questParity.companion.confirmed.v1.\(userID)" }
    private func pending(_ userID: String) -> [Pending] {
        UserDefaults.standard.data(forKey: key(userID)).flatMap { try? JSONDecoder().decode([Pending].self, from: $0) } ?? []
    }
    func hasPending(id: String, userID: String?) -> Bool {
        guard let userID else { return false }
        return pending(userID).contains { $0.id == id }
    }
    func experience(for name: String, userID: String?) -> Int {
        guard let userID else { return 0 }
        return (UserDefaults.standard.dictionary(forKey: cacheKey(userID))?[name] as? Int) ?? 0
    }
    @discardableResult func enqueue(id: String, userID: String, award: QuestParityOtomoExperienceAward) -> Bool {
        guard QuestParityStoryAccount.shared.currentUserId == userID, award.isValid,
              !id.isEmpty, !id.contains(where: { ".#$[]/".contains($0) }) else { return false }
        var list = pending(userID)
        let record = Pending(id: id, name: award.name, experience: award.experience)
        if let old = list.first(where: { $0.id == id }) { guard old == record else { return false } }
        else { list.append(record) }
        guard let data = try? JSONEncoder().encode(list) else { return false }
        UserDefaults.standard.set(data, forKey: key(userID))
        guard pending(userID).contains(record) else { return false }
        flush(); return true
    }
    func refresh() {
        guard let userID = QuestParityStoryAccount.shared.currentUserId else { return }
        let ref = Database.database().reference().child("users").child(userID).child("avatars")
        ref.observeSingleEvent(of: .value) { [weak self] snapshot in
            Task { @MainActor in
                guard let self, QuestParityStoryAccount.shared.currentUserId == userID,
                      let owned = snapshot.value as? [String: Any] else { return }
                self.cache(owned, userID: userID)
            }
        }
        flush()
    }
    private func cache(_ owned: [String: Any], userID: String) {
        var values: [String: Int] = [:]
        for value in owned.values {
            guard let avatar = value as? [String: Any], let name = avatar["name"] as? String else { continue }
            values[name] = max(values[name] ?? 0, min(QuestParityOtomoProgress.maximumExperience,
                max(0, avatar["otomoExperience"] as? Int ?? 0)))
        }
        UserDefaults.standard.set(values, forKey: cacheKey(userID)); revision += 1
    }
    func flush() {
        guard savingAccount == nil, QuestParityStoryConnectivity.shared.isConnected,
              let userID = QuestParityStoryAccount.shared.currentUserId,
              let reward = pending(userID).first else { return }
        savingAccount = userID
        let reference = Database.database().reference().child("users").child(userID)
        reference.observeSingleEvent(of: .value, with: { [weak self] snapshot in
            guard snapshot.exists() else {
                Task { @MainActor in self?.savingAccount = nil; self?.scheduleRetry() }
                return
            }
            reference.runTransactionBlock({ current in
                guard var profile = current.value as? [String: Any],
                      QuestParityGrowthMutation.apply(reward, experienceKey: "otomoExperience", to: &profile) else { return .abort() }
                current.value = profile; return .success(withValue: current)
        }, andCompletionBlock: { [weak self] error, committed, snapshot in
            Task { @MainActor in
                guard let self else { return }; self.savingAccount = nil
                if error == nil, committed,
                   let profile = snapshot?.value as? [String: Any],
                   let owned = profile["avatars"] as? [String: Any] {
                    self.cache(owned, userID: userID)
                    let remaining = self.pending(userID).filter { $0.id != reward.id }
                    UserDefaults.standard.set(try? JSONEncoder().encode(remaining), forKey: self.key(userID))
                    if QuestParityStoryAccount.shared.currentUserId == userID { AuthManager.shared.fetchAvatars {} }
                    self.flush()
                } else {
                    self.retryTask?.cancel()
                    self.retryTask = Task { [weak self] in
                        try? await Task.sleep(nanoseconds: 30_000_000_000)
                        guard !Task.isCancelled else { return }; self?.flush()
                    }
                }
            }
        }, withLocalEvents: false)
        }, withCancel: { [weak self] _ in
            Task { @MainActor in self?.savingAccount = nil; self?.scheduleRetry() }
        })
    }
    private func scheduleRetry() {
        retryTask?.cancel()
        retryTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 30_000_000_000)
            guard !Task.isCancelled else { return }; self?.flush()
        }
    }
}
