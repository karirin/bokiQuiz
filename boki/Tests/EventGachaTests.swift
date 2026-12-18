import Foundation

@main
struct EventGachaTests {
    typealias Event = LimitedGachaEvent

    static func date(_ month: Int, _ day: Int, year: Int = 2026) -> Date {
        Event.calendar.date(from: DateComponents(year: year, month: month, day: day))!
    }

    static func checkAsset(_ name: String, folder: String) throws {
        let dir = URL(fileURLWithPath: "Assets.xcassets/\(folder)/\(name).imageset", isDirectory: true)
        let json = try JSONSerialization.jsonObject(with: Data(contentsOf: dir.appendingPathComponent("Contents.json"))) as! [String: Any]
        let files = (json["images"] as! [[String: String]]).compactMap { $0["filename"] }
        precondition(!files.isEmpty && files.allSatisfy { FileManager.default.fileExists(atPath: dir.appendingPathComponent($0).path) }, name)
    }

    static func main() throws {
        let periods: [(Event, Int, Int, Int, Int)] = [
            (.setsubun, 1, 18, 2, 8), (.sakura, 4, 1, 4, 22), (.rainySeason, 6, 8, 6, 29),
            (.tanabata, 7, 7, 7, 28), (.summerFestival, 8, 3, 8, 24), (.halloween, 10, 11, 11, 1),
            (.christmas, 12, 8, 12, 29), (.divineFestival, 3, 18, 4, 1), (.divineFestival, 5, 18, 6, 1),
            (.divineFestival, 8, 24, 9, 1), (.divineFestival, 9, 17, 10, 1), (.divineFestival, 11, 17, 12, 1)
        ]
        for year in [2026, 2028] {
            let ranges = periods.map { ($0.0, date($0.1, $0.2, year: year)..<date($0.3, $0.4, year: year)) }
            for day in stride(from: date(1, 1, year: year), to: date(1, 1, year: year + 1), by: 86400) {
                for time in [day, day.addingTimeInterval(86399)] {
                    precondition(Event.active(at: time) == ranges.filter { $0.1.contains(time) }.map { $0.0 })
                }
            }
        }
        let suite = UUID().uuidString
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }
        let permanent = Set([GachaMode.normal, .merchantGuild, .vaultTreasure].flatMap {
            GachaManager(mode: $0).catalogItems.map(\.name)
        })
        var names = Set<String>()
        var banners = Set<String>()
        for event in Event.allCases {
            let manager = GachaManager(mode: .limited(event))
            let festival = event == .divineFestival
            precondition(manager.gachaCost == (festival ? 2000 : 1000))
            precondition(manager.catalogItems.count == (festival ? 15 : 13))
            let weights = festival ? [1000,1000,1000,1000,1000,1000,1000,1000,490,490,490,490,15,15,10]
                                   : [1890,1890,1890,1890,500,500,500,500,200,200,15,15,10]
            precondition(manager.catalogItems.map(\.probability) == weights)
            precondition(event.companions.last!.rateText == "0.10%")
            precondition(manager.catalogItems.last!.rarity == .godMythicRare)
            for item in manager.catalogItems {
                precondition(names.insert(item.name).inserted)
                let companion = Event.companionByName[item.name]!
                let skill = QuestParityOtomoSkill(companionName: item.name)!
                precondition(permanent.contains(skill.rawValue), item.name)
                precondition(!permanent.contains(item.name) && QuestParityOtomoSkill(rawValue: item.name) == nil)
                if festival {
                    precondition(companion.baseCompanionName == nil)
                } else {
                    let base = companion.baseCompanionName!
                    precondition(permanent.contains(base) && skill.rawValue == base, item.name)
                    precondition(item.name.hasSuffix(base.split(separator: " ").last!))
                }
                try checkAsset(item.name, folder: "BokiSeasonal")
            }
            let roster = Set(manager.catalogItems.map(\.name))
            precondition(event.artworkCount == (festival ? 6 : 3))
            for index in 0..<event.artworkCount {
                let banner = event.artworkName(at: index)
                precondition(banners.insert(banner).inserted)
                try checkAsset(banner, folder: "BokiEventBanners")
                let featured = Set(event.featuredCompanions(at: index))
                precondition(featured.count == 3 && featured.isSubset(of: roster))
            }
            var previous = -1
            for _ in 0..<20 {
                let current = LimitedGachaArtworkRotation.next(for: event, defaults: defaults)
                precondition(previous != current && (0..<event.artworkCount).contains(current))
                previous = current
            }
            for _ in 0..<2 {
                var counts: [String: Int] = [:]
                for roll in 0..<10000 { counts[manager.item(forRoll: roll)!.name, default: 0] += 1 }
                for item in manager.catalogItems { precondition(counts[item.name] == item.probability) }
                precondition(manager.item(forRoll: 10000) == nil)
                manager.shuffleItems()
            }
            let start = periods.first { $0.0 == event }!
            checkPayments(event, date(start.1, start.2), date(start.3, start.4))
        }
        precondition(names.count == 106 && banners.count == 27)
        for companion in Event.companionByName.values {
            let source = companion.baseCompanionName ?? companion.name
            let style = HomeOtomoSpeechStyle.forOtomo(named: companion.name)
            precondition(HomeOtomoSpeechStyle.stylesByName[source] == style, companion.name)
        }
        let now = date(12, 12)
        let notice = AppUpdate.homeUpdates(at: now).first!
        precondition(notice.title == Event.christmas.title)
        let seen = AppUpdateReadState.markingRead(notice.id, in: Data())
        precondition(AppUpdateReadState.nextAutomaticUpdate(at: now, readIDs: Data(), presentedIDs: seen, legacyPresentedID: AppUpdate.latest.id) == nil)
        precondition(AppUpdate.history(at: date(12, 29)).count == AppUpdate.history.count)
        precondition(AppUpdate.homeUpdates(at: date(12, 12, year: 2027)).first!.id != notice.id)
        precondition(AppUpdate.homeUpdates(at: date(3, 31)).first!.id != AppUpdate.homeUpdates(at: date(5, 31)).first!.id)
        let regular = Avatar(name: "電太くん", attack: 10, health: 20, usedFlag: 0, count: 1)
        var user: [String: Any] = ["ticket": 1, "userMoney": 300]
        precondition(GachaTransaction.apply([(regular, "key")], to: &user, coinCost: 0, ticketKey: "ticket", event: nil, now: now))
        precondition(GachaTransaction.apply([(regular, "key2")], to: &user, coinCost: 300, ticketKey: nil, event: nil, now: now))
        precondition(user["ticket"] as? Int == 0 && user["userMoney"] as? Int == 0)
        print("PASS \(TimeZone.current.identifier): schedules, 160000 rolls, 106 skills, 27 banners, assets, notices, payments, tickets")
    }

    static func checkPayments(_ event: Event, _ start: Date, _ end: Date) {
        let items = GachaManager(mode: .limited(event)).catalogItems
        let five = [items[0], items[1], items[1], items[0], items[2]]
        precondition(GachaFiveReward.make(items: five, ownedNames: [items[0].name]).map(\.isNew) == [false, true, false, false, true])
        let grants = five.enumerated().map { i, item in
            (avatar: Avatar(name: item.name, attack: item.attack, health: item.health, usedFlag: 0, count: 1), key: "key-\(i)")
        }
        for count in [1, 5] {
            let price = count * event.coinCost
            let original: [String: Any] = ["userMoney": price, "avatars": ["existing": [
                "name": items[0].name, "count": 2, "usedFlag": 1, "otomoExperience": 300
            ]]]
            func apply(_ user: inout [String: Any], _ time: Date, _ cost: Int) -> Bool {
                GachaTransaction.apply(Array(grants.prefix(count)), to: &user, coinCost: cost, ticketKey: nil, event: event, now: time)
            }
            var user = original
            precondition(!apply(&user, end, price) && !apply(&user, start.addingTimeInterval(-1), price))
            precondition(!apply(&user, start, price - 1))
            precondition(NSDictionary(dictionary: user).isEqual(to: original))
            user["userMoney"] = price - 1
            precondition(!apply(&user, start, price))
            user = original
            precondition(apply(&user, start, price) && user["userMoney"] as? Int == 0)
            let result = user["avatars"] as! [String: [String: Any]]
            precondition(result["existing"]?["count"] as? Int == (count == 5 ? 4 : 3))
            precondition(result["existing"]?["usedFlag"] as? Int == 1 && result["existing"]?["otomoExperience"] as? Int == 300)
            if count == 5 { precondition(result.count == 3 && result["key-1"]?["count"] as? Int == 2) }
        }
    }
}
