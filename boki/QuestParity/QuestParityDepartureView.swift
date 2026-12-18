import SwiftUI
struct QuestParityDepartureView: View {
    let finish: () -> Void
    var body: some View {
        QuestParityLimeOnboardingView(scene: .home, onAdvance: finish) { EmptyView() } actions: {
            Button("ホームへ", action: finish).buttonStyle(QuestParityLimeOnboardingButtonStyle())
                .accessibilityIdentifier("onboarding.departure.home")
        }
    }
}
