#!/usr/bin/env python3
'''Run the actual home speech and topic policies without UIKit, StoreKit or network calls.'''
from pathlib import Path
import re, subprocess, tempfile
ROOT = Path(__file__).resolve().parents[1]
APP = 'boki'
SOURCE = ROOT / 'boki'

def declaration(text, marker):
    start = text.index(marker); brace = text.index('{', start); depth = 1; end = brace + 1
    while depth:
        if text[end] == '{': depth += 1
        elif text[end] == '}': depth -= 1
        end += 1
    return text[start:end]

style = 'SchoolHomeSpeechStyle' if APP == 'koukou' else 'HomeOtomoSpeechStyle'
topic = 'SchoolHomeStudyTopic' if APP == 'koukou' else 'HomeOtomoStudyTopic'
if APP == 'koukou':
    text = (SOURCE / 'SchoolHomeMenuView.swift').read_text()
    bank = declaration(text, 'enum SchoolHomeSpeechStyle:') + '\n' + declaration(text, 'enum SchoolHomeStudyTopic:') + '\n' + declaration(text, 'extension SchoolHomeSpeechStyle {')
    policy = (SOURCE / 'LearningProgressModels.swift').read_text()
    limitType = 'SchoolLearningEnrichment'
elif APP == 'takken':
    bank = (SOURCE / 'Design/Home/HomeOtomoSpeechStyle.swift').read_text()
    policy = (SOURCE / 'Learning/StudyModels.swift').read_text()
    limitType = 'StudyAccessPolicy'
else:
    home = SOURCE / 'App/HomeH1' if APP == 'boki' else SOURCE
    bank = (home / 'HomeOtomoSpeechStyle.swift').read_text()
    bank += '\n' + (home / 'HomeOtomoSuggestion.swift').read_text()
    bank += '\n' + (home / 'HomeOtomoLines.swift').read_text()
    bank += '\n' + (SOURCE / ('Quiz/HomeLearningActivity.swift' if APP == 'boki' else 'HomeLearningActivity.swift')).read_text()
    policy = (SOURCE / ('Quiz/LearningLibraryAccessPolicy.swift' if APP == 'boki' else 'LearningLibrary.swift' if APP == 'drill' else 'LearningLibraryAccessPolicy.swift')).read_text()
    limitType = 'LearningLibraryAccessPolicy'
limit = re.search(r'static let freeBookmarkLimit = (\d+)', policy).group(1)
stubs = '''\nimport Foundation
struct QuizQuestion: Equatable { let question: String }
enum InitialPracticeContent {
    static let questions: [QuizQuestion] = []
    static let reviewTopics: [String] = []
}
struct DailyQuickQuizProgress: Equatable {
    let questionCount: Int
    let answeredCount: Int
    static let notStarted = Self(questionCount: 3, answeredCount: 0)
    var isCompleted: Bool { answeredCount >= questionCount }
}
struct DailyLearningState { let answeredCount: Int; var isCompleted: Bool { answeredCount >= 3 } }
enum LearningEntryContext { enum Activity { case review, quickQuiz, scheduledReview } }
'''
stubs += '\nenum ' + limitType + ' { static let freeBookmarkLimit = ' + limit + ' }\n'
if APP == 'boki':
    week = (SOURCE / 'Quiz/OtomoWeekExperiment.swift').read_text()
    for marker in ['enum OtomoWeekTaskKind:', 'struct OtomoWeekOffer:']:
        bank += '\n' + declaration(week, marker)
    bank += '\n' + (SOURCE / 'Gacha/LimitedGachaEvent.swift').read_text()
# Compile the production selector and milestone predicate against a small glossary fixture.
model = (SOURCE / 'QuestParity/QuestParityHomeSuggestions.swift').read_text()
bank += '\n' + declaration(model, 'struct QuestParityHomeTermQuiz:')
bank += '\nenum QuestParityHomePresentation { ' + declaration(model, 'nonisolated static func isMilestone(').replace('nonisolated ', '') + ' }\n'
stubs += '''
struct QuestParityGlossaryTerm { let id: String; let summary: String; let isFree: Bool }
enum QuestParityGlossary {
    static let all: [QuestParityGlossaryTerm] = [
        .init(id: "free-b", summary: "無料の用語B", isFree: true),
        .init(id: "paid-a", summary: "有料の用語", isFree: false),
        .init(id: "free-a", summary: "無料の用語A", isFree: true)
    ]
}
'''

checks = r'''
@main enum OtomoCommentsTests {
    static func main() {
        var count = 0
        func check(_ ok: @autoclosure () -> Bool, _ message: String) {
            precondition(ok(), message); count += 1
        }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Tokyo")!
        let date = calendar.date(from: DateComponents(year: 2026, month: 10, day: 31, hour: 14))!
        check(STYLE.allCases.count == 12, "12口調を用意する")
        let configuredNames = STYLE.stylesByName
        check(!configuredNames.isEmpty, "キャラクターに口調が割り当てられている")
        for (name, voice) in configuredNames {
            check(STYLE.forOtomo(named: name) == voice, "名前から正しい口調を選ぶ")
        }

        // 表示時だけでなく、タップ時の再判定にも使う実際の条件を検証する。
        for subscribed in [false, true] {
            for resolved in [false, true] {
                for initial in [false, true] {
                    for remaining in [0, 1, 5] {
                        for due in [0, 1, 20] {
                            let offer = TOPIC.shouldOfferMoreReview(isSubscribed: subscribed,
                                hasResolvedSubscription: resolved, isInitialPractice: initial,
                                freeRemaining: remaining, remainingReviewCount: due)
                            check(offer == (!subscribed && resolved && !initial && remaining == 0 && due > 0),
                                  "無料分完了・残問あり・未加入確認済みのときだけ追加復習へ誘う")
                        }
                    }
                }
            }
        }
        check(TOPIC.moreReview.actionTitle == "復習問題を解く", "プラン説明ではなく演習のボタンにする")
        check(TOPIC.fullGlossary.actionTitle == "すべての用語を読む", "用語も学習の行動を案内する")
        check(!TOPIC.bookmarks.requiresPremium && !TOPIC.glossary.requiresPremium, "無料の機能入口は保持する")

        var premiumDays = 0
        var topics: Set<TOPIC> = []
        for offset in 0..<42 {
            let day = calendar.date(byAdding: .day, value: offset, to: date)!
            let selected = TOPIC.daily(isSubscribed: false, date: day, calendar: calendar)
            topics.insert(selected)
            if selected.requiresPremium { premiumDays += 1 }
            check(selected == TOPIC.daily(isSubscribed: false, date: day.addingTimeInterval(3600), calendar: calendar), "同じ日の話題を維持する")
            check(!TOPIC.daily(isSubscribed: true, date: day, calendar: calendar).requiresPremium, "加入者に加入案内を表示しない")
        }
        check(premiumDays == 6, "加入案内は14日中2日")
        check(topics == Set(TOPIC.allCases.filter { $0 != .moreReview }), "追加復習以外の話題が日替わりで表示される")
        var voices: Set<String> = []
        for voice in STYLE.allCases {
            voices.insert(voice.lines(for: .quickQuiz, fallback: ["一緒に3問を学ぼう"])[0])
            for topic in TOPIC.allCases {
                for subscribed in [false, true] {
                    let lines = voice.studyLines(for: topic, isSubscribed: subscribed)
                    check(!lines.isEmpty, "各口調に案内がある")
                    for line in lines {
                        check(!line.isEmpty && line.count <= 24, "吹き出しの24文字以内: \(line)")
                        check(!line.contains("プレミアム"), "オトモはプラン説明ではなく学習へ誘う")
                    }
                }
                if topic == .unlimitedBookmarks {
                    check(topic.actionTitle == "保存枠を広げる", "無料保存を残し、枠の拡大へ誘う")
                }
            }
            for line in voice.learningChatter + voice.terminologyChatter {
                check(!line.isEmpty && line.count <= 24, "豆知識と雑談も24文字以内: \(line)")
            }
            for keyword in ["苦手", "ブックマーク", "用語"] {
                check(voice.learningChatter.contains { $0.contains(keyword) }, "全口調に学習の話題がある")
            }
        }
        check(voices.count == 12, "口調によって話し方が変わる")
        check(QuestParityHomeTermQuiz.rotating(0)?.rawValue == "free-a", "ID順で初日の無料用語を選ぶ")
        check(QuestParityHomeTermQuiz.rotating(1)?.rawValue == "free-b", "翌日は別の無料用語を選ぶ")
        check(QuestParityHomeTermQuiz.rotating(-1)?.rawValue == "free-b", "負の日付オフセットでも安全に循環する")
        check(QuestParityHomeTermQuiz.rotating(2)?.rawValue == "free-a", "周期を越えると先頭へ戻る")
        check(QuestParityHomePresentation.isMilestone(7) && !QuestParityHomePresentation.isMilestone(8), "節目の日だけ記録へ案内する")
        check(!QuestParityHomePresentation.isMilestone(0) && QuestParityHomePresentation.isMilestone(400), "未ログインと長期継続を区別する")
        EXTRA_CHECKS
        print("APP_NAME: \(count) home comment checks passed")
    }
}
'''.replace('STYLE', style).replace('TOPIC', topic).replace('APP_NAME', APP)
extra = ''
if APP not in ['koukou', 'takken']:
    if APP == 'drill':
        candidates = 'HomeOtomoSuggestion.candidates(initialPractice: false, daily: nil, dueCount: 0, needsName: true, isSubscribed: false, allowsPremiumTips: false, date: day, calendar: calendar)'
        initial = 'HomeOtomoSuggestion.candidates(initialPractice: true, daily: nil, dueCount: 0, needsName: false)'
        quick = '.quickQuiz(answered: 0)'
        resume = '.savedReview(count: 5, answered: 2)'
    else:
        candidates = 'HomeOtomoSuggestion.candidates(offersInitialPractice: false, learningActivities: [.quickQuiz(.notStarted)], scheduledReviewCount: 0, isSubscribed: false, needsNameRegistration: true, allowsPremiumTips: false, date: day, calendar: calendar)'
        initial = 'HomeOtomoSuggestion.candidates(offersInitialPractice: true, learningActivities: [], scheduledReviewCount: 0, isSubscribed: false)'
        quick = '.learning(.quickQuiz(.notStarted))'
        resume = '.learning(.' + ('savedITReview' if APP == 'boki' else 'savedReview') + '(.init(incorrectCount: 12, questionCount: 5, answeredCount: 2)))'
    extra = r'''
        for offset in 0..<14 {
            let day = calendar.date(byAdding: .day, value: offset, to: date)!
            let suggestions = CANDIDATES
            check(suggestions.first == QUICK, "今日の学習を優先する")
            check(suggestions.last == .registerName, "名前登録は最後に保つ")
            check(suggestions.filter { if case .studyTip = $0 { return true }; return false }.count == 1, "話題は1件のみ")
            check(!suggestions.contains { if case .studyTip(let t) = $0 { return t.requiresPremium }; return false }, "購入状態確認中は勧誘しない")
        }
        check(!INITIAL.contains { if case .studyTip = $0 { return true }; return false }, "初回体験中は話題を増やさない")

        let afterFreeReview = HomeOtomoSuggestion.candidates(offersInitialPractice: false, learningActivities: [], scheduledReviewCount: 8, isSubscribed: false, offersMoreReview: true)
        check(afterFreeReview == [.studyTip(.moreReview)], "無料復習終了後は追加演習の誘いを先に出す")
        check(!afterFreeReview.contains(.allDone), "問題が残っている日にすべて完了と伝えない")
        check(!HomeOtomoSuggestion.candidates(offersInitialPractice: true, learningActivities: [], scheduledReviewCount: 8, isSubscribed: false, offersMoreReview: true).contains(.studyTip(.moreReview)), "初回体験では追加復習に誘わない")

        for costume in LimitedGachaEvent.companionByName.values {
            if let base = costume.baseCompanionName {
                check(HomeOtomoSpeechStyle.forOtomo(named: costume.name) == HomeOtomoSpeechStyle.forOtomo(named: base), "衣装が変わっても口調は同じ")
            }
        }
        for (name, _) in HomeOtomoSpeechStyle.stylesByName {
            let ctx = HomeOtomoLineContext(date: date, otomoName: name, loginStreak: 7, calendar: calendar)
            let line = HomeOtomoLines.line(for: RESUME, isSubscribed: false, context: ctx)
            check(line.contains("3問"), "再開時は残り件数を伝える")
            let milestone = HomeOtomoLines.candidates(for: QUICK, isSubscribed: false, context: ctx)
            check(milestone.count == 1 && milestone[0].contains("7日連続"), "学習開始前は節目を優先する")
            for topic in HomeOtomoStudyTopic.allCases {
                let first = HomeOtomoLines.line(for: .studyTip(topic), isSubscribed: false, context: ctx)
                check(first == HomeOtomoLines.line(for: .studyTip(topic), isSubscribed: false, context: ctx), "同じ条件で開き直しても変わらない")
            }
        }
    '''.replace('CANDIDATES',candidates).replace('INITIAL',initial).replace('RESUME',resume).replace('QUICK',quick)
elif APP == 'takken':
    text = (SOURCE / 'Design/Home/HomeQuestComponents.swift').read_text()
    bank += '\n' + declaration(text, 'enum HomeStudySuggestion:') + '\n' + declaration(text, 'extension HomeStudySuggestion {')
    extra = '''
        let ctx = HomeOtomoLineContext(date: date, otomoName: "福鈴こま犬", loginStreak: 7, calendar: calendar)
        check(HomeStudySuggestion.daily(2).message(isSubscribed: false, context: ctx).contains("1問"), "宅建の途中再開も残数を伝える")
        check(HomeStudySuggestion.daily(0).message(isSubscribed: false, context: ctx).contains("7日連続"), "宅建でも節目を優先する")
        for topic in HomeOtomoStudyTopic.allCases {
            let line = HomeStudySuggestion.studyTip(topic).message(isSubscribed: false, context: ctx)
            check(!line.isEmpty && line.count <= 24, "宅建の画面で使うコメントも短く保つ")
        }
    '''
checks = checks.replace('EXTRA_CHECKS', extra)
with tempfile.TemporaryDirectory(prefix='otomo-comments-') as temp:
    p = Path(temp); swift = p / 'tests.swift'; exe = p / 'tests'
    swift.write_text(stubs + '\n' + bank + '\n' + checks)
    subprocess.run(['xcrun','swiftc','-parse-as-library',str(swift),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
