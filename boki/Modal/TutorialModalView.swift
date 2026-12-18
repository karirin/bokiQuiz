import SwiftUI

/// 最初の学習に必要なことだけを伝える。名前登録は体験後に案内する。
struct TutorialModalView: View {
    let onStartPractice: () -> Void
    let onSkip: () -> Void
    var recordsAnalytics = true
    @State private var speechIndex = 0
    @State private var hasChosenAction = false
    private let scenes: [QuestParityLimeOnboardingScene] = [.welcome, .introduction, .invitation]

    var body: some View {
        QuestParityLimeOnboardingView(scene: scenes[speechIndex], onAdvance: advance) {
            EmptyView()
        } actions: {
            Button("次へ", action: advance)
                .buttonStyle(QuestParityLimeOnboardingButtonStyle())
                .disabled(hasChosenAction)
                .accessibilityIdentifier("onboarding.next")
            Button("あとで試す・ホームを見る") {
                guard !hasChosenAction else { return }
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                hasChosenAction = true
                onSkip()
            }
            .font(.subheadline.weight(.semibold)).foregroundStyle(SlimeLoadingTheme.subInk)
            .frame(maxWidth: .infinity, minHeight: 44).disabled(hasChosenAction)
            .accessibilityIdentifier("onboarding.skip")
        }
        .onAppear { if recordsAnalytics { GrowthAnalytics.logOnboardingStart() } }
    }

    private func advance() {
        guard !hasChosenAction else { return }
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        if speechIndex < scenes.count - 1 { speechIndex += 1 }
        else {
            hasChosenAction = true
            onStartPractice()
        }
    }
}

/// 呼吸、浮遊、首かしげ、背伸び、小さなジャンプを休みながら繰り返す。
private struct WelcomeSageAnimation: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var startedAt = Date()

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: reduceMotion)) { context in
            let time = max(0, context.date.timeIntervalSince(startedAt)).truncatingRemainder(dividingBy: 16)
            let pose = reduceMotion ? Pose.rest : Pose.at(time)

            ZStack(alignment: .top) {
                Ellipse()
                    .fill(SlimeLoadingTheme.ink.opacity(0.12))
                    .frame(width: 57, height: 9)
                    .scaleEffect(1 - pose.lift * 0.035)
                    .opacity(1 - pose.lift * 0.04)
                    .position(x: 46 + pose.sway * 0.4, y: 99.4)

                Image("ReviewSageDentakun")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 92, height: 92)
                    .scaleEffect(x: pose.scaleX, y: pose.scaleY, anchor: UnitPoint(x: 0.5, y: 0.95))
                    .rotationEffect(.degrees(pose.rotation), anchor: UnitPoint(x: 0.5, y: 0.95))
                    .offset(x: pose.sway, y: 12 - pose.lift)
            }
            .frame(width: 92, height: 104, alignment: .top)
        }
        .frame(width: 92, height: 104)
        .accessibilityHidden(true)
    }

    private struct Pose {
        var scaleX: CGFloat = 1
        var scaleY: CGFloat = 1
        var lift: CGFloat = 0
        var sway: CGFloat = 0
        var rotation: Double = 0

        static let rest = Pose()

        static func at(_ time: Double) -> Pose {
            let breath = pulse(time, from: 0, to: 16)
            let float = pulse(time, from: 1, to: 5)
            let stretch = pulse(time, from: 10.8, to: 12.8)
            let hop = pulse(time, from: 14, to: 15.4)
            let squash = pulse(time, from: 13.5, to: 14)
                + pulse(time, from: 15.4, to: 16)
            let swayProgress = min(1, max(0, (time - 6) / 4))
            let sway = sin(swayProgress * 2 * .pi) * Double(pulse(time, from: 6, to: 10))

            return Pose(
                scaleX: 1 - breath * 0.008 - stretch * 0.035 - hop * 0.02 + squash * 0.045,
                scaleY: 1 + breath * 0.012 + stretch * 0.05 + hop * 0.025 - squash * 0.04,
                lift: float * 7 + hop * 9,
                sway: CGFloat(sway) * 3,
                rotation: sway * 4
            )
        }

        /// 両端の速度をゼロにし、動作と休みをなめらかにつなぐ。
        private static func pulse(_ time: Double, from start: Double, to end: Double) -> CGFloat {
            guard time > start, time < end else { return 0 }
            let wave = sin((time - start) / (end - start) * .pi)
            return CGFloat(wave * wave)
        }
    }
}

struct InitialPracticeHomeCard: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: "book.closed.fill")
                    .font(.title2)
                    .foregroundStyle(.blue)
                VStack(alignment: .leading, spacing: 4) {
                    Text("はじめての3問").font(.headline)
                    Text("簿記の問題で、学習を体験")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
                Image(systemName: "arrow.right.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.blue)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemBackground).opacity(0.96), in: RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("home.initialPractice")
    }
}

func isSmallDevice() -> Bool {
    UIScreen.main.bounds.width < 390
}

#Preview {
    TutorialModalView(onStartPractice: {}, onSkip: {})
}
