import Foundation

@main struct DungeonBattlePolicyTests {
    static func main() {
        var checks = 0
        func check(_ value: Bool) { precondition(value); checks += 1 }
        func settle(_ id: String, _ floor: Int, _ win: Bool, _ cost: Int, _ data: [String: Any]) -> [String: Any]? {
            DungeonSettlementMutation.apply(id: id, expectedPosition: floor, victory: win, staminaCost: cost, finalFloor: 150, to: data)
        }
        let start: [String: Any] = ["position": 52, "stamina": 20, "other": "kept"]
        let win = settle("battle", 52, true, 10, start)!
        check(win["position"] as? Int == 53 && win["stamina"] as? Int == 10)
        let repeated = settle("battle", 52, true, 10, win)!
        check(repeated["position"] as? Int == 53 && repeated["stamina"] as? Int == 10)
        check(repeated["other"] as? String == "kept")
        let loss = settle("loss", 52, false, 10, start)!
        check(loss["position"] as? Int == 52 && loss["stamina"] as? Int == 10)
        check(settle("loss", 52, false, 10, loss)!["stamina"] as? Int == 10)
        check(settle("rival", 52, true, 0, start)!["stamina"] as? Int == 20)
        check(settle("poor", 52, false, 10, ["position": 52, "stamina": 9]) == nil)
        check(settle("future", 53, true, 10, start) == nil)
        let alreadyAdvanced = settle("old", 51, true, 10, win)!
        check(alreadyAdvanced["position"] as? Int == 53 && alreadyAdvanced["stamina"] as? Int == 10)
        check(settle("last", 149, true, 10, ["position": 149, "stamina": 10])!["position"] as? Int == 150)
        check(settle("finished", 150, true, 10, ["position": 150, "stamina": 10])!["stamina"] as? Int == 10)
        check(settle("outside", 151, true, 10, start) == nil)
        check(settle("bad", 0, true, 10, start) == nil)
        check(settle("negative", 52, false, -1, start) == nil)
        check(CoinBalanceReadPolicy.balance(in: nil) == nil)
        check(CoinBalanceReadPolicy.balance(in: [:]) == nil)
        check(CoinBalanceReadPolicy.balance(in: ["userMoney": "bad"]) == nil)
        check(CoinBalanceReadPolicy.balance(in: ["userMoney": -1]) == nil)
        check(CoinBalanceReadPolicy.balance(in: ["userMoney": true]) == nil)
        check(CoinBalanceReadPolicy.balance(in: ["userMoney": 1.5]) == nil)
        check(CoinBalanceReadPolicy.balance(in: ["userMoney": 0]) == 0)
        check(CoinBalanceReadPolicy.balance(in: ["userMoney": "600"]) == 600)
        print("PASS: \(checks) dungeon settlement and coin decoding checks")
    }
}
