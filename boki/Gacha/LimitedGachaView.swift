import SwiftUI
import UIKit

/// 日本時間の次の0:00に一度だけ更新する。毎秒のポーリングやサーバー定期実行は不要。
final class LimitedGachaClock: ObservableObject {
    @Published private(set) var now = LimitedGachaEvent.now
    private var midnightTimer: Timer?

    func refresh() {
        stop()
        now = LimitedGachaEvent.now
        let calendar = LimitedGachaEvent.calendar
        guard let midnight = calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: now)),
              midnight > Date() else { return }
        let timer = Timer(fire: midnight, interval: 0, repeats: false) { [weak self] _ in
            self?.refresh()
        }
        midnightTimer = timer
        RunLoop.main.add(timer, forMode: .common)
    }

    func stop() {
        midnightTimer?.invalidate()
        midnightTimer = nil
    }

    deinit { midnightTimer?.invalidate() }
}

struct LimitedGachaRefreshModifier: ViewModifier {
    let clock: LimitedGachaClock
    @Environment(\.scenePhase) private var scenePhase

    func body(content: Content) -> some View {
        content
            .onAppear { clock.refresh() }
            .onDisappear { clock.stop() }
            .onChange(of: scenePhase) { phase in
                if phase == .active { clock.refresh() } else { clock.stop() }
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.significantTimeChangeNotification)) { _ in
                clock.refresh()
            }
    }
}

struct LimitedGachaCard: View {
    let event: LimitedGachaEvent
    let now: Date
    let artworkIndex: Int
    let action: () -> Void

    private var accent: Color { Color(hex: event.accentHex) }
    private var featured: [String] { event.featuredCompanions(at: artworkIndex) }

    // 絵の中央にあるおともを見せ、上下の文字の下だけ暗くする。
    // 節分・入学式などの1枚目は空を広く描いているので、注目位置を下にずらす。
    private var focalY: CGFloat {
        guard artworkIndex == 0 else { return 0.5 }
        switch event {
        case .setsubun, .sakura: return 0.63
        case .rainySeason, .summerFestival, .halloween: return 0.58
        default: return 0.5
        }
    }

    private var illustration: some View {
        Color.clear
            .aspectRatio(1.8, contentMode: .fit)
            .background {
                GeometryReader { area in
                    let side = area.size.width
                    Image(event.artworkName(at: artworkIndex))
                        .resizable()
                        .frame(width: side, height: side)
                        .mask(LinearGradient(stops: [
                            .init(color: .clear, location: 0),
                            .init(color: .black.opacity(0.32), location: focalY - 0.27),
                            .init(color: .black, location: focalY - 0.17),
                            .init(color: .black, location: focalY + 0.17),
                            .init(color: .black.opacity(0.27), location: focalY + 0.27),
                            .init(color: .clear, location: 1)
                        ], startPoint: .top, endPoint: .bottom))
                        .position(x: side / 2, y: area.size.height / 2 + side * (0.5 - focalY))
                }
            }
            .zIndex(-1)
            .accessibilityHidden(true)
    }

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Label("期間限定ガチャ", systemImage: event.symbol)
                        .font(.system(size: 12, weight: .bold))
                    Spacer()
                    Text("全\(event.companions.count)体")
                        .font(.system(size: 11, weight: .bold))
                }
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.8), radius: 3, y: 1)

                Text(event.title)
                    .font(GachaFont.display(28, relativeTo: .title))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.8), radius: 4, y: 2)
                    .fixedSize(horizontal: false, vertical: true)

                Text(event == .divineFestival ? event.subtitle : "\(featured[1])などが登場")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white.opacity(0.95))
                    .fixedSize(horizontal: false, vertical: true)
                    .shadow(color: .black.opacity(0.8), radius: 3, y: 1)

                illustration
                    .padding(.horizontal, -20)

                Text(event.periodText(at: now))
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white.opacity(0.95))
                    .fixedSize(horizontal: false, vertical: true)

                HStack(spacing: 6) {
                    GachaCoinIcon(size: 20)
                    Text(event.coinCost.formatted())
                        .font(.system(size: 22, weight: .bold))
                        .monospacedDigit()
                    Text("/ 1回")
                        .font(.system(size: 12, weight: .medium))
                    Spacer(minLength: 8)
                    HStack(spacing: 5) {
                        Text("ガチャを開く")
                        Image(systemName: "chevron.right")
                    }
                    .font(.system(size: 12, weight: .bold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(accent.opacity(0.28), in: Capsule())
                    .overlay(Capsule().stroke(accent.opacity(0.7), lineWidth: 1))
                }
                .foregroundColor(GachaTheme.goldLight)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(hex: "13152C"))
            .clipShape(RoundedRectangle(cornerRadius: GachaTheme.cornerRadius))
            .overlay(RoundedRectangle(cornerRadius: GachaTheme.cornerRadius)
                .stroke(accent.opacity(0.8), lineWidth: 1))
            .overlay(GachaCornerBrackets(length: 14)
                .stroke(accent.opacity(0.8), lineWidth: 2)
                .padding(6))
            .shadow(color: accent.opacity(0.15), radius: 20, y: 6)
        }
        .buttonStyle(GachaButtonStyle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("期間限定、\(event.title)、\(featured.joined(separator: "、"))、\(event.periodText(at: now))、全\(event.companions.count)体、1回\(event.coinCost)コイン")
        .accessibilityAddTraits(.isButton)
        .accessibilityIdentifier("limited-gacha-\(event.id)")
    }
}

struct LimitedGachaPeriodBanner: View {
    let event: LimitedGachaEvent
    let now: Date

    var body: some View {
        VStack(spacing: 8) {
            Label(event.isActive(at: now) ? "期間限定" : "開催終了", systemImage: event.symbol)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color(hex: event.accentHex))
            Text(event.periodText(at: now))
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(GachaTheme.textMuted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

struct LimitedGachaRates: View {
    let event: LimitedGachaEvent
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(event.companions, id: \.name) { companion in
                        HStack(spacing: 10) {
                            Image(companion.name)
                                .resizable().scaledToFit().frame(width: 48, height: 48)
                                .accessibilityHidden(true)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(companion.name).font(.subheadline.bold())
                                Text(companion.tier.rarity.displayString)
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(companion.rateText).monospacedDigit()
                        }
                        .accessibilityElement(children: .combine)
                    }
                } header: {
                    Text(event.title)
                } footer: {
                    Text("5連でも1回ごとの提供割合は同じです。同じおともが複数回出ることがあります。")
                }
            }
            .navigationTitle("提供割合")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("閉じる") { dismiss() }
                }
            }
        }
    }
}

#if DEBUG
#Preview("イベントガチャ") {
    LimitedGachaCard(event: .christmas, now: Date(),
                     artworkIndex: 0) {}
        .padding()
        .background(GachaTheme.background)
}

#Preview("提供割合") {
    LimitedGachaRates(event: .divineFestival)
}
#endif
