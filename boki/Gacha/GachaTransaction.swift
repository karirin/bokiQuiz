import Foundation

/// Firebaseが競合を検出するたび、最新の残高・所持数と開催期間を再確認する。
enum GachaTransaction {
    static func apply(_ grants: [(avatar: Avatar, key: String)], to user: inout [String: Any],
                      coinCost: Int, ticketKey: String?, event: LimitedGachaEvent?, now: Date) -> Bool {
        guard coinCost >= 0, grants.count == 1 || (event != nil && grants.count == 5) else { return false }
        if let event {
            let roster = event.companions
            guard event.isActive(at: now), ticketKey == nil, coinCost == event.coinCost * grants.count,
                  grants.allSatisfy({ grant in
                      roster.contains { $0.name == grant.avatar.name && $0.attack == grant.avatar.attack
                          && $0.health == grant.avatar.health }
                  }) else { return false }
        } else if grants.contains(where: { LimitedGachaEvent.companionByName[$0.avatar.name] != nil }) {
            return false
        }

        var updated = user
        if coinCost > 0 {
            guard let balance = integer(user["userMoney"]), balance >= coinCost else { return false }
            updated["userMoney"] = balance - coinCost
        }
        if let ticketKey {
            guard let tickets = integer(user[ticketKey]), tickets > 0 else { return false }
            updated[ticketKey] = tickets - 1
        }

        guard user["avatars"] == nil || user["avatars"] is [String: Any] else { return false }
        var avatars = user["avatars"] as? [String: Any] ?? [:]
        for (avatar, key) in grants {
            if let existing = avatars.first(where: { ($0.value as? [String: Any])?["name"] as? String == avatar.name }),
               var record = existing.value as? [String: Any] {
                guard let count = integer(record["count"]), count >= 0, count < Int.max else { return false }
                record["count"] = count + 1
                avatars[existing.key] = record
            } else {
                guard avatars[key] == nil else { return false }
                avatars[key] = ["name": avatar.name, "attack": avatar.attack, "health": avatar.health,
                                "usedFlag": avatar.usedFlag, "count": 1]
            }
        }
        updated["avatars"] = avatars
        user = updated
        return true
    }

    private static func integer(_ value: Any?) -> Int? {
        if let string = value as? String { return Int(string) }
        guard let number = value as? NSNumber, CFGetTypeID(number) != CFBooleanGetTypeID() else { return nil }
        return number as? Int
    }
}
