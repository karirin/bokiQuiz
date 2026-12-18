import Foundation

struct QuestParityGrowthReceipt: Codable, Equatable {
    let id: String
    let name: String
    let experience: Int
    var fingerprint: String { "\(name.utf8.count):\(name)|\(experience)" }
}

/// Only the named, owned companion and this receipt may change during a retry.
enum QuestParityGrowthMutation {
    static func apply(_ reward: QuestParityGrowthReceipt, experienceKey: String, to profile: inout [String: Any]) -> Bool {
        guard !reward.id.isEmpty, !reward.id.contains(where: { ".#$[]/".contains($0) }),
              !reward.name.isEmpty, (1...QuestParityOtomoProgress.maximumExperience).contains(reward.experience),
              ["companionExperience", "otomoExperience"].contains(experienceKey) else { return false }
        if let value = profile["questParityGrowthReceipts"], !(value is [String: String]) { return false }
        var receipts = profile["questParityGrowthReceipts"] as? [String: String] ?? [:]
        if let previous = receipts[reward.id] { return previous == reward.fingerprint }
        guard var owned = profile["avatars"] as? [String: Any],
              let key = owned.keys.sorted().first(where: {
                  guard let avatar = owned[$0] as? [String: Any] else { return false }
                  return avatar["name"] as? String == reward.name && (avatar["count"] as? Int ?? 1) > 0
              }), var avatar = owned[key] as? [String: Any] else { return false }
        let initial = min(QuestParityOtomoProgress.maximumExperience, max(0, avatar[experienceKey] as? Int ?? 0))
        avatar[experienceKey] = min(QuestParityOtomoProgress.maximumExperience, initial + reward.experience)
        owned[key] = avatar; receipts[reward.id] = reward.fingerprint
        profile["avatars"] = owned; profile["questParityGrowthReceipts"] = receipts
        return true
    }
}
