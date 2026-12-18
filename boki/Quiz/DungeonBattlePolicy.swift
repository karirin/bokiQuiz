import Foundation
import CoreFoundation

enum DungeonSettlementMutation {
    static func apply(id: String, expectedPosition: Int, victory: Bool, staminaCost: Int,
                      finalFloor: Int, to value: Any?) -> [String: Any]? {
        guard var data = value as? [String: Any], staminaCost >= 0,
              (1...finalFloor).contains(expectedPosition) else { return nil }
        var receipts = data["battleSettlementReceipts"] as? [String: Any] ?? [:]
        if receipts[id] != nil { return data }
        let position = DungeonSettlementMutation.integer(data["position"], fallback: 1)
        let stamina = DungeonSettlementMutation.integer(data["stamina"], fallback: 100)
        // A different battle has already advanced this tile. Preserve its progress.
        if position > expectedPosition {
            receipts[id] = 1
            data["battleSettlementReceipts"] = receipts
            return data
        }
        guard position == expectedPosition, stamina >= staminaCost else { return nil }
        data["position"] = victory ? min(position + 1, finalFloor) : position
        data["stamina"] = position == finalFloor && victory ? stamina : stamina - staminaCost
        receipts[id] = 1
        data["battleSettlementReceipts"] = receipts
        return data
    }
    static func integer(_ value: Any?, fallback: Int = 0) -> Int {
        if let value = value as? Int { return value }
        if let value = value as? String, let number = Int(value) { return number }
        return fallback
    }
}

/// Reject missing/invalid balances instead of treating a failed read as zero coins.
enum CoinBalanceReadPolicy {
    static func balance(in data: [String: Any]?) -> Int? {
        guard let value = data?["userMoney"] else { return nil }
        if let number = value as? NSNumber, CFGetTypeID(number) == CFBooleanGetTypeID() { return nil }
        guard let balance = value as? Int ?? (value as? String).flatMap(Int.init),
              balance >= 0 else { return nil }
        return balance
    }
}
