import SwiftUI

enum QuestionBankReviewCatalog {
    static let banks: [(String, [QuizQuestion])] = {
        let b = Binding.constant(false)
        return [
            (QuizLevel.grade1Commercial.description, grade1CommercialQuestions),
            (QuizLevel.grade1Accounting.description, grade1AccountingQuestions),
            (QuizLevel.grade1Industrial.description, grade1IndustrialQuestions),
            (QuizLevel.grade1Cost.description, grade1CostQuestions),
            ("kikaku", QuizSystemKikakuListView(isPresenting: b).quizBeginnerList),
            ("kaihatu", QuizSystemKaihatuListView(isPresenting: b).quizBeginnerList),
            ("sekkei", QuizSystemSekkeiListView(isPresenting: b).quizBeginnerList),
            ("unyouhoshu", QuizSystemUnyouHoshuListView(isPresenting: b).quizBeginnerList),
            ("infoBasic", grade2CommercialAssetsQuestions + grade2CommercialConsolidationQuestions),
            ("appliedZeimu", QuizAppliedZeimuListView(isPresenting: b).quizBeginnerList),
            ("infoZeimu", QuizInfoZeimuListView(isPresenting: b).quizBeginnerList),
            ("zeimu", QuizSystemZeimuListView(isPresenting: b).quizBeginnerList),
            ("itBasic", BookkeepingQuestionBank.basic), ("itStrategy", BookkeepingQuestionBank.strategy),
            ("itTechnology", BookkeepingQuestionBank.technology), ("itManagement", BookkeepingQuestionBank.management),
            ("infoBasic", QuizInfoBasicListView(isPresenting: b).quizBeginnerList),
            ("infoStrategy", QuizInfoStrategyListView(isPresenting: b).quizBeginnerList),
            ("infoTechnology", QuizInfoTechnologyListView(isPresenting: b).quizBeginnerList),
            ("infoManagement", QuizInfoManagementListView(isPresenting: b).quizBeginnerList),
            ("appliedBasic", QuizAppliedBasicListView(isPresenting: b).quizBeginnerList),
            ("appliedStrategy", QuizAppliedStrategyListView(isPresenting: b).quizBeginnerList),
            ("appliedTechnology", QuizAppliedTechnologyListView(isPresenting: b).quizBeginnerList),
            ("appliedManagement", QuizAppliedManagementListView(isPresenting: b).quizBeginnerList)
        ]
    }()
    static var allQuestions: [QuizQuestion] {
        var seen = Set<String>()
        return banks.flatMap { source, questions in
            questions.map { question in
                var value = question
                value.sourceQuizLevel = source
                return value
            }
        }.filter { $0.hasValidAnswer && seen.insert(ReviewQuestionRevisionIndex.rawKey($0)).inserted }
    }
    static func makeIndex() -> ReviewQuestionRevisionIndex {
        var entries: [ReviewQuestionRevisionIndex.Entry] = []
        var seen = Set<String>()
        for (source, questions) in banks {
            for var question in questions where question.hasValidAnswer {
                if question.id == nil { question.id = "content_" + ReviewQuestionRevisionIndex.digest(ReviewQuestionRevisionIndex.rawKey(question)) }
                let key = source + ":" + question.id!
                guard seen.insert(key).inserted else { continue }
                entries.append(.init(sourceLevel: source, question: question))
            }
        }
        return ReviewQuestionRevisionIndex(entries: entries, aliases: BookkeepingQuestionRevisions.aliases(for: entries))
    }
}
