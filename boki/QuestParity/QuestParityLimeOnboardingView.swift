import SwiftUI
import RiveRuntime
private typealias Color = SwiftUI.Color

/// 会話・キャラクターだけを共通化し、フォームや実際の遷移は呼び出し側に残す。
struct QuestParityLimeOnboardingView<Details: View, Actions: View>: View {
    let scene: QuestParityLimeOnboardingScene
    var hour = 20
    var onAdvance: (() -> Void)? = nil
    var onBackgroundTap: (() -> Void)? = nil
    @ViewBuilder let details: () -> Details
    @ViewBuilder let actions: () -> Actions
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var player = DentakunAnimationPlayer(tutorial: true)
    @State private var revealedCount = 0
    @State private var bursts: [Date] = []
    @State private var knockStartedAt: Date?
    @State private var firedCues = Set<Int>()

    private var message: String { scene.message(hour: hour) }
    private var playbackID: String { "\(scene.rawValue)-\(message)-\(reduceMotion)-\(scenePhase)" }

    var body: some View {
        GeometryReader { geometry in
            let isCompactName = scene == .name && geometry.size.height < 450
            // 素材の余白に合わせて初回案内だけを拡大し、キーボード表示時は入力欄を優先する。
            let preferredMascotSize: CGFloat = scene == .name
                ? (isCompactName ? 80 : min(285, max(100, geometry.size.height * 0.30)))
                : min(352, max(168, geometry.size.height * 0.39))
            let mascotSize = min(preferredMascotSize, max(0, min(460, geometry.size.width) - 48))
            ZStack {
                SlimeLoadingTheme.background
                    .ignoresSafeArea()
                    .onTapGesture { onBackgroundTap?() }
                if !reduceMotion, scenePhase == .active, !bursts.isEmpty {
                    QuestParityLimeCelebrationConfetti(bursts: bursts)
                        .allowsHitTesting(false).accessibilityHidden(true)
                }
                VStack(spacing: 0) {
                    ScrollView {
                        VStack(spacing: 20) {
                            VStack(spacing: 10) {
                                if !isCompactName {
                                    bubble
                                        .padding(.horizontal, 24)
                                        .frame(maxWidth: 460)
                                }
                                // 大きな画面でも拡大しすぎず、Riveの動作と影の余白を確保する。
                                DentakunMascot(player: player)
                                    .frame(width: mascotSize, height: mascotSize)
                                    .overlay {
                                        if let knockStartedAt, !reduceMotion, scenePhase == .active {
                                            QuestParityLimeKnockRipples(startedAt: knockStartedAt)
                                                .allowsHitTesting(false).accessibilityHidden(true)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                            }
                            .frame(maxWidth: .infinity)
                            if scene != .name {
                                details()
                                    .padding(.horizontal, 24)
                                    .frame(maxWidth: 460)
                            }
                        }
                        .padding(.top, 28).padding(.bottom, 16)
                        .frame(maxWidth: .infinity, minHeight: scene == .name ? 0 : max(0, geometry.size.height - 130))
                    }
                    .contentShape(Rectangle())
                    .onTapGesture { onBackgroundTap?(); onAdvance?() }
                    .scrollIndicators(.hidden)
                    .scrollDismissesKeyboard(.interactively)
                    VStack(spacing: 8) {
                        if scene == .name { details().padding(.bottom, 8) }
                        actions()
                    }
                        .frame(maxWidth: 460).padding(.horizontal, 24)
                        .padding(.top, 8).padding(.bottom, 16)
                }
            }
        }
        .tint(SlimeLoadingTheme.button)
        .foregroundStyle(SlimeLoadingTheme.ink)
        .preferredColorScheme(.light)
        .task(id: playbackID) { await presentSpeech() }
        .onDisappear { player.stop(); bursts = []; knockStartedAt = nil }
        .accessibilityAddTraits(.isModal)
    }

    private var bubble: some View {
        speechText(count: message.count).hidden()
            .overlay { speechText(count: revealedCount) }
            .padding(24)
            .background(LoginBonusModernView.paper, in: RoundedRectangle(cornerRadius: 28))
            .overlay(alignment: .bottom) {
                RoundedRectangle(cornerRadius: 3).fill(LoginBonusModernView.paper).frame(width: 22, height: 22)
                    .rotationEffect(.degrees(45)).offset(y: 10).accessibilityHidden(true)
            }
            .shadow(color: SlimeLoadingTheme.button.opacity(0.07), radius: 18, y: 8)
            .frame(maxWidth: .infinity)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(message)
            .accessibilityHint(onAdvance == nil ? "" : "画面または下の次へをタップすると次に進みます")
            .accessibilityIdentifier("onboarding.dialogue.\(scene.rawValue)")
    }

    private func speechText(count: Int) -> some View {
        var content = AttributedString(message)
        content.foregroundColor = scene == .welcome ? SlimeLoadingTheme.button : SlimeLoadingTheme.ink
        if scene == .introduction {
            for keyword in ["ゲーム感覚", "日商簿記3級〜1級"] {
                if let range = content.range(of: keyword) { content[range].foregroundColor = SlimeLoadingTheme.button }
            }
        }
        let boundary = content.characters.index(content.startIndex, offsetBy: min(count, message.count))
        content[boundary..<content.endIndex].foregroundColor = .clear
        return Text(content)
            .font(.system(scene == .welcome ? .title3 : .body, design: .rounded, weight: .semibold))
            .lineSpacing(7).multilineTextAlignment(.center).fixedSize(horizontal: false, vertical: true)
    }

    @MainActor private func presentSpeech() async {
        player.stop()
        bursts = []
        knockStartedAt = nil
        guard scenePhase == .active else { return }
        revealedCount = 0
        firedCues = []
        player.onCelebration = { bursts.append(Date()) }
        player.onKnock = { knockStartedAt = Date() }
        if reduceMotion {
            revealedCount = message.count
            player.showStill()
            return
        }
        player.start()
        fireCues(prefix: "")
        do {
            try await Task.sleep(nanoseconds: 350_000_000)
            defer { player.setSpeaking(false) }
            for character in message {
                try Task.checkCancellation()
                revealedCount += 1
                fireCues(prefix: String(message.prefix(revealedCount)))
                player.setSpeaking(!"\n、。！？".contains(character))
                let delay: UInt64 = character == "\n" ? 300_000_000 : (character == "、" ? 120_000_000 : 35_000_000)
                try await Task.sleep(nanoseconds: delay)
            }
        } catch { /* 次の会話・バックグラウンド移行時は文字送りを終了する。 */ }
    }

    @MainActor private func fireCues(prefix: String) {
        for (index, cue) in scene.cues.enumerated() where !firedCues.contains(index) {
            guard cue.keyword.map({ prefix.contains($0) }) ?? true else { continue }
            firedCues.insert(index)
            player.enqueue(cue.animation)
        }
    }
}

struct QuestParityLimeOnboardingButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.font(.headline).foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 54)
            .background(SlimeLoadingTheme.button, in: RoundedRectangle(cornerRadius: 18))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}

/// 動きを減らす設定と読み込み失敗時の静止画は両画面で共通。
struct DentakunMascot: View {
    let player: DentakunAnimationPlayer
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Group {
            if !reduceMotion, let model = player.model {
                model.view()
            } else {
                // 静止画もRiveの待機姿勢と同じ大きさ・足元にそろえる。
                GeometryReader { proxy in
                    Image("電太くん").resizable().scaledToFit()
                        .frame(width: proxy.size.width * 0.84, height: proxy.size.height * 0.84)
                        .position(x: proxy.size.width / 2, y: proxy.size.height * 0.46)
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// メインオトモの待機動作と会話に合わせた動作をRiveランタイム内で重ねる。
/// SDKのconcurrency APIは名前付きLinearAnimationを公開していないため、この部品内だけlegacy APIを使用。
@MainActor
fileprivate final class DentakunLayeredRiveModel: RiveViewModel {
    var action: RiveLinearAnimationInstance?
    var speech: RiveLinearAnimationInstance?
    var frameRate = 30

    override func createRiveView() -> RiveView {
        let view = super.createRiveView()
        MainActor.assumeIsolated {
            view.setPreferredFramesPerSecond(preferredFramesPerSecond: frameRate)
        }
        return view
    }

    nonisolated override func player(didAdvanceby seconds: Double, riveModel: RiveModel?) {
        // RiveViewのCADisplayLinkはメインスレッドでこのdelegateを呼ぶ。
        MainActor.assumeIsolated {
            _ = speech?.advance(by: seconds)
            _ = action?.advance(by: seconds)
        }
    }
}

@MainActor
final class DentakunAnimationPlayer: ObservableObject {
    fileprivate let model: DentakunLayeredRiveModel?
    var onCelebration: (() -> Void)?
    var onKnock: (() -> Void)?
    enum Gesture: String {
        case happy = "Happy", bow = "Bow", tilt = "Tilt"
        case lean = "Lean", wave = "Wave", nod = "Nod"
    }

    private var queue: [String] = []
    private var runner: Task<Void, Never>?

    init(tutorial: Bool = false) {
        do {
            let source = try RiveModel(fileName: tutorial ? "TutorialDentakun" : "OnboardingMascot", loadCdn: false)
            try source.setArtboard("Mascot")
            try source.setAnimation("Idle")
            let loaded = DentakunLayeredRiveModel(source, animationName: "Idle", fit: .contain, autoPlay: false)
            loaded.frameRate = tutorial ? 60 : 30
            model = loaded
        } catch {
            model = nil
            debugPrint("電太くんのアニメーションを読み込めません: \(error)")
        }
    }

    func start() {
        model?.autoPlay = true
        model?.play(animationName: "Idle", loop: .loop)
    }

    func showStill() {
        model?.autoPlay = false
        model?.speech = nil
        model?.action = nil
        if let idle = try? model?.riveModel?.artboard.animation(fromName: "Idle") {
            idle.setTime(0)
            _ = idle.advance(by: 0)
        }
        model?.pause()
    }

    func setSpeaking(_ speaking: Bool) {
        guard let model, speaking != (model.speech != nil) else { return }
        model.speech = speaking ? try? model.riveModel?.artboard.animation(fromName: "Talk") : nil
    }

    func enqueue(_ gesture: Gesture) {
        enqueue(gesture.rawValue)
    }

    func enqueue(_ name: String) {
        queue.append(name)
        guard runner == nil else { return }
        runner = Task { @MainActor [weak self] in
            guard let self, !Task.isCancelled else { return }
            while !queue.isEmpty, !Task.isCancelled {
                let name = queue.removeFirst()
                if let animation = try? model?.riveModel?.artboard.animation(fromName: name) {
                    animation.setTime(0)
                    model?.action = animation
                    if name == "Celebration hop" { onCelebration?() }
                    if name == "Knock without wink" { onKnock?() }
                    do {
                        try await Task.sleep(nanoseconds: UInt64(animation.effectiveDurationInSeconds() * 1_000_000_000))
                    } catch { return }
                }
                model?.action = nil
            }
            runner = nil
        }
    }

    func stop() {
        runner?.cancel(); runner = nil
        queue = []
        onCelebration = nil
        onKnock = nil
        model?.autoPlay = false
        model?.speech = nil
        model?.action = nil
        model?.pause()
    }
}
