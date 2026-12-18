import SwiftUI

enum QuestStreakRuntime {
    static var isIsolated: Bool {
#if DEBUG
        let flags: Set<String> = ["-QuestOnboardingAudit", "-LimeStreakPreview", "-ForceOfflineMode", "-QuestionTermLookupPreview"]
        return !flags.isDisjoint(with: ProcessInfo.processInfo.arguments)
#else
        return false
#endif
    }
}

struct QuestStreakRoot<Content: View>: View {
    private let content: Content
    @State private var showsSettings = false
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    var body: some View {
        Group {
#if DEBUG
            if ProcessInfo.processInfo.arguments.contains("-LimeStreakPreview") {
                NavigationStack { LimeStreakSettingsView() }
            } else { content }
#else
            content
#endif
        }
        .task { LimeStreakService.shared.start() }
        .onOpenURL { url in
            guard url.scheme == "swift-beginners-app-boki-streak", url.host == "streak" else { return }
            showsSettings = true
        }
        .sheet(isPresented: $showsSettings) {
            NavigationStack {
                LimeStreakSettingsView()
                    .toolbar { ToolbarItem(placement: .confirmationAction) { Button("閉じる") { showsSettings = false } } }
            }
        }
    }
}
