#if DEBUG || BASICS_COURSE
import SwiftUI

// 簿記版「基礎から学ぶ」をIT版の実装に接続するための部品。
// IT版の QuestScreen（Firebaseの画面計測）・ProgressionReward（報酬キュー）は簿記版に無いため、
// ここで同じ形の窓口だけを用意し、本番の接続先は BasicsRewardPolicy に集める。

extension InitialTutorialLaunchGate {
    /// IT版と同じ起動引数。導入レッスンの確認用で、進捗を保存しない。
    static let previewLesson = ProcessInfo.processInfo.arguments.contains("-PreviewOpeningLesson")
}

// MARK: - 画面の識別（IT版 QuestScreen の基礎コース部分）

/// IT版では画面計測（itQuiz の Firebase）に送っていた識別子。簿記版では送信先を持たず、
/// WebKit から届く値の検証と、今後の計測の接続点としてだけ使う。
enum BasicsQuestScreen: String, CaseIterable {
    case home
    case basicsAreas, basicsPath, basicsGuide, basicsQuestion
    case basicsBoss, basicsRetry, basicsExplanation, basicsClear
    case basicsGameOver, basicsReview, basicsReviewAnswer, basicsReviewClear
    case basicsTreasure, basicsFlow, basicsFinish, basicsStamina
    case basicsMenu

    var isBasics: Bool { rawValue.hasPrefix("basics") }

    var usesLessonNumber: Bool {
        switch self {
        case .basicsGuide, .basicsQuestion, .basicsBoss, .basicsRetry,
             .basicsExplanation, .basicsClear, .basicsGameOver: return true
        default: return false
        }
    }
}

/// A stable screen key plus a bounded public lesson number.
struct BasicsQuestDestination: Equatable {
    let screen: BasicsQuestScreen
    let key: String

    init(_ screen: BasicsQuestScreen) {
        self.screen = screen
        key = screen.rawValue
    }

    init?(courseKey: String) {
        let fields = courseKey.split(separator: ":", omittingEmptySubsequences: false)
        guard let name = fields.first, let screen = BasicsQuestScreen(rawValue: String(name)), screen.isBasics else { return nil }
        if screen.usesLessonNumber {
            // 1エリアの最大レッスン数（導入1＋8チャプター×2）。
            guard fields.count == 2, let number = Int(fields[1]), (1...17).contains(number),
                  String(number) == fields[1] else { return nil }
        } else if fields.count != 1 { return nil }
        self.screen = screen
        key = courseKey
    }
}

extension View {
    /// IT版の `.questDestination` に当たる。簿記版には画面計測が無いので表示は変えない。
    func basicsQuestDestination(_ destination: BasicsQuestDestination) -> some View {
        self
    }
}

// MARK: - 教材の配置（content/manifest.json）

/// ネイティブ側が知る必要のある教材の配置。中身（問題・説明）は JavaScript 側だけが持つ。
struct BasicsCourseManifest: Decodable {
    /// 各エリアのチャプター枠（IT版と同じ。保存IDと宝箱の番号を固定する）。
    static let slots = [8] + Array(repeating: 5, count: 11)
    static let folderName = "BokiBasics"

    let exam: String
    let opening: Bool
    let chapters: [Int]

    static let shared: BasicsCourseManifest = {
        guard let folder = Bundle.main.url(forResource: folderName, withExtension: "bundle"),
              let data = try? Data(contentsOf: folder.appendingPathComponent("content/manifest.json")),
              let manifest = try? JSONDecoder().decode(BasicsCourseManifest.self, from: data),
              manifest.chapters.count == slots.count else {
            return BasicsCourseManifest(exam: "日商簿記3級", opening: false, chapters: Array(repeating: 0, count: slots.count))
        }
        return manifest
    }()

    /// 書かれているチャプター数（枠を超えた分は表示されない）。
    func chapterCount(area: Int) -> Int {
        guard Self.slots.indices.contains(area) else { return 0 }
        return min(max(0, chapters[area]), Self.slots[area])
    }

    func firstGroup(area: Int) -> Int { Self.slots.prefix(area).reduce(0, +) }
}

// MARK: - 報酬（開発中は付与しない）

/// 宝箱1つ分の報酬。IT版 ProgressionReward のうち宝箱が使う項目だけを持つ。
struct BasicsTreasureReward: Equatable {
    let id: String
    let userID: String
    let coins: Int
    let items: [InventoryReward]

    init?(id: String, userID: String, coins: Int, items: [InventoryReward]) {
        guard !id.isEmpty, !userID.isEmpty, coins >= 0, items.allSatisfy({ $0.amount > 0 }) else { return nil }
        self.id = id
        self.userID = userID
        self.coins = coins
        self.items = items
    }
}

/// 「基礎から学ぶ」の報酬を本番のアカウントへ渡すかどうかを一か所で決める。
///
/// 第1段階（サンプル教材）では本番の報酬を付与しない:
/// - レッスンクリアのコイン・ユーザー経験値・おとも経験値: WebKit に `courseClear` を登録しないため、
///   クリア画面に報酬行が出ず、どこにも保存されない（IT版の導入レッスン確認用と同じ扱い）。
/// - 宝箱: 開封の演出と「受け取り済み」の進捗だけを保存し、コインやアイテムは付与しない。
///
/// 本番に接続するときの接続先（次の工程）:
/// - 宝箱: `AuthManager.grantRewardBundle(idempotencyKey:coinAmount:itemRewards:completion:)`（受領IDで重複を防ぐ）
/// - レッスンクリア: コイン・経験値は同じく `grantRewardBundle` と `addExperience`、
///   おとも経験値は `QuestParityStoryGrowthQueue`（`AuthManager.enqueueQuizReward`）
enum BasicsRewardPolicy {
    static let grantsProductionRewards = false

    /// 開封の記録を許可するか。本番接続前は付与せずに true を返す（演出と進捗の確認用）。
    @MainActor
    static func claimTreasure(_ reward: BasicsTreasureReward) -> Bool {
        guard AuthManager.shared.currentUserId == reward.userID else { return false }
        guard grantsProductionRewards else { return true }
        // 本番接続は次の工程で実装する。誤って有効にしても付与しない。
        return false
    }
}
#endif
