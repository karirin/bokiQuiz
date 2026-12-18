import SwiftUI

/// Shared encounter presentation. Dungeon progress and rewards stay with each caller.
struct DungeonEncounterPanel<Details: View>: View {
    let imageName: String
    let title: String
    let accent: Color
    let actionTitle: String
    let actionSymbol: String
    let onAction: () -> Void
    let onClose: () -> Void
    var celebratesReward = false
    @ViewBuilder let details: () -> Details
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var appeared = false
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        ZStack {
            Color.black.opacity(0.7).ignoresSafeArea()
                .onTapGesture(perform: onClose)
                .accessibilityHidden(true)
            if celebratesReward && !reduceMotion && scenePhase == .active { DungeonRewardSparkles(accent: accent) }
            ViewThatFits(in: .vertical) {
                card
                ScrollView { card }
            }
            .frame(maxWidth: 420)
            .padding(18)
            .scaleEffect(reduceMotion || appeared ? 1 : 0.88)
            .opacity(appeared ? 1 : 0)
        }
        .onAppear {
            withAnimation(reduceMotion ? nil : .spring(response: 0.4, dampingFraction: 0.8)) { appeared = true }
        }
        .accessibilityAddTraits(.isModal)
    }

    private var card: some View {
        VStack(spacing: 16) {
            HStack {
                Label(title, systemImage: "sparkles").font(.headline)
                    .lineLimit(1).minimumScaleFactor(0.7)
                Spacer(minLength: 4)
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill").font(.title2)
                        .foregroundStyle(.white.opacity(0.8)).frame(width: 44, height: 44)
                }.accessibilityLabel("閉じる")
            }
            ZStack {
                Circle().fill(RadialGradient(colors: [accent.opacity(0.4), .clear], center: .center, startRadius: 30, endRadius: 112))
                    .frame(width: 224, height: 168)
                    .scaleEffect(appeared && !reduceMotion && scenePhase == .active ? 1.08 : 0.92)
                Image(imageName).resizable().scaledToFit().frame(height: 158)
                    .shadow(color: accent.opacity(0.4), radius: 14)
                    .offset(y: appeared && !reduceMotion && scenePhase == .active ? -5 : 4)
            }
            .animation(reduceMotion || scenePhase != .active ? nil : .easeInOut(duration: 2).repeatForever(autoreverses: true), value: appeared)
                .accessibilityHidden(true)
            details()
            Button(action: onAction) {
                Label(actionTitle, systemImage: actionSymbol)
                    .font(.headline).foregroundStyle(.white)
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(LinearGradient(colors: [accent, accent.opacity(0.8)],
                                               startPoint: .leading, endPoint: .trailing),
                                in: RoundedRectangle(cornerRadius: 16))
            }.buttonStyle(.plain)
            Text("周りをタップして閉じる").font(.caption).foregroundStyle(.secondary)
        }
        .padding(20)
        .foregroundStyle(.white)
        .background(LinearGradient(colors: [Color(hex: "24324B"), Color(hex: "101A2D")], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 26))
        .overlay(RoundedRectangle(cornerRadius: 26).strokeBorder(.white.opacity(0.18)))
        .shadow(color: .black.opacity(0.35), radius: 24, y: 12)
    }
}

struct DungeonStatBadge: View {
    let title: String
    let symbol: String
    let value: Int
    let color: Color

    var body: some View {
        Label("\(title) \(value)", systemImage: symbol)
            .font(.subheadline.bold()).monospacedDigit().lineLimit(1).minimumScaleFactor(0.7)
            .padding(.horizontal, 14).padding(.vertical, 10)
            .background(color.opacity(0.1), in: Capsule())
            .foregroundStyle(color)
    }
}

private struct DungeonRewardSparkles: View {
    let accent: Color
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 24)) { context in
            Canvas { graphics, size in
                let phase = context.date.timeIntervalSinceReferenceDate
                for index in 0..<24 {
                    let seed = Double(index)
                    let x = (seed * 0.618).truncatingRemainder(dividingBy: 1) * size.width
                    let y = ((phase * 0.12 + seed * 0.137).truncatingRemainder(dividingBy: 1)) * size.height
                    let opacity = 0.3 + 0.5 * abs(sin(phase * 1.6 + seed))
                    graphics.opacity = opacity
                    let star = graphics.resolve(Text("✦").font(.system(size: index.isMultiple(of: 3) ? 18 : 9)).foregroundColor(accent))
                    graphics.draw(star, at: CGPoint(x: x, y: y))
                }
            }
        }.allowsHitTesting(false).accessibilityHidden(true)
    }
}

struct DungeonHelperReadyView: View {
    let helper: ActiveHelper

    var body: some View {
        HStack(spacing: 9) {
            Image(otomo: helper.avatarName)
                .resizable()
                .scaledToFit()
                .frame(width: 34, height: 34)
            VStack(alignment: .leading, spacing: 1) {
                Text("フレンドの助っ人を編成中")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white.opacity(0.72))
                Text("\(helper.ownerName)のおとも · 攻撃+\(helper.attackBonus)")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(1)
            }
            Spacer(minLength: 4)
            Image(systemName: "checkmark.seal.fill")
                .foregroundColor(Color(hex: "38ef7d"))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color.white.opacity(0.13))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(Color.white.opacity(0.18), lineWidth: 1)
                )
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(helper.ownerName)さんの助っ人を編成中。攻撃力プラス\(helper.attackBonus)")
    }
}
