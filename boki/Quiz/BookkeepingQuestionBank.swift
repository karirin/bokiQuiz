import SwiftUI

/// 簿記の問題は各カテゴリ画面の配列を正とし、苦手克服や分析からも同じ配列を参照する。
enum BookkeepingQuestionBank {
    private static let binding = Binding.constant(false)
    /// 3級 仕訳
    static let basic = QuizITBasicList(isPresenting: binding).quizBeginnerList
    /// 3級 帳簿・伝票
    static let strategy = QuizITStrategyListView(isPresenting: binding).quizBeginnerList
    /// 3級 決算
    static let technology = QuizITTechnologyListView(isPresenting: binding).quizBeginnerList
    /// 2級工業 標準原価・CVP分析
    static let management = QuizITManagementListView(isPresenting: binding).quizBeginnerList + grade2CostStandardCVPQuestions
    static let all = basic + technology + strategy + management
}

private struct CourseQuestionKey: Hashable {
    let prompt: String
    let choices: [String]
    let correctIndex: Int
}

struct CourseQuestionHistory: Codable, Equatable {
    var lastSeenAt: Date
    var correctCount = 0
    var incorrectCount = 0
}

/// A reviewed tag manifest, not runtime keyword matching. Untagged bank questions
/// remain available in ordinary quizzes and can be added after editorial review.
enum CourseQuestionIndex {
    /// 内容を確認した問題IDだけを対応付ける。旧問題はカタログの完全一致で扱う。
    static let tags: [String: String] = [
        "boki-chatgpt-20261007-g3-journal-005": "journal",
        "boki-chatgpt-20261007-g3-journal-006": "journal",
        "boki-chatgpt-20261007-g3-journal-039": "journal",
        "boki-chatgpt-20261007-g3-journal-019": "merchandise",
        "boki-chatgpt-20261007-g3-journal-020": "merchandise",
        "boki-chatgpt-20261007-g3-journal-021": "merchandise",
        "boki-chatgpt-20261007-g3-journal-026": "merchandise",
        "boki-chatgpt-20261007-g3-journal-028": "merchandise",
        "boki-chatgpt-20261007-g3-journal-009": "cashShortage",
        "boki-chatgpt-20261007-g3-journal-010": "cashShortage",
        "boki-chatgpt-20261007-g3-journal-011": "cashShortage",
        "boki-chatgpt-20261007-g3-journal-012": "cashShortage",
        "boki-chatgpt-20261007-g3-closing-003": "allowance",
        "boki-chatgpt-20261007-g3-closing-013": "allowance",
        "boki-chatgpt-20261007-g3-closing-023": "allowance",
        "boki-chatgpt-20261007-g3-closing-004": "depreciation",
        "boki-chatgpt-20261007-g3-closing-014": "depreciation",
        "boki-chatgpt-20261007-g3-closing-064": "depreciation",
        "boki-chatgpt-20261007-g3-journal-035": "costOfSales",
        "boki-chatgpt-20261007-g3-journal-036": "costOfSales",
        "boki-chatgpt-20261007-g3-closing-005": "costOfSales",
        "boki-chatgpt-20261007-g3-closing-015": "costOfSales",
        "boki-chatgpt-20261007-g3-closing-006": "accruals",
        "boki-chatgpt-20261007-g3-closing-008": "accruals",
        "boki-chatgpt-20261007-g3-closing-018": "accruals",
        "boki-chatgpt-20261007-g3-journal-053": "advances",
        "boki-chatgpt-20261007-g3-journal-054": "advances",
        "boki-chatgpt-20261007-g3-journal-057": "advances",
        "boki-chatgpt-20261007-g3-journal-059": "advances",
        "boki-chatgpt-20261007-g2-cost-foundation-023": "breakeven",
        "boki-chatgpt-20261007-g2-cost-foundation-043": "breakeven",
        "boki-chatgpt-20261007-g2-cost-foundation-047": "breakeven",
        "boki-chatgpt-20261007-g2-cost-foundation-083": "breakeven"
    ]

    private struct Storage {
        var byID: [String: CourseQuestion] = [:]
        var byContent: [CourseQuestionKey: String] = [:]
        var byTopic: [String: [CourseQuestion]] = [:]
        var topicByID: [String: String] = [:]

        init() {
            for quiz in BookkeepingQuestionBank.all {
                let legacyTopic = WeaknessCourseCatalog.topics.first { $0.sourcePrompts.contains(quiz.question) }
                let legacyID = legacyTopic.flatMap { topic in
                    topic.sourcePrompts.firstIndex(of: quiz.question).map { "\(topic.id).source\($0 + 1)" }
                }
                guard let id = quiz.id ?? legacyID else { continue }
                let question = CourseQuestion(id: id, prompt: quiz.question, choices: quiz.choices,
                                              correctIndex: quiz.correctAnswerIndex, explanation: quiz.explanation)
                byID[id] = question
                byContent[CourseQuestionKey(prompt: quiz.question, choices: quiz.choices,
                                           correctIndex: quiz.correctAnswerIndex)] = id
                if let topicID = CourseQuestionIndex.tags[id] ?? legacyTopic?.id, question.isValid {
                    topicByID[id] = topicID
                    byTopic[topicID, default: []].append(question)
                }
            }
            for topic in WeaknessCourseCatalog.topics {
                byTopic[topic.id]?.sort { $0.id < $1.id }
                for question in topic.practice + topic.checks { byID[question.id] = question }
                // Preserve append-only legacy IDs already stored on devices.
                for (offset, prompt) in topic.sourcePrompts.enumerated() {
                    if let question = byTopic[topic.id]?.first(where: { $0.prompt == prompt }) {
                        byID["\(topic.id).source\(offset + 1)"] = question
                    }
                }
            }
        }
    }

    private static let storage = Storage()

    static func question(_ id: String) -> CourseQuestion? { storage.byID[id] }
    static func candidates(topicID: String) -> [CourseQuestion] { storage.byTopic[topicID] ?? [] }

    static func source(prompt: String, choices: [String], correctIndex: Int, explanation: String)
        -> (topicID: String, question: CourseQuestion)? {
        let key = CourseQuestionKey(prompt: prompt, choices: choices, correctIndex: correctIndex)
        guard let id = storage.byContent[key], let topic = storage.topicByID[id],
              let question = storage.byID[id], question.isValid else { return nil }
        // Use the explanation attached to the actual mistake, including older saved editions.
        return (topic, CourseQuestion(id: id, prompt: prompt, choices: choices,
                                      correctIndex: correctIndex, explanation: explanation))
    }

    static func select(topic: WeaknessCourseTopic, kind: CourseSessionKind,
                       original: CourseQuestion?, history: [String: CourseQuestionHistory]) -> [CourseQuestion] {
        let original = original.flatMap { $0.isValid ? $0 : nil }
        let preferredIDs = Set((kind == .practice ? topic.practice : topic.checks).map(\.id))
        let bank = candidates(topicID: topic.id)
        let bankIDs = Set(bank.map(\.id))
        let pool = (bank + topic.practice + topic.checks).filter { $0.isValid && $0.prompt != original?.prompt }
        let sorted = pool.sorted { left, right in
            let lSeen = history[left.id]?.lastSeenAt ?? .distantPast
            let rSeen = history[right.id]?.lastSeenAt ?? .distantPast
            if lSeen != rSeen { return lSeen < rSeen }
            if bankIDs.contains(left.id) != bankIDs.contains(right.id) { return bankIDs.contains(left.id) }
            if preferredIDs.contains(left.id) != preferredIDs.contains(right.id) { return preferredIDs.contains(left.id) }
            return left.id < right.id
        }
        var questions: [CourseQuestion] = kind == .practice ? original.map { [$0] } ?? [] : []
        let count = kind == .practice ? 3 : 2
        var prompts = Set(questions.map(\.prompt))
        for question in sorted where questions.count < count {
            if prompts.insert(question.prompt).inserted { questions.append(question) }
        }
        return questions
    }
}
