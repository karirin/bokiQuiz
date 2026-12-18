//
//  LoginBonusModernView.swift
//  it
//
//  ログインボーナス画面（冒険手帳デザイン）
//  - 電太くんを Rive で動かす。通常日は5種類からランダム、節目（5/10/20/30/50/100日）は専用の動き
//  - 紙吹雪・星・今日のスタンプは電太くんの動きと同じ時刻に出す
//  - 「受け取る」を押すと、電太くんがコインを頭で受け止める
//

import SwiftUI

struct LoginBonusModernView: View {
    @Binding var isPresented: Bool
    /// 連続ログイン日数（1〜500）
    let loginCount: Int
    /// 今回のボーナスコイン数
    let currentBonus: Int
    @ObservedObject var authManager: AuthManager
    var onCollected: (() -> Void)? = nil
    /// 確認用に動きを固定する（通常は nil で日数から選ぶ）。
    var motionOverride: LoginBonusLimeMotionID? = nil
    /// 確認用: 受け取っても画面を閉じない。
    var staysOpenAfterCollect = false

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var mascot = DentakunAnimationPlayer()
    @State private var showsCrown = false
    @State private var effects = LoginBonusEffects()
    @State private var motion: LoginBonusLimeMotion?
    @State private var stageFrame: CGRect = .zero
    @State private var stamped = false
    @State private var inkRing = false
    @State private var shownAmount: Double = 0
    @State private var hasCollected = false
    @State private var showRewardList = false
    @State private var appeared = false
    @State private var effectsRunning = false
    @State private var isPerforming = false
    @State private var shakeCount: CGFloat = 0
    @State private var shakeAmount: CGFloat = 0
    @State private var scheduled: [Task<Void, Never>] = []

    static let paper = Color(questHex: "FFF8E9")
    private static let ink = Color(questHex: "3B3226")
    private static let inkSub = Color(questHex: "806D4E")

    private var page: ClosedRange<Int> { LoginBonusConfig.dayRange(for: LoginBonusConfig.currentPage(for: loginCount)) }
    private var itemRewards: [InventoryReward] { LoginBonusConfig.itemRewards(for: loginCount) }

    var body: some View {
        GeometryReader { geo in
            let limeFrame = limeRect(in: geo.size)
            ZStack(alignment: .top) {
                Self.paper.ignoresSafeArea()

                effectLayer(rays: true, limeFrame: limeFrame, size: geo.size)

                // 表示枠が決まってから Rive のビューを作る（大きさ0で作ると描画されないことがある）。
                if limeFrame.width > 0, let motion {
                    // 500×600 の Rive はジャンプ用に上下各50の余白を含む。
                    // 王冠と静止画は元の500角を基準にして、足元と演出の位置を保つ。
                    let side = limeFrame.width * 2 / 3
                    let centerY = limeFrame.minY + motion.rest.y / 600 * limeFrame.height
                    DentakunMascot(player: mascot)
                        .frame(width: side, height: reduceMotion ? side : side * 600 / 500)
                        .frame(height: side)
                        .overlay(alignment: .top) {
                            if showsCrown {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: side * 0.19))
                                    .foregroundStyle(Color(questHex: "FFBE21"))
                                    .shadow(color: Self.ink.opacity(0.4), radius: 1, y: 2)
                                    .offset(y: -side * 0.075)
                                    .accessibilityHidden(true)
                            }
                        }
                        .position(x: limeFrame.midX, y: centerY)
                        .opacity(appeared ? 1 : 0)
                }

                effectLayer(rays: false, limeFrame: limeFrame, size: geo.size)

                content
                    .frame(maxWidth: 460)
                    .padding(.horizontal, 20)
                    .frame(maxWidth: .infinity)
            }
            .coordinateSpace(name: "loginBonusScreen")
            .modifier(LoginBonusShake(amount: shakeAmount, animatableData: shakeCount))
        }
        .preferredColorScheme(.light)
        .sheet(isPresented: $showRewardList) { LoginBonusListView(currentDay: loginCount) }
        .onAppear(perform: start)
        .onDisappear(perform: stopAll)
        .onChange(of: scenePhase) { phase in
            if phase != .active, isPerforming { skipToEnd() }
        }
        .accessibilityAddTraits(.isModal)
    }

    // MARK: - レイアウト

    /// ステージの高さから、電太くんと演出を配置する正方形の範囲を決める。
    private func limeRect(in size: CGSize) -> CGRect {
        guard stageFrame.height > 0 else { return .zero }
        let side = min(stageFrame.height / 0.84, size.width * 1.04)
        return CGRect(x: stageFrame.midX - side / 2, y: stageFrame.midY - side / 2, width: side, height: side)
    }

    private var content: some View {
        VStack(spacing: 0) {
            header
                .padding(.top, 8)
            Color.clear
                .frame(maxHeight: .infinity)
                .frame(minHeight: 180)
                .background(GeometryReader { proxy in
                    Color.clear.preference(key: LoginBonusStageFrameKey.self, value: proxy.frame(in: .named("loginBonusScreen")))
                })
                .contentShape(Rectangle())
                .onTapGesture { if isPerforming { skipToEnd() } }
                .accessibilityHidden(true)
            rewardCard
                .padding(.top, 8)
            stampCard
                .padding(.top, 12)
            collectButton
                .padding(.top, 22)
            Button { showRewardList = true } label: {
                Text("報酬一覧を見る")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundColor(Self.inkSub)
                    .frame(minHeight: 40)
            }
            .padding(.bottom, 4)
        }
        .onPreferenceChange(LoginBonusStageFrameKey.self) { stageFrame = $0 }
        .opacity(appeared ? 1 : 0)
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("ログインボーナス")
                .font(.system(size: 23, weight: .black, design: .rounded))
                .foregroundColor(Self.ink)
            HStack(spacing: 2) {
                Text("連続")
                Text("\(loginCount)").font(.system(size: 16, weight: .black, design: .rounded)).monospacedDigit()
                Text("日目")
            }
            .font(.system(size: 12, weight: .bold, design: .rounded))
            .foregroundColor(Self.ink)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(RoundedRectangle(cornerRadius: 8).fill(Color(questHex: "F8CE69")))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Self.ink, lineWidth: 2))
            .background(RoundedRectangle(cornerRadius: 8).fill(Self.ink).offset(y: 3))
            .rotationEffect(.degrees(-3))
            .accessibilityElement(children: .combine)
        }
    }

    private func effectLayer(rays: Bool, limeFrame: CGRect, size: CGSize) -> some View {
        TimelineView(.animation(minimumInterval: nil, paused: !effectsRunning)) { timeline in
            Canvas { context, _ in
                effects.limeFrame = limeFrame
                effects.screenSize = size
                if rays {
                    effects.drawRays(in: context)
                } else {
                    effects.update(now: timeline.date)
                    effects.draw(in: context)
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    // MARK: - 報酬カード

    private var multiplierLabel: String? {
        switch LoginBonusConfig.milestoneRank(day: loginCount) {
        case .ultra: return "100日ボーナス ×5"
        case .super_: return "50日ボーナス ×3"
        case .normal: return "5日ボーナス ×2"
        case .none: return nil
        }
    }

    private var rewardCard: some View {
        VStack(spacing: 4) {
            HStack {
                Text("今日の報酬")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(Self.inkSub)
                Spacer()
                if let multiplierLabel {
                    Text(multiplierLabel)
                        .font(.system(size: 12, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(Color(questHex: "D9483B")))
                        .overlay(Capsule().stroke(Self.ink, lineWidth: 2))
                        .rotationEffect(.degrees(-8))
                        .scaleEffect(stamped ? 1 : 0.01)
                        .opacity(stamped ? 1 : 0)
                        .animation(.spring(response: 0.4, dampingFraction: 0.55), value: stamped)
                }
            }
            HStack(alignment: .lastTextBaseline, spacing: 9) {
                coinIcon.alignmentGuide(.lastTextBaseline) { $0[.bottom] - 6 }
                if stamped {
                    LoginBonusCountingNumber(value: shownAmount)
                        .font(.system(size: 40, weight: .black, design: .rounded))
                        .foregroundColor(Self.ink)
                } else {
                    Text("---")
                        .font(.system(size: 40, weight: .black, design: .rounded))
                        .foregroundColor(Color(questHex: "CBBD9F"))
                }
                Text("コイン")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(Self.ink)
            }
            .frame(maxWidth: .infinity)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(currentBonus)コイン")
            if !itemRewards.isEmpty {
                HStack(spacing: 6) {
                    ForEach(Array(itemRewards.prefix(2).enumerated()), id: \.offset) { entry in
                        HStack(spacing: 4) {
                            InventoryItemArtworkView(type: entry.element.type, width: 20, height: 20, cornerRadius: 5)
                            Text("\(entry.element.type.shortName) ×\(entry.element.amount)")
                        }
                        .modifier(LoginBonusItemChip())
                    }
                    if itemRewards.count > 2 {
                        Text("+\(itemRewards.count - 2)種").modifier(LoginBonusItemChip())
                    }
                }
                .opacity(stamped ? 1 : 0)
                .animation(.easeOut(duration: 0.3), value: stamped)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color(questHex: "FFFDF5")))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Self.ink, lineWidth: 2))
        .overlay(alignment: .top) {
            HStack {
                tape(-12)
                Spacer()
                tape(12)
            }
            .padding(.horizontal, 22)
            .offset(y: -5)
            .accessibilityHidden(true)
        }
    }

    private func tape(_ degrees: Double) -> some View {
        Rectangle().fill(Color(questHex: "EFCF90").opacity(0.85)).frame(width: 22, height: 9).rotationEffect(.degrees(degrees))
    }

    private var coinIcon: some View {
        Circle()
            .fill(RadialGradient(colors: [Color(questHex: "FFEAA1"), Color(questHex: "F2B42F")], center: UnitPoint(x: 0.35, y: 0.3), startRadius: 0, endRadius: 22))
            .frame(width: 34, height: 34)
            .overlay(Circle().stroke(Self.ink, lineWidth: 2))
            .overlay(Text("C").font(.system(size: 17, weight: .black, design: .rounded)).foregroundColor(Color(questHex: "8F5F0C")))
            .background(Circle().fill(Self.ink).offset(y: 3))
            .accessibilityHidden(true)
    }

    // MARK: - スタンプ

    private var stampCard: some View {
        VStack(spacing: 10) {
            HStack {
                Text("\(page.lowerBound)〜\(page.upperBound)日目")
                Spacer()
                Text("5日ごとにボーナス")
            }
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundColor(Self.inkSub)
            HStack(spacing: 6) {
                ForEach(Array(page), id: \.self) { day in
                    stampCell(day)
                }
            }
        }
    }

    private func stampCell(_ day: Int) -> some View {
        let isToday = day == loginCount
        let isDone = day < loginCount
        return VStack(spacing: 6) {
            Text(isToday ? "今日" : "\(day)日")
                .font(.system(size: 10, weight: .bold, design: .rounded))
                .foregroundColor(isToday ? Self.paper : Self.ink)
                .padding(.horizontal, 5)
                .padding(.vertical, 3)
                .background(RoundedRectangle(cornerRadius: 4).fill(isToday ? Self.ink : .clear))
            ZStack {
                if isDone {
                    Circle().fill(Color(questHex: "E8EDDA")).overlay(Circle().stroke(Color(questHex: "608869"), lineWidth: 2))
                    Image(systemName: "checkmark").font(.system(size: 18, weight: .bold)).foregroundColor(Color(questHex: "608869"))
                } else if isToday {
                    if stamped {
                        Circle().fill(Color(questHex: "FFF1E8")).overlay(Circle().stroke(Color(questHex: "D9483B"), lineWidth: 2.5))
                        Image(systemName: todayIcon).font(.system(size: 19, weight: .bold)).foregroundColor(Color(questHex: "D9483B"))
                    } else {
                        Circle().fill(Color(questHex: "FFF3CF")).overlay(Circle().stroke(Self.ink, style: StrokeStyle(lineWidth: 2, dash: [4, 3])))
                        Text("\(day)日").font(.system(size: 10, weight: .bold, design: .rounded)).foregroundColor(Self.ink)
                    }
                } else {
                    Circle().fill(Color(questHex: "F4ECDC")).overlay(Circle().stroke(Color(questHex: "C9BEA9"), style: StrokeStyle(lineWidth: 1.5, dash: [3, 3])))
                    Image(systemName: "lock.fill").font(.system(size: 13, weight: .medium)).foregroundColor(Color(questHex: "B3A68E"))
                }
            }
            .frame(width: 46, height: 46)
            .rotationEffect(.degrees(isDone || (isToday && stamped) ? -10 : 0))
            .scaleEffect(isToday && stamped && !inkRing ? 1.7 : 1)
            .overlay {
                if isToday && stamped {
                    Circle().stroke(Color(questHex: "D9483B"), lineWidth: 3)
                        .frame(width: 62, height: 62)
                        .scaleEffect(inkRing ? 1.5 : 0.7)
                        .opacity(inkRing ? 0 : 0.9)
                        .accessibilityHidden(true)
                }
            }
            Text(formatCoin(LoginBonusConfig.coinAmount(for: day)))
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundColor(Self.inkSub.opacity(day > loginCount ? 0.55 : 1))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(isDone ? "\(day)日目 受け取り済み" : isToday ? (stamped ? "今日 スタンプ済み" : "今日") : "\(day)日目")
    }

    private var todayIcon: String {
        switch LoginBonusConfig.milestoneRank(day: loginCount) {
        case .ultra: return "crown.fill"
        case .super_: return "diamond.fill"
        default: return "star.fill"
        }
    }

    private func formatCoin(_ amount: Int) -> String {
        if amount >= 10000 { return String(format: "%.0fk", Double(amount) / 1000) }
        if amount >= 1000 { return String(format: "%.1fk", Double(amount) / 1000) }
        return "\(amount)"
    }

    // MARK: - 受け取りボタン

    private var collectButton: some View {
        Button(action: collect) {
            Text(hasCollected ? "受け取りました" : "受け取る")
                .font(.system(size: 17, weight: .black, design: .rounded))
                .foregroundColor(Self.ink)
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(RoundedRectangle(cornerRadius: 14).fill(hasCollected ? Color(questHex: "E0EBD5") : Color(questHex: "FFBF38")))
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Self.ink, lineWidth: 2))
                .background(RoundedRectangle(cornerRadius: 14).fill(Self.ink).offset(y: 4))
        }
        .buttonStyle(LoginBonusPressStyle())
        .disabled(hasCollected)
        .accessibilityIdentifier("loginBonus.collect")
    }

    // MARK: - 進行

    private func start() {
        let id = motionOverride ?? LoginBonusLimeMotionID.forLogin(day: loginCount)
        let chosen = LoginBonusLimeMotion.motion(id)
        motion = chosen
        showsCrown = false
        withAnimation(.easeOut(duration: 0.3)) { appeared = true }
        guard !reduceMotion, scenePhase == .active else {
            showsCrown = chosen.id == .crown
            mascot.showStill()
            stampNow(animated: false)
            return
        }
        mascot.start()
        perform(chosen, delay: 0.35)
    }

    private func perform(_ chosen: LoginBonusLimeMotion, delay: Double) {
        cancelScheduled()
        isPerforming = true
        effectsRunning = true
        schedule(after: delay) {
            effects.start(chosen, at: Date())
        }
        for action in chosen.mascotGestures {
            schedule(after: delay + action.time) { mascot.enqueue(action.gesture) }
        }
        if let crown = chosen.cues.first(where: { $0.effect == .crownland }) {
            schedule(after: delay + crown.t) { showsCrown = true }
        }
        if let stampTime = chosen.stampTime {
            schedule(after: delay + stampTime) { stampNow(animated: true) }
        }
        for shake in chosen.shakes {
            schedule(after: delay + shake.time) {
                shakeAmount = shake.amount
                withAnimation(.linear(duration: 0.34)) { shakeCount += 1 }
            }
        }
        schedule(after: delay + chosen.duration) { isPerforming = false }
        schedule(after: delay + chosen.duration + 3.5) { effectsRunning = false }
    }

    private func stampNow(animated: Bool) {
        guard !stamped else { return }
        if animated {
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            inkRing = false
            shownAmount = 0
            stamped = true
            // 押した直後の大きいスタンプを一度描いてから、縮める・数える
            DispatchQueue.main.async {
                withAnimation(.spring(response: 0.32, dampingFraction: 0.55)) { inkRing = true }
                withAnimation(.easeOut(duration: 0.7)) { shownAmount = Double(currentBonus) }
            }
        } else {
            stamped = true
            inkRing = true
            shownAmount = Double(currentBonus)
        }
    }

    /// 画面をタップしたとき・アプリが裏に回ったときは、演出を最後まで飛ばす。
    private func skipToEnd() {
        guard let motion else { return }
        cancelScheduled()
        showsCrown = motion.id == .crown
        mascot.stop()
        if reduceMotion { mascot.showStill() } else { mascot.start() }
        effects.skip()
        stampNow(animated: false)
        isPerforming = false
        effectsRunning = false
        if hasCollected { close() }
    }

    private func collect() {
        guard !hasCollected else { return }
        if isPerforming { skipToEnd() }
        hasCollected = true
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        stampNow(animated: false)
        authManager.fetchInventory()
        onCollected?()
        let reaction = LoginBonusLimeMotion.motion(.coinCatch)
        if reduceMotion {
            schedule(after: 0.6, close)
        } else {
            perform(reaction, delay: 0)
            schedule(after: reaction.duration + 0.15, close)
        }
    }

    private func close() {
        guard !staysOpenAfterCollect else { return }
        withAnimation(.easeOut(duration: 0.3)) { appeared = false }
        schedule(after: 0.35) { isPresented = false }
    }

    private func schedule(after seconds: Double, _ action: @escaping @MainActor () -> Void) {
        scheduled.append(Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(max(0, seconds) * 1_000_000_000))
            guard !Task.isCancelled else { return }
            action()
        })
    }

    private func cancelScheduled() {
        scheduled.forEach { $0.cancel() }
        scheduled = []
    }

    private func stopAll() {
        cancelScheduled()
        mascot.stop()
        effects.stop()
        effectsRunning = false
    }
}

// MARK: - 部品

private struct LoginBonusStageFrameKey: PreferenceKey {
    static var defaultValue: CGRect = .zero
    // ステージ以外の兄弟ビューは既定値（.zero）を返すので、それで上書きしない。
    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        let next = nextValue()
        if next != .zero { value = next }
    }
}

/// 数字を 0 から目標まで増やして見せる（iOS 16 でも使えるよう Animatable で実装）。
private struct LoginBonusCountingNumber: View, Animatable {
    var value: Double
    var animatableData: Double {
        get { value }
        set { value = newValue }
    }

    var body: some View {
        Text(Int(value.rounded()).formatted())
            .monospacedDigit()
            .lineLimit(1)
            .minimumScaleFactor(0.6)
    }
}

/// 着地の衝撃で画面を小さく揺らす。
private struct LoginBonusShake: GeometryEffect {
    var amount: CGFloat
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let progress = animatableData - floor(animatableData)
        guard progress > 0, amount > 0 else { return ProjectionTransform(.identity) }
        let decay = 1 - progress
        return ProjectionTransform(CGAffineTransform(translationX: amount * sin(progress * .pi * 10) * decay,
                                                     y: amount * 0.6 * cos(progress * .pi * 12) * decay))
    }
}

private struct LoginBonusItemChip: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundColor(Color(questHex: "3B3226"))
            .lineLimit(1)
            .padding(.leading, 5)
            .padding(.trailing, 9)
            .padding(.vertical, 3)
            .background(Capsule().fill(Color(questHex: "F6ECD5")))
            .overlay(Capsule().stroke(Color(questHex: "D7C39A"), lineWidth: 1.5))
    }
}

private struct LoginBonusPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .offset(y: configuration.isPressed ? 3 : 0)
            .animation(.easeOut(duration: 0.08), value: configuration.isPressed)
    }
}

// MARK: - Preview
struct LoginBonusModernView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            LoginBonusModernView(isPresented: .constant(true), loginCount: 3, currentBonus: 150, authManager: AuthManager.shared).previewDisplayName("Day 3")
            LoginBonusModernView(isPresented: .constant(true), loginCount: 5, currentBonus: 500, authManager: AuthManager.shared).previewDisplayName("Day 5")
            LoginBonusModernView(isPresented: .constant(true), loginCount: 100, currentBonus: 25000, authManager: AuthManager.shared).previewDisplayName("Day 100")
        }
    }
}

struct ConfettiEffectView: View {
    @State private var pieces: [ConfettiPiece] = []
    struct ConfettiPiece: Identifiable { let id = UUID(); let x: CGFloat; let color: Color; let size: CGFloat; let speed, delay, rotation: Double }
    var body: some View {
        GeometryReader { geo in ForEach(pieces) { p in ConfettiPieceView(piece: p, screenHeight: geo.size.height) } }
        .onAppear {
            pieces = (0..<40).map { _ in
                ConfettiPiece(x: .random(in: 0...UIScreen.main.bounds.width), color: [.yellow, .orange, .red, .pink, .purple, .blue, .cyan].randomElement()!, size: .random(in: 4...10), speed: .random(in: 1.5...3.0), delay: .random(in: 0...0.5), rotation: .random(in: 0...720))
            }
        }
    }
}
struct ConfettiPieceView: View {
    let piece: ConfettiEffectView.ConfettiPiece; let screenHeight: CGFloat; @State private var isAnimating = false
    var body: some View {
        RoundedRectangle(cornerRadius: 2).fill(piece.color).frame(width: piece.size, height: piece.size * 1.5)
            .rotationEffect(.degrees(isAnimating ? piece.rotation : 0))
            .position(x: piece.x + (isAnimating ? .random(in: -30...30) : 0), y: isAnimating ? screenHeight + 50 : -20)
            .opacity(isAnimating ? 0 : 1)
            .onAppear { withAnimation(.easeIn(duration: piece.speed).delay(piece.delay)) { isAnimating = true } }
    }
}

// MARK: - Particle Background
struct LoginBonusParticleView: View {
    @State private var particles: [StarParticle] = []
    struct StarParticle: Identifiable { let id = UUID(); var x, y, size: CGFloat; var opacity, blinkSpeed: Double }
    var body: some View {
        GeometryReader { geo in ForEach(particles) { p in BlinkingStar(particle: p, geoSize: geo.size) } }
        .onAppear { particles = (0..<25).map { _ in StarParticle(x: .random(in: 0...1), y: .random(in: 0...1), size: .random(in: 2...5), opacity: .random(in: 0.2...0.6), blinkSpeed: .random(in: 1.5...4.0)) } }
    }
}
struct BlinkingStar: View {
    let particle: LoginBonusParticleView.StarParticle; let geoSize: CGSize; @State private var isBlinking = false
    var body: some View {
        Circle().fill(Color.white).frame(width: particle.size, height: particle.size)
            .opacity(isBlinking ? particle.opacity : particle.opacity * 0.3)
            .position(x: particle.x * geoSize.width, y: particle.y * geoSize.height)
            .blur(radius: particle.size > 3 ? 1 : 0)
            .onAppear { withAnimation(.easeInOut(duration: particle.blinkSpeed).repeatForever(autoreverses: true)) { isBlinking = true } }
    }
}

// MARK: - Preview
