import Foundation

/// One immutable continuation is used to explain the next step and resume that same account's work.
struct QuestParityPaywallContext: Equatable {
    let userID: String
    let completedCount: Int
    let remainingCount: Int
    let nextTopic: String
    func canResume(currentUserID: String?, subscribed: Bool) -> Bool {
        subscribed && !userID.isEmpty && currentUserID == userID && completedCount > 0 && remainingCount > 0
    }
    var eyebrow: String { "今日の無料分\(completedCount)問を復習しました" }
    var headline: String { "残り\(remainingCount)問を続けて復習する" }
    var detail: String { "次は「\(nextTopic)」の問題です。プレミアムでは1日の問題数に制限がありません。" }
}
