import SwiftUI

struct QuestParityHomeTermQuiz: Equatable, Identifiable {
    let rawValue: String
    var id: String { rawValue }
    var term: QuestParityGlossaryTerm? { QuestParityGlossary.all.first { $0.id == rawValue } }
    var question: String { term.map { "「\(String($0.summary.prefix(28)))」…どの用語かな？" } ?? "用語をひとつ確かめよう！" }
    static func rotating(_ day: Int) -> Self? {
        let terms = QuestParityGlossary.all.filter(\.isFree).sorted { $0.id < $1.id }
        guard !terms.isEmpty else { return nil }
        return .init(rawValue: terms[((day % terms.count) + terms.count) % terms.count].id)
    }
}
@MainActor final class QuestParityHomePresentation: ObservableObject {
    static let shared = QuestParityHomePresentation()
    @Published var term: QuestParityGlossaryTerm?
    func open(_ quiz: QuestParityHomeTermQuiz) { term = quiz.term }
    nonisolated static func isMilestone(_ count: Int) -> Bool { [3, 7, 14, 30, 50, 100, 200, 365].contains(count) || (count > 0 && count % 100 == 0) }
    func openAnalysis() { NotificationCenter.default.post(name: Notification.Name("QuestParity.OpenAnalysis"), object: nil) }
}
struct QuestParityHomeTermPresenter: ViewModifier {
    @ObservedObject private var presentation = QuestParityHomePresentation.shared
    func body(content: Content) -> some View {
        content.sheet(item: $presentation.term) { term in QuestParityQuestionTermLookupDestination(term: term) }
    }
}
