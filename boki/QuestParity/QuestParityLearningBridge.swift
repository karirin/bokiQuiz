import SwiftUI
import UIKit
import Combine

extension Color {
    init(questHex: String) {
        let value = UInt64(questHex, radix: 16) ?? 0
        self.init(red: Double((value >> 16) & 255) / 255, green: Double((value >> 8) & 255) / 255, blue: Double(value & 255) / 255)
    }
}
func questParitySmallDevice() -> Bool { UIDevice.current.userInterfaceIdiom != .pad && UIScreen.main.bounds.height <= 667 }

struct QuestParityGlossaryTerm: Identifiable, Hashable {
    let id: String
    let term: String
    let reading: String
    let summary: String
    let detail: String
    let isFree: Bool
}

enum QuestParityLibraryPolicy {
    enum TermLookupDestination: Equatable { case meaning, premium, checkingSubscription }
    static let freeBookmarkLimit = 10
    static func canReadTerm(_ id: String, subscribed: Bool) -> Bool { subscribed || QuestParityGlossary.all.first { $0.id == id }?.isFree == true }
    static func termLookupDestination(_ id: String, subscribed: Bool, subscriptionResolved: Bool) -> TermLookupDestination {
        if canReadTerm(id, subscribed: subscribed) { return .meaning }
        return subscriptionResolved ? .premium : .checkingSubscription
    }
}

@MainActor final class QuestParityGlossaryBookmarks: ObservableObject {
    static let shared = QuestParityGlossaryBookmarks()
    private var observation: AnyCancellable?
    private init() { observation = GlossaryBookmarkStore.shared.objectWillChange.sink { [weak self] _ in self?.objectWillChange.send() } }
    var terms: [QuestParityGlossaryTerm] { QuestParityGlossary.all.filter(isBookmarked) }
    func isBookmarked(_ term: QuestParityGlossaryTerm) -> Bool { Glossary.term(term.id).map { GlossaryBookmarkStore.shared.isBookmarked($0) } ?? false }
    func toggle(_ term: QuestParityGlossaryTerm, subscribed: Bool) -> Bool {
        let result: Bool = Glossary.term(term.id).map { GlossaryBookmarkStore.shared.toggle($0, subscribed: subscribed) } ?? false
        objectWillChange.send()
        return result
    }
}

@MainActor final class QuestParityEntitlements: ObservableObject {
    static let shared = QuestParityEntitlements()
    private var observation: AnyCancellable?
    private init() { observation = AppState.shared.objectWillChange.sink { [weak self] _ in self?.objectWillChange.send() } }
    var isSubscribed: Bool { AppState.shared.isSubscribed }
    var hasResolvedSubscriptionState: Bool { AppState.shared.hasResolvedSubscriptionState }
    func refreshSubscriptionState() async {
        _ = await AppState.shared.refreshSubscriptionState()
        objectWillChange.send()
    }
}

struct QuestParityGlossaryBookmarkButton: View {
    let term: QuestParityGlossaryTerm
    @ObservedObject var bookmarks: QuestParityGlossaryBookmarks
    @ObservedObject private var appState = QuestParityEntitlements.shared
    @State private var showsPremium = false
    var body: some View {
        let saved = bookmarks.isBookmarked(term)
        Button {
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            if !bookmarks.toggle(term, subscribed: appState.isSubscribed) { showsPremium = true }
        } label: {
            Image(systemName: saved ? "bookmark.fill" : "bookmark")
                .foregroundStyle(saved ? .orange : .secondary)
                .frame(width: 44, height: 44).contentShape(Rectangle())
        }
        .accessibilityLabel(saved ? "\(term.term)のブックマークを外す" : "\(term.term)をブックマークする")
        .accessibilityHint("無料では用語を10語まで保存できます")
        .disabled(!appState.hasResolvedSubscriptionState && !saved && bookmarks.terms.count >= 10)
        .sheet(isPresented: $showsPremium) { QuestParityTermPremiumView(termName: term.term) }
    }
}

struct QuestParityTermPremiumView: View {
    let termName: String
    var body: some View { PreView(audioManager: .shared, source: .glossary, glossaryTermName: termName).environmentObject(AppState.shared) }
}

enum QuestParityGlossary {
    static var all: [QuestParityGlossaryTerm] { Glossary.all.map { QuestParityGlossaryTerm(id: $0.id, term: $0.term, reading: $0.reading, summary: $0.summary, detail: $0.detail, isFree: LearningLibraryAccessPolicy.freeGlossaryTermIDs.contains($0.id)) } }
}
