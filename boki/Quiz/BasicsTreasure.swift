#if DEBUG || BASICS_COURSE
import Foundation
import CryptoKit

/// Each stop belongs to one saved topic, independently of the selected lesson.
struct BasicsTreasure {
    enum Kind: String, CaseIterable {
        case lime, lagoon, bloom, sky, bot, royal

        var title: String {
            switch self {
            case .lime: return "若葉の宝箱"
            case .lagoon: return "星の宝箱"
            case .bloom: return "桜の宝箱"
            case .sky: return "翼の宝箱"
            case .bot: return "ロボットの宝箱"
            case .royal: return "王冠の宝箱"
            }
        }
    }

    static let meadow: [Kind] = [.lime, .lagoon, .bloom, .sky, .lagoon, .bot, .lime, .royal]
    private static let areaRewards: [Kind] = [.lime, .lagoon, .bloom, .bot, .royal]
    static let rewards = meadow + Array(repeating: areaRewards, count: 11).flatMap { $0 }

    // Alternate artwork independently of the saved reward and its receipt ID.
    enum Variant: String, CaseIterable {
        case ice, chip, forest, flame, pearl, moon

        var title: String {
            switch self {
            case .ice: return "氷の宝箱"
            case .chip: return "チップの宝箱"
            case .forest: return "森の宝箱"
            case .flame: return "炎の宝箱"
            case .pearl: return "真珠の宝箱"
            case .moon: return "月夜の宝箱"
            }
        }
    }

    static func variant(at group: Int) -> Variant? {
        // Keep the first chest and the unique winged chest on the hill.
        if group == 1 { return .moon }
        guard group >= 4, group.isMultiple(of: 2) else { return nil }
        let rotation = Variant.allCases
        return rotation[((group - 4) / 2) % rotation.count]
    }

    var variant: Variant? { Self.variant(at: group) }
    var title: String { variant?.title ?? kind.title }

    // Lessons fill each area from its first chapter. The hill path starts with the optional opening.
    var lessonNumber: Int {
        if group < Self.meadow.count { return group * 2 + (BasicsCourseManifest.shared.opening ? 2 : 1) }
        return (group - Self.meadow.count) % Self.areaRewards.count * 2 + 1
    }

    private static let robotItems: [InventoryItemType] = [
        .mekaGachaTicket, .staminaPotion, .boostTicket, .normalGachaTicket
    ]

    let group: Int
    let kind: Kind
    let reward: BasicsTreasureReward
    let itemInput: Int?

    var label: String {
        if let item = reward.items.first {
            let unit = item.type == .staminaPotion || item.type == .boostTicket ? "個" : "枚"
            return "\(item.type.displayName) \(item.amount)\(unit)"
        }
        return "\(reward.coins)コイン"
    }

    static func claiming(_ group: Int, progress: String?) -> String? {
        guard rewards.indices.contains(group), let progress,
              var saved = try? JSONSerialization.jsonObject(with: Data(progress.utf8)) as? [String: Any],
              saved["version"] as? String == "boki3-1",
              var topics = saved["progress"] as? [String: Any],
              var topic = topics[String(group)] as? [String: Any],
              topic["v"] as? Int == (group < meadow.count ? 7 : 8), let done = topic["done"] as? Int,
              (1...2).contains(done),
              topic["claimed"] as? Bool != true else { return nil }
        topic["claimed"] = true
        topics[String(group)] = topic
        saved["progress"] = topics
        guard let data = try? JSONSerialization.data(withJSONObject: saved) else { return nil }
        return String(decoding: data, as: UTF8.self)
    }

    init?(group: Int, userID: String) {
        guard Self.rewards.indices.contains(group), !userID.isEmpty else { return nil }
        self.group = group
        let kind = Self.rewards[group]
        self.kind = kind
        // One receipt per chest slot. Slots are fixed per area, so the ID survives added material.
        let id = "boki-basics-1-chest-\(group)"
        var coins = 0
        var item: InventoryItemType?
        var input: Int?
        switch kind {
        case .lime: item = .staminaPotion
        case .lagoon: coins = 100
        case .bloom: item = .boostTicket; input = 1
        case .sky: item = .normalGachaTicket
        case .royal: coins = 500
        case .bot:
            // Stable across retries, reinstalls and devices. Indices match the Rive Item input.
            let digest = SHA256.hash(data: Data("\(id):\(userID)".utf8))
            let index = digest.withUnsafeBytes { Int($0[0]) } % Self.robotItems.count
            input = index
            item = Self.robotItems[index]
        }
        itemInput = input
        let items = item.map { [InventoryReward(type: $0, amount: 1)] } ?? []
        guard let reward = BasicsTreasureReward(id: id, userID: userID, coins: coins, items: items) else { return nil }
        self.reward = reward
    }
}
#endif
