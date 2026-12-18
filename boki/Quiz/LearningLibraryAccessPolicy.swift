import Foundation

/// ブックマークの無料枠と、用語集の無料公開範囲。
enum LearningLibraryAccessPolicy {
    static let freeBookmarkLimit = 10

    /// 基本の50語を固定IDで無料公開する。
    static let freeGlossaryTermIDs: Set<String> = [
"boki.001", "boki.002", "boki.003", "boki.004", "boki.005", "boki.006", "boki.007", "boki.008", "boki.009", "boki.010", "boki.011", "boki.012", "boki.013", "boki.014", "boki.015", "boki.016", "boki.017", "boki.018", "boki.019", "boki.020", "boki.021", "boki.022", "boki.023", "boki.024", "boki.025", "boki.026", "boki.027", "boki.028", "boki.029", "boki.030", "boki.031", "boki.032", "boki.033", "boki.034", "boki.035", "boki.036", "boki.037", "boki.038", "boki.039", "boki.040", "boki.041", "boki.042", "boki.043", "boki.044", "boki.045", "boki.046", "boki.048", "boki.059", "boki.061", "boki.064"
    ]

    static func canToggleBookmark(count: Int, isBookmarked: Bool, subscribed: Bool) -> Bool {
        isBookmarked || subscribed || count < freeBookmarkLimit
    }

    static func canReadTerm(_ id: String, subscribed: Bool) -> Bool {
        subscribed || freeGlossaryTermIDs.contains(id)
    }
}
