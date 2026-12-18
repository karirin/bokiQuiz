import SwiftUI
import UIKit
import Combine

struct QuestParityStoryArtwork: View {
    let name: String
    var isVisible = true
    var displayWidth: CGFloat? = nil
    init(_ name: String, isVisible: Bool = true, displayWidth: CGFloat? = nil) {
        self.name = name; self.isVisible = isVisible; self.displayWidth = displayWidth
    }
    var body: some View { Image(name).resizable().interpolation(.high).opacity(isVisible ? 1 : 0) }
}
extension Image {
    init(questParityOtomo name: String) {
        self.init(QuestParityNativeStory.artworkName(name))
    }
}
extension View {
    func questParityStorySwipeBackEnabled(onBack: @escaping () -> Void) -> some View {
        questParityDismiss(action: onBack)
    }
}
struct QuestParityStoryButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.scaleEffect(reduceMotion ? 1 : (configuration.isPressed ? 0.97 : 1))
            .animation(reduceMotion ? nil : .easeOut(duration: 0.12), value: configuration.isPressed)
    }
}
struct QuestParityStoryAdPresenter: UIViewControllerRepresentable {
    let viewController = UIViewController()
    func makeUIViewController(context: Context) -> UIViewController { viewController }
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

@MainActor final class QuestParityStoryInterstitial: ObservableObject {
    private let native = Interstitial()
    private var observations = Set<AnyCancellable>()
    private var continuation: ((Bool) -> Void)?
    init() {
        native.$wasAdDismissed.filter { $0 }.sink { [weak self] _ in self?.finish(true) }.store(in: &observations)
        native.$interstitialAdLoaded.dropFirst().filter { !$0 }.sink { [weak self] _ in
            DispatchQueue.main.async { [weak self] in
                guard let self else { return }
                self.finish(self.native.wasAdDismissed)
            }
        }.store(in: &observations)
    }
    private func finish(_ shown: Bool) {
        let callback = continuation; continuation = nil; callback?(shown)
    }
    func preloadBattleAd(isPreview: Bool = false) {
        guard !isPreview, QuestParityStoryAdPolicy.shared.shouldPreload(
            subscriptionStateResolved: QuestParityEntitlements.shared.hasResolvedSubscriptionState,
            isSubscribed: QuestParityEntitlements.shared.isSubscribed,
            isConnected: QuestParityStoryConnectivity.shared.isConnected) else { return }
        native.loadInterstitial()
    }
    func presentAfterBattle(isPreview: Bool = false, surface: String, from viewController: UIViewController,
                            onFinish: @escaping () -> Void) {
        guard !isPreview else { onFinish(); return }
        let policy = QuestParityStoryAdPolicy.shared
        policy.recordLearningSetCompleted()
        let decision = policy.decision(subscriptionStateResolved: QuestParityEntitlements.shared.hasResolvedSubscriptionState,
            isSubscribed: QuestParityEntitlements.shared.isSubscribed,
            isConnected: QuestParityStoryConnectivity.shared.isConnected,
            isAdReady: native.interstitialAdLoaded,
            exclusionReason: UIApplication.shared.applicationState == .active ? nil : "app_inactive")
        guard decision.shouldShow else {
            policy.recordOpportunity(decision, surface: surface, action: "battle_completed", didShow: false)
            onFinish(); return
        }
        native.wasAdDismissed = false
        var completed = false
        continuation = { shown in
            guard !completed else { return }; completed = true
            policy.recordOpportunity(decision, surface: surface, action: "battle_completed", didShow: shown)
            onFinish()
        }
        if !native.presentInterstitial(from: viewController, onFinish: { [weak self] shown in self?.finish(shown) }) { finish(false) }
    }
}

typealias QuestParityStoryAdPolicy = InterstitialOpportunityCoordinator

struct QuestParityHomeStoryButton: View {
    @State private var isPresented = false
    var body: some View {
        HomeModeTile(
            title: "ストーリーモード", artworkName: "HomeStoryButtonWideTile",
            aspectRatio: 1.9, artworkVerticalPadding: 2,
            artworkContentBounds: CGRect(x: 22.0 / 1962, y: 25.0 / 802,
                                         width: 1918.0 / 1962, height: 752.0 / 802),
            action: { isPresented = true }
        )
        .accessibilityLabel("ストーリーモード")
        .accessibilityHint("おともと物語の世界を冒険します")
        .accessibilityIdentifier("home.h1.story")
        .fullScreenCover(isPresented: $isPresented) {
            NavigationStack { QuestParityStoryAdventureEntryView(mapStyle: .storybook) }
        }
        .onAppear { QuestParityStoryGrowthQueue.shared.refresh() }
    }
}
