import Foundation

/// 開催期間は毎年繰り返す。終了日時は含まない（翌日0:00で受付終了）。
enum LimitedGachaEvent: String, CaseIterable, Identifiable {
    case setsubun, sakura, rainySeason, tanabata, summerFestival, halloween, christmas, divineFestival

    private static let divineFestivalMaximumDays = 14
    private static let divineFestivalMonths: Set<Int> = [3, 5, 8, 9, 11]

    var id: String { rawValue }

    static var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Tokyo")!
        return calendar
    }

    static var now: Date {
        #if DEBUG
        // システム時計や本番の開催期間を変更せず、シミュレータで確認するための指定。
        if let value = ProcessInfo.processInfo.environment["BOKI_GACHA_DATE"],
           let date = ISO8601DateFormatter().date(from: value) {
            return date
        }
        #endif
        return Date()
    }

    var title: String {
        switch self {
        case .setsubun: return "鬼ヶ島の福招き"
        case .sakura: return "桜のおとも学園"
        case .rainySeason: return "雨音のあじさい庭園"
        case .tanabata: return "願いをつなぐ天の川"
        case .summerFestival: return "星明かりのおとも夏祭り"
        case .halloween: return "月夜の魔法城"
        case .christmas: return "クリスマスの贈り物市"
        case .divineFestival: return "商人ギルドの極煌祭"
        }
    }

    var subtitle: String {
        self == .divineFestival ? "必ずスーパーレア以上のおともが出ます" : "期間限定のおともが登場します"
    }

    /// 初期価格。開催期間や排出テーブルと一緒にここで管理する。
    var coinCost: Int { self == .divineFestival ? 2000 : 1000 }

    var artworkCount: Int { self == .divineFestival ? 6 : 3 }

    func artworkName(at index: Int) -> String {
        "boki-event-\(rawValue)-\(index + 1)"
    }

    /// イラストに描かれた3体を左から順に取得する。
    func featuredCompanions(at index: Int) -> [String] {
        let roster = companions
        let groups = self == .divineFestival
            ? [[0, 14, 2], [1, 12, 4], [3, 13, 5], [6, 8, 7], [9, 14, 10], [11, 12, 13]]
            : [[1, 0, 3], [4, 12, 6], [10, 8, 11]]
        return groups[index].map { roster[$0].name }
    }

    var symbol: String {
        switch self {
        case .setsubun: return "sparkles"
        case .sakura: return "leaf.fill"
        case .rainySeason: return "cloud.rain.fill"
        case .tanabata: return "star.fill"
        case .summerFestival: return "sparkles"
        case .halloween: return "moon.stars.fill"
        case .christmas: return "gift.fill"
        case .divineFestival: return "sun.max.fill"
        }
    }

    var accentHex: String {
        switch self {
        case .setsubun: return "E86C55"
        case .sakura: return "F5A9C9"
        case .rainySeason: return "8FADE0"
        case .tanabata: return "A9A1F2"
        case .summerFestival: return "69C8EC"
        case .halloween: return "F4A340"
        case .christmas: return "76C5A0"
        case .divineFestival: return "F6DF9A"
        }
    }

    func interval(containingYearOrMonthOf date: Date) -> DateInterval {
        let calendar = Self.calendar
        if self == .divineFestival {
            let month = calendar.dateInterval(of: .month, for: date)!
            let noFestival = DateInterval(start: month.start, duration: 0)
            // 月初への振り替えはしない。梅雨・七夕を含む休止月は月全体を休止する。
            guard Self.divineFestivalMonths.contains(calendar.component(.month, from: date)) else {
                return noFestival
            }
            let seasonalIntervals = Self.allCases.filter { $0 != .divineFestival }
                .map { $0.interval(containingYearOrMonthOf: date) }
            let latestSeasonalEnd = seasonalIntervals
                .filter { $0.start < month.end && month.start < $0.end }
                .map(\.end).max() ?? month.start
            let preferredStart = calendar.date(byAdding: .day, value: -Self.divineFestivalMaximumDays, to: month.end)!
            let start = min(max(latestSeasonalEnd, preferredStart), month.end)
            let minimumEnd = calendar.date(byAdding: .day, value: 7, to: start)!
            return minimumEnd <= month.end ? DateInterval(start: start, end: month.end) : noFestival
        }
        let year = calendar.component(.year, from: date)
        let bounds: (Int, Int, Int, Int)
        switch self {
        case .setsubun: bounds = (1, 18, 2, 8)
        case .sakura: bounds = (4, 1, 4, 22)
        case .rainySeason: bounds = (6, 8, 6, 29)
        case .tanabata: bounds = (7, 7, 7, 28)
        case .summerFestival: bounds = (8, 3, 8, 24)
        case .halloween: bounds = (10, 11, 11, 1)
        case .christmas: bounds = (12, 8, 12, 29)
        case .divineFestival: preconditionFailure("Handled above")
        }
        let start = calendar.date(from: DateComponents(year: year, month: bounds.0, day: bounds.1))!
        let end = calendar.date(from: DateComponents(year: year, month: bounds.2, day: bounds.3))!
        return DateInterval(start: start, end: end)
    }

    func isActive(at date: Date) -> Bool {
        // 抽選・保存でも季節イベントとの同時開催を防ぐ。
        if self == .divineFestival,
           Self.allCases.contains(where: { $0 != .divineFestival && $0.isWithinPeriod(at: date) }) {
            return false
        }
        return isWithinPeriod(at: date)
    }

    private func isWithinPeriod(at date: Date) -> Bool {
        let interval = interval(containingYearOrMonthOf: date)
        return interval.start <= date && date < interval.end
    }

    static func active(at date: Date) -> [Self] {
        allCases.filter { $0.isActive(at: date) }
    }

    func periodText(at date: Date) -> String {
        let interval = interval(containingYearOrMonthOf: date)
        guard interval.duration > 0 else { return "今月は開催しません" }
        let formatter = DateFormatter()
        formatter.calendar = Self.calendar
        formatter.timeZone = Self.calendar.timeZone
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "M月d日"
        let finalDay = Self.calendar.date(byAdding: .day, value: -1, to: interval.end)!
        return "\(formatter.string(from: interval.start))〜\(formatter.string(from: finalDay)) 23:59（日本時間）"
    }

    /// 同じおともは開催終了後も解決できるよう、全イベント分を常時保持する。
    static let companionByName: [String: LimitedGachaCompanion] = Dictionary(
        allCases.flatMap(\.companions).map { ($0.name, $0) },
        uniquingKeysWith: { first, _ in first }
    )

    var companions: [LimitedGachaCompanion] {
        switch self {
        case .setsubun:
            return Self.seasonal([
                ("赤鬼電太くん", "電太くん"), ("豆まき ポッケ", "荷運びネズミ ポッケ"),
                ("青鬼 コパ", "銅貨の精 コパ"), ("福招きのミケ", "値札ネコ ミケ"),
                ("鬼面のタマ", "そろばん職人 タマ"), ("青鬼の鍵師 キー坊", "鍵ねずみ キー坊"),
                ("福豆箱のミム", "宝箱ミミック ミム"), ("福を運ぶロックン", "錠前ガメ ロックン"),
                ("梅の巫女 シグナ", "契約の魔術師 シグナ"), ("鬼姫 ルビー", "宝石の精 ルビー"),
                ("福の神 アウル", "黄金の取引師 アウル"), ("鬼大将 グラン", "ギルドの創始者 グラン"),
                ("鬼角の秘宝竜 アウレリア", "秘宝竜 アウレリア")
            ])
        case .sakura:
            return Self.seasonal([
                ("新入生電太くん", "電太くん"), ("通学中のポッケ", "荷運びネズミ ポッケ"),
                ("新入生 リン", "見習い商人 リン"), ("桜色の制服のミケ", "値札ネコ ミケ"),
                ("そろばん部のタマ", "そろばん職人 タマ"), ("鑑定の先生 ルーペ", "鑑定士 ルーペ"),
                ("桜の銀鍵 シルカ", "銀鍵の精 シルカ"), ("新学期のロックン", "錠前ガメ ロックン"),
                ("魔法の先生 シグナ", "契約の魔術師 シグナ"), ("桜花の守護者 サフィ", "蒼玉の守護者 サフィ"),
                ("花見商人 マルカ", "百市の大商人 マルカ"), ("卒業生 セイラ", "封印師 セイラ"),
                ("桜の女王 オパール", "七色宝冠の女王 オパール")
            ])
        case .rainySeason:
            return Self.seasonal([
                ("雨の日の電太くん", "電太くん"), ("葉っぱ帽子のコパ", "銅貨の精 コパ"),
                ("雨合羽のリン", "見習い商人 リン"), ("雨傘のミケ", "値札ネコ ミケ"),
                ("雨宿りのバルド", "旅する行商人 バルド"), ("長靴のキー坊", "鍵ねずみ キー坊"),
                ("あじさい箱のミム", "宝箱ミミック ミム"), ("葉傘のロックン", "錠前ガメ ロックン"),
                ("あじさいの魔女 シグナ", "契約の魔術師 シグナ"), ("雨粒の守護者 サフィ", "蒼玉の守護者 サフィ"),
                ("虹色マントのアウル", "黄金の取引師 アウル"), ("あじさいの番人 ゴルム", "金庫番 ゴルム"),
                ("虹の秘宝竜 アウレリア", "秘宝竜 アウレリア")
            ])
        case .tanabata:
            return Self.seasonal([
                ("七夕の電太くん", "電太くん"), ("短冊運びのポッケ", "荷運びネズミ ポッケ"),
                ("星飾りのコパ", "銅貨の精 コパ"), ("星祭りのリン", "見習い商人 リン"),
                ("星を探すルーペ", "鑑定士 ルーペ"), ("星の鍵師 キー坊", "鍵ねずみ キー坊"),
                ("天の川のシルカ", "銀鍵の精 シルカ"), ("願い箱のミム", "宝箱ミミック ミム"),
                ("星織りのルビー", "宝石の精 ルビー"), ("星を食べるコインドラ", "金貨を喰らう竜 コインドラ"),
                ("星夜の大商人 マルカ", "百市の大商人 マルカ"), ("星空の騎士 アイゼン", "千年金庫の騎士 アイゼン"),
                ("織姫 オパール", "七色宝冠の女王 オパール")
            ])
        case .summerFestival:
            return Self.seasonal([
                ("はっぴ姿の電太くん", "電太くん"), ("提灯持ちのポッケ", "荷運びネズミ ポッケ"),
                ("屋台のリン", "見習い商人 リン"), ("りんご飴のミケ", "値札ネコ ミケ"),
                ("お祭り会計係 タマ", "そろばん職人 タマ"), ("うちわ売りのバルド", "旅する行商人 バルド"),
                ("縁日の行商人 ラクダン", "キャラバン隊長 ラクダン"), ("金魚すくいのロックン", "錠前ガメ ロックン"),
                ("花火の魔術師 シグナ", "契約の魔術師 シグナ"), ("りんご飴のルビー", "宝石の精 ルビー"),
                ("祭りの取引師 アウル", "黄金の取引師 アウル"), ("太鼓打ちのグラン", "ギルドの創始者 グラン"),
                ("祭りの秘宝竜 アウレリア", "秘宝竜 アウレリア")
            ])
        case .halloween:
            return Self.seasonal([
                ("かぼちゃ電太くん", "電太くん"), ("おばけ ポッケ", "荷運びネズミ ポッケ"),
                ("コウモリ コパ", "銅貨の精 コパ"), ("黒魔女 ミケ", "値札ネコ ミケ"),
                ("ミイラ タマ", "そろばん職人 タマ"), ("夜の鍵師 キー坊", "鍵ねずみ キー坊"),
                ("お菓子箱のミム", "宝箱ミミック ミム"), ("かぼちゃの番人 ゴルム", "金庫番 ゴルム"),
                ("月夜の魔女 シグナ", "契約の魔術師 シグナ"), ("幽霊姫 サフィ", "蒼玉の守護者 サフィ"),
                ("吸血鬼 マルカ", "百市の大商人 マルカ"), ("闇夜の騎士 アイゼン", "千年金庫の騎士 アイゼン"),
                ("お菓子をねらうコインドラ", "金貨を喰らう竜 コインドラ")
            ])
        case .christmas:
            return Self.seasonal([
                ("サンタ電太くん", "電太くん"), ("プレゼント係のポッケ", "荷運びネズミ ポッケ"),
                ("トナカイ リン", "見習い商人 リン"), ("聖夜のミケ", "値札ネコ ミケ"),
                ("小人のタマ", "そろばん職人 タマ"), ("雪国の鍵師 キー坊", "鍵ねずみ キー坊"),
                ("贈り物の箱 ミム", "宝箱ミミック ミム"), ("ツリーを運ぶロックン", "錠前ガメ ロックン"),
                ("聖夜の魔術師 シグナ", "契約の魔術師 シグナ"), ("キャンディー売りのルビー", "宝石の精 ルビー"),
                ("聖夜の取引師 アウル", "黄金の取引師 アウル"), ("サンタの親方 グラン", "ギルドの創始者 グラン"),
                ("聖夜の秘宝竜 アウレリア", "秘宝竜 アウレリア")
            ])
        case .divineFestival:
            // 極煌祭は全員が新規キャラクター。既存のおとも名・画像を再利用しない。
            return [
                .init("帳簿の精 ブッキ", nil, .superRare, 1000, 105, 520),
                .init("貯金ぶた チャリン", nil, .superRare, 1000, 110, 540),
                .init("インクの精 スミィ", nil, .superRare, 1000, 120, 520),
                .init("レシートうさぎ レシカ", nil, .superRare, 1000, 105, 520),
                .init("両替リス ゼニカ", nil, .superRare, 1000, 110, 500),
                .init("配達インコ フーミ", nil, .superRare, 1000, 120, 520),
                .init("がまぐちガニ ガマル", nil, .superRare, 1000, 100, 560),
                .init("はんこ職人 ペタン", nil, .superRare, 1000, 110, 520),
                .init("天びんの精 ツリア", nil, .ultraRare, 490, 210, 720),
                .init("銀の金庫ゾウ ゾルド", nil, .ultraRare, 490, 220, 680),
                .init("レジの番人 レジオン", nil, .ultraRare, 490, 215, 700),
                .init("万年筆の孔雀 ペンナ", nil, .ultraRare, 490, 225, 660),
                .init("決算の白鹿 シメル", nil, .legendRare, 15, 600, 900),
                .init("金塊の黒豹 インゴ", nil, .legendRare, 15, 520, 1050),
                .init("元帳の不死鳥 リブリオ", nil, .highest, 10, 700, 1300)
            ]
        }
    }

    private static func seasonal(_ names: [(String, String?)]) -> [LimitedGachaCompanion] {
        precondition(names.count == 13)
        // 10000ウェイト = 100%。
        // レジェンド2体で0.3%、最高レア1体で0.1%。
        let tiers: [(LimitedGachaTier, Int, Int, Int)] = [
            (.rare, 1890, 40, 300), (.rare, 1890, 45, 310),
            (.rare, 1890, 50, 320), (.rare, 1890, 55, 330),
            (.superRare, 500, 80, 400), (.superRare, 500, 85, 380),
            (.superRare, 500, 90, 420), (.superRare, 500, 75, 440),
            (.ultraRare, 200, 130, 630), (.ultraRare, 200, 180, 450),
            (.legendRare, 15, 500, 550), (.legendRare, 15, 370, 850),
            (.highest, 10, 580, 1050)
        ]
        return zip(names, tiers).map { names, tier in
            LimitedGachaCompanion(names.0, names.1, tier.0, tier.1, tier.2, tier.3)
        }
    }
}

/// 起動し直した場合も直前と違う組み合わせを表示する。
enum LimitedGachaArtworkRotation {
    static func next(for event: LimitedGachaEvent, defaults: UserDefaults = .standard) -> Int {
        let key = "limitedGacha.lastGroup.\(event.id)"
        let previous = defaults.object(forKey: key) as? Int
        let candidates = (0..<event.artworkCount).filter { $0 != previous }
        let selected = candidates.randomElement() ?? 0
        defaults.set(selected, forKey: key)
        return selected
    }
}

enum LimitedGachaTier: Int {
    case rare, superRare, ultraRare, legendRare, highest
}

struct LimitedGachaCompanion {
    let name: String
    /// nil は完全オリジナル。元のおとも画像を仮表示して別キャラに見せない。
    let baseCompanionName: String?
    let tier: LimitedGachaTier
    let weight: Int
    var rateText: String { String(format: "%.2f%%", Double(weight) / 100) }
    let attack: Int
    let health: Int

    init(_ name: String, _ baseCompanionName: String?, _ tier: LimitedGachaTier, _ weight: Int, _ attack: Int, _ health: Int) {
        self.name = name
        self.baseCompanionName = baseCompanionName
        self.tier = tier
        self.weight = weight
        self.attack = attack
        self.health = health
    }
}
