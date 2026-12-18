import Foundation

/// オトモの吹き出しで提案する「今やるべき学習」。1件ずつ表示する。
enum HomeOtomoSuggestion: Equatable, Identifiable {
    case initialPractice
    case firstWeek(OtomoWeekOffer)
    case learning(HomeLearningActivity)
    /// 今日の学習がすべて終わった日。ダンジョンへ誘う。
    case allDone
    /// 学習データを読み込む前（未ログインなど）。完了と誤って伝えず、学習モードへ案内する。
    case openLearningMode
    /// 名前が未登録。ヘッダーの導線は押しにくい位置にあるため、吹き出しからも登録できるようにする。
    case registerName
    case studyTip(HomeOtomoStudyTopic)
    case termQuiz(QuestParityHomeTermQuiz)
    case loginMilestone(Int)

    var id: String {
        switch self {
        case .firstWeek(let offer): return "otomo_week_\(offer.day)"
        case .initialPractice: return "initial_practice"
        case .learning(let activity): return activity.id
        case .allDone: return "all_done"
        case .openLearningMode: return "open_learning_mode"
        case .registerName: return "register_name"
        case .studyTip(let topic): return "study_tip_" + topic.rawValue
        case .termQuiz(let quiz): return "term_quiz_" + quiz.rawValue
        case .loginMilestone(let streak): return "login_milestone_\(streak)"
        }
    }

    var learningActivity: HomeLearningActivity? {
        if case .learning(let activity) = self { return activity }
        return nil
    }

    var title: String {
        switch self {
        case .firstWeek(let offer):
            switch offer.kind {
            case .retry: return "昨日の1問に再挑戦"
            case .newThree: return "今日の新しい3問"
            case .warmupOne: return "今日の1問"
            }
        case .initialPractice: return "はじめての3問"
        case .learning(let activity): return activity.title
        case .allDone: return "今日の学習は完了！"
        case .openLearningMode: return "学習モード"
        case .registerName: return "名前を登録しよう"
        case .studyTip(let topic): return topic.title
        case .termQuiz: return "用語クイズ"
        case .loginMilestone: return "連続ログイン"
        }
    }

    func message(isSubscribed: Bool) -> String {
        switch self {
        case .firstWeek(let offer):
            switch offer.kind {
            case .retry(let question):
                if let index = InitialPracticeContent.questions.firstIndex(where: { $0.question == question.question }) {
                    return "昨日の\(InitialPracticeContent.reviewTopics[index])の問題、もう一回やってみる？"
                }
                return "昨日まちがえた問題、一緒にもう一回やってみよう！"
            case .newThree: return "昨日は全問正解！ 今日は新しい3問、いってみよう！"
            case .warmupOne: return "おかえり！ 今日は1問から始めようか"
            }
        case .initialPractice:
            return "簿記の問題で、学習を体験してみよう！"
        case .learning(let activity):
            return activity.message(isSubscribed: isSubscribed)
        case .allDone:
            return "よくがんばったね！ダンジョンに行こう"
        case .openLearningMode:
            return "好きな分野の問題で学習しよう！"
        case .registerName:
            return "ランキングなどに表示される名前を決めよう！"
        case .studyTip(let topic): return topic.message
        case .termQuiz(let quiz): return quiz.question
        case .loginMilestone(let streak): return "\(streak)日連続！学習の記録を見てみよう！"
        }
    }

    var actionTitle: String {
        switch self {
        case .firstWeek(let offer):
            switch offer.kind {
            case .retry: return "この1問に再挑戦"
            case .newThree: return "新しい3問に挑戦"
            case .warmupOne: return "1問やってみる"
            }
        case .initialPractice:
            return "はじめての3問"
        case .learning(let activity):
            switch activity {
            case .savedITReview:
                return "復習する（残り\(activity.remainingCount)問）"
            case .quickQuiz:
                return activity.answeredCount > 0 ? "続きから（残り\(activity.remainingCount)問）" : "3問に挑戦"
            case .scheduledReview(let count):
                return "苦手克服へ（\(count)問）"
            }
        case .allDone:
            return "ダンジョンへ"
        case .openLearningMode:
            return "学習モードへ"
        case .registerName:
            return "名前を登録する"
        case .studyTip(let topic): return topic.actionTitle
        case .termQuiz: return "答えを確認する"
        case .loginMilestone: return "学習の記録を見る"
        }
    }

    /// 初回練習 → 既存の今日の学習 → 苦手克服の順に並べる。候補がない日は完了の提案にする。
    /// 名前登録は学習の邪魔をしないよう、いつも最後に置く。
    static func candidates(
        offersInitialPractice: Bool,
        learningActivities: [HomeLearningActivity],
        scheduledReviewCount: Int,
        isSubscribed: Bool,
        needsNameRegistration: Bool = false,
        allowsPremiumTips: Bool = true,
        offersMoreReview: Bool = false,
        loginStreak: Int = 0,
        date: Date = Date(),
        calendar: Calendar = .current
    ) -> [HomeOtomoSuggestion] {
        let showsMoreReview = offersMoreReview && !offersInitialPractice && !isSubscribed && allowsPremiumTips
        var suggestions: [HomeOtomoSuggestion] = []
        if offersInitialPractice { suggestions.append(.initialPractice) }
        suggestions += learningActivities.filter { !$0.isCompleted }.map(HomeOtomoSuggestion.learning)
        // 苦手克服は学習モードの「苦手克服」と同じ画面へ進む。H-1では吹き出しの最後の候補にする。
        let includesScheduledReview = learningActivities.contains {
            if case .scheduledReview = $0 { return true }
            return false
        }
        if isSubscribed && scheduledReviewCount > 0 && !includesScheduledReview {
            suggestions.append(.learning(.scheduledReview(count: scheduledReviewCount)))
        }
        if showsMoreReview { suggestions.append(.studyTip(.moreReview)) }
        if suggestions.isEmpty { suggestions.append(.allDone) }
        if !offersInitialPractice && !showsMoreReview {
            suggestions.append(.studyTip(.daily(isSubscribed: isSubscribed || !allowsPremiumTips, date: date, calendar: calendar)))
        }
        if !offersInitialPractice && !showsMoreReview {
            let day = calendar.ordinality(of: .day, in: .era, for: date) ?? 0
            if let quiz = QuestParityHomeTermQuiz.rotating(day) { suggestions.append(.termQuiz(quiz)) }
            if QuestParityHomePresentation.isMilestone(loginStreak) { suggestions.append(.loginMilestone(loginStreak)) }
        }
        if needsNameRegistration { suggestions.append(.registerName) }
        return suggestions
    }
}

/// 学習の話題とボタンの行き先を一致させる。無料で使える範囲を有料限定とは案内しない。
enum HomeOtomoStudyTopic: String, CaseIterable, Identifiable {
    case weakness, bookmarks, glossary, unlimitedBookmarks, fullGlossary, moreReview

    var id: String { rawValue }

    var requiresPremium: Bool { self == .unlimitedBookmarks || self == .fullGlossary || self == .moreReview }

    var title: String {
        switch self {
        case .weakness: return "苦手分野のヒント"
        case .bookmarks: return "ブックマークを活用"
        case .glossary: return "用語をひとつ覚えよう"
        case .unlimitedBookmarks: return "気になる問題を残そう"
        case .moreReview: return "無料の復習は達成！"
        case .fullGlossary: return "用語をもっと学ぼう"
        }
    }

    var message: String {
        switch self {
        case .weakness: return "苦手なテーマは、説明からひとつずつ学ぼう！"
        case .bookmarks: return "気になる問題はブックマークして、あとで解き直そう！"
        case .glossary: return "知らない言葉は用語集で調べてみよう！"
        case .unlimitedBookmarks: return "復習したい問題を、もっとまとめて残そう！"
        case .moreReview: return "いい調子！もっと復習問題を解こう！"
        case .fullGlossary: return "すべての用語の解説で、もっと理解を深めよう！"
        }
    }

    var actionTitle: String {
        switch self {
        case .weakness: return "苦手克服へ"
        case .bookmarks: return "ブックマークを見る"
        case .glossary: return "用語集を開く"
        case .unlimitedBookmarks: return "保存枠を広げる"
        case .fullGlossary: return "すべての用語を読む"
        case .moreReview: return "復習問題を解く"
        }
    }

    /// 復習の無料枠を使い切り、実際に次の問題が残っているときだけ追加する。
    static func shouldOfferMoreReview(isSubscribed: Bool, hasResolvedSubscription: Bool,
                                     isInitialPractice: Bool, freeRemaining: Int, remainingReviewCount: @autoclosure () -> Int) -> Bool {
        hasResolvedSubscription && !isSubscribed && !isInitialPractice
            && freeRemaining == 0 && remainingReviewCount() > 0
    }

    static func daily(isSubscribed: Bool, date: Date, calendar: Calendar) -> Self {
        let day = calendar.dateComponents([.day], from: Date(timeIntervalSince1970: 0),
                                          to: calendar.startOfDay(for: date)).day ?? 0
        let cycle = ((day % 14) + 14) % 14
        // 加入案内は未加入者だけに14日中2日。残りは無料でも試せる学習の話題。
        if !isSubscribed {
            if cycle == 0 { return .unlimitedBookmarks }
            if cycle == 7 { return .fullGlossary }
        }
        let topics: [Self] = [.weakness, .bookmarks, .glossary]
        return topics[((day % topics.count) + topics.count) % topics.count]
    }
}
