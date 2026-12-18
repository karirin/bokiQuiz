import Foundation

struct AppUpdate: Identifiable {
    struct Feature: Identifiable {
        let id: String
        let symbol: String
        let title: String
        let message: String
        var notice: String? = nil
    }

    let id: String
    let version: String?
    let title: String
    let introduction: String
    let features: [Feature]

    var categoryLabel: String {
        version.map { "バージョン \($0)" } ?? "期間限定ガチャ"
    }

    private static func eventUpdates(at date: Date) -> [AppUpdate] {
        LimitedGachaEvent.active(at: date).map { event in
            let start = event.interval(containingYearOrMonthOf: date).start
            return AppUpdate(
                id: "limited-gacha-\(event.id)-\(Int64(start.timeIntervalSince1970))",
                version: nil, title: event.title,
                introduction: "ガチャ画面で期間限定のおともが\(event.companions.count)体登場しています。",
                features: [
                    Feature(id: "period", symbol: "calendar", title: "開催期間",
                            message: event.periodText(at: date)),
                    Feature(id: "cost", symbol: event.symbol, title: "必要なコイン",
                            message: "1回\(event.coinCost.formatted())コイン、5連で\((event.coinCost * 5).formatted())コインです。ガチャを引く前に提供割合を確認できます。")
                ]
            )
        }
    }

    static func homeUpdates(at date: Date) -> [AppUpdate] { eventUpdates(at: date) + [latest] }
    static func history(at date: Date) -> [AppUpdate] { eventUpdates(at: date) + history }

    // 公開済みのお知らせは残し、新しい更新を先頭に追加する。
    // 公開日が決まるまでは、案内に日付を表示しない。
    static let history: [AppUpdate] = [
        AppUpdate(
            id: "10.5-weakness-recovery",
            version: "10.5",
            title: "苦手問題を少しずつ克服しよう！",
            introduction: "ホームと学習モードから「苦手克服」を使えるようになりました。",
            features: [
                Feature(
                    id: "review", symbol: "arrow.counterclockwise", title: "まちがえた問題を日を空けて復習",
                    message: "翌日・正解から3日後・7日後に解き直し、3回正解すると克服した問題として記録されます。無料で1日5問、プレミアムでは問題数の制限なく利用できます。"
                ),
                Feature(
                    id: "themes", symbol: "book.fill", title: "簿記の10テーマを練習",
                    message: "仕訳のルール・貸倒引当金・売上原価などを、説明・3問の練習・後日のおさらいで学べます。最初に選んだ1テーマは無料で、ほかのテーマは説明を読むところからプレミアムが必要です。"
                ),
                Feature(
                    id: "mastery", symbol: "checkmark.seal.fill", title: "克服図鑑で成長を確認",
                    message: "克服した問題とマスターしたテーマを振り返れます。プレミアムでは、苦手分野の集中特訓と全10テーマを利用できます。"
                )
            ]
        ),
        AppUpdate(
            id: "1.8-daily-learning-analysis",
            version: "1.8",
            title: "毎日の学習がもっと続けやすく！",
            introduction: "いつも簿記クエストで学んでいただきありがとうございます。今回のアップデートで追加した機能と、準備中の機能をご紹介します。",
            features: [
                Feature(
                    id: "daily", symbol: "sun.max.fill", title: "「今日の3問」が登場！",
                    message: "ホーム画面から、毎日3問だけサクッと学習できます。間違えた問題は「今日の復習」で解き直せます。"
                ),
                Feature(
                    id: "analysis", symbol: "chart.bar.fill", title: "学習分析をリニューアル",
                    message: "仕訳・帳簿・決算・原価計算の分野ごとに、正答率や学習の記録、次におすすめの分野を確認できるようになりました。"
                ),
                Feature(
                    id: "learning", symbol: "gauge.with.dots.needle.33percent", title: "学習モードに正答率を表示",
                    message: "日商簿記3級・2級などのコースごとに、これまでの正答率がひと目でわかります。"
                ),
                Feature(
                    id: "account", symbol: "icloud.and.arrow.up.fill", title: "Apple IDでデータを引き継げます",
                    message: "設定の「データの引き継ぎ（Apple ID）」から連携しておくと、機種変更のときも学習データを引き継げます。"
                ),
                Feature(
                    id: "recovery", symbol: "checkmark.seal.fill", title: "苦手克服モードを準備中",
                    message: "仕訳のルールや売上原価など、簿記の苦手なテーマを説明・練習問題・日を空けたおさらいで学べるモードを準備しています。",
                    notice: "公開まで、もうしばらくお待ちください。"
                )
            ]
        )
    ]

    static var latest: AppUpdate { history[0] }
}

enum AppUpdateReadState {
    static let storageKey = "appUpdates.readIDs.v1"
    static let automaticPresentationKey = "appUpdates.lastAutomaticallyPresentedID.v1"
    static let automaticPresentationIDsKey = "appUpdates.automaticallyPresentedIDs.v1"

    static func nextAutomaticUpdate(at date: Date, readIDs: Data, presentedIDs: Data,
                                    legacyPresentedID: String) -> AppUpdate? {
        AppUpdate.homeUpdates(at: date).first {
            $0.id != legacyPresentedID
                && !contains($0.id, in: readIDs)
                && !contains($0.id, in: presentedIDs)
        }
    }

    static func contains(_ id: String, in data: Data) -> Bool {
        ids(in: data).contains(id)
    }

    static func markingRead(_ id: String, in data: Data) -> Data {
        let updated = Set(ids(in: data)).union([id]).sorted()
        return (try? JSONEncoder().encode(updated)) ?? data
    }

    private static func ids(in data: Data) -> [String] {
        (try? JSONDecoder().decode([String].self, from: data)) ?? []
    }
}
