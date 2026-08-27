//
//  GachaView.swift
//  boki
//
//  Redesigned to match moneyQuiz's design
//

import SwiftUI
import Firebase

// MARK: - GachaManager (data model unchanged)
class GachaManager {

    struct Item {
        let name: String
        let attack: Int
        let probability: Int
        let health: Int
        let rarity: Rarity
    }

    enum Rarity: Int {
        case normal = 40
        case rare = 30
        case Rrare = 45
        case superRare = 20
        case RsuperRare = 35
        case ultraRare = 10
        case RultraRare = 19
        case legendRare = 1
        case mekaRare = 50
        case mekaSuperRare = 31
        case mekaUltraRare = 17
        case mekaLegendRare = 2

        var displayString: String {
            switch self {
            case .normal: return "ノーマル"
            case .rare, .Rrare, .mekaRare: return "レア"
            case .superRare, .RsuperRare, .mekaSuperRare: return "スーパーレア"
            case .ultraRare, .RultraRare, .mekaUltraRare: return "ウルトラレア"
            case .legendRare, .mekaLegendRare: return "レジェンドレア"
            }
        }
    }

    var items: [Item]
    var mode: GachaMode

    init(mode: GachaMode) {
        self.mode = mode
        switch mode {
        case .normal:
            self.items = [
                Item(name: "電太くん", attack: 10, probability: 25, health: 20, rarity: .normal),
                Item(name: "サッカーボ", attack: 15, probability: 25, health: 15, rarity: .normal),
                Item(name: "イエロ", attack: 20, probability: 25, health: 10, rarity: .normal),
                Item(name: "喜劇ヒーロー カル", attack: 20, probability: 25, health: 100, rarity: .normal),
                Item(name: "ピノン", attack: 25, probability: 25, health: 150, rarity: .normal),
                Item(name: "ゲーム実況者 死神", attack: 30, probability: 25, health: 200, rarity: .normal),
                Item(name: "バル", attack: 35, probability: 10, health: 220, rarity: .rare),
                Item(name: "ライムル", attack: 40, probability: 10, health: 240, rarity: .rare),
                Item(name: "デンコウ", attack: 45, probability: 10, health: 260, rarity: .rare),
                Item(name: "青の魔術師 ロッド", attack: 47, probability: 5, health: 280, rarity: .superRare),
                Item(name: "ドラゴンライダー グル", attack: 48, probability: 5, health: 285, rarity: .superRare),
                Item(name: "神速の勇者 アシル", attack: 50, probability: 3, health: 300, rarity: .ultraRare)
            ]
        case .rare:
            self.items = [
                Item(name: "忍太", attack: 20, probability: 25, health: 210, rarity: .Rrare),
                Item(name: "ぴょこん", attack: 20, probability: 25, health: 215, rarity: .Rrare),
                Item(name: "かみ蔵", attack: 20, probability: 25, health: 220, rarity: .Rrare),
                Item(name: "キャット夫人", attack: 25, probability: 25, health: 225, rarity: .Rrare),
                Item(name: "ミッチー", attack: 30, probability: 25, health: 240, rarity: .Rrare),
                Item(name: "ライム兄", attack: 40, probability: 10, health: 250, rarity: .Rrare),
                Item(name: "幸福のパンダ", attack: 47, probability: 5, health: 260, rarity: .Rrare),
                Item(name: "英雄デル", attack: 50, probability: 10, health: 300, rarity: .RsuperRare),
                Item(name: "覚醒 ライム", attack: 56, probability: 10, health: 300, rarity: .RsuperRare),
                Item(name: "七福神 玉", attack: 72, probability: 5, health: 350, rarity: .RultraRare),
                Item(name: "七福神 福天丸", attack: 75, probability: 3, health: 380, rarity: .RultraRare),
                Item(name: "七福神 金満徳", attack: 100, probability: 3, health: 500, rarity: .legendRare)
            ]
        case .meka:
            self.items = [
                Item(name: "メカマウス", attack: 20, probability: 25, health: 210, rarity: .mekaRare),
                Item(name: "メカドック", attack: 20, probability: 25, health: 215, rarity: .mekaRare),
                Item(name: "メカベアー", attack: 20, probability: 25, health: 220, rarity: .mekaRare),
                Item(name: "ロボン", attack: 25, probability: 25, health: 225, rarity: .mekaRare),
                Item(name: "ロボノコ", attack: 30, probability: 25, health: 240, rarity: .mekaRare),
                Item(name: "ロボカー", attack: 40, probability: 10, health: 250, rarity: .mekaRare),
                Item(name: "バースト", attack: 47, probability: 5, health: 260, rarity: .mekaRare),
                Item(name: "古代ロボ マーク", attack: 30, probability: 10, health: 600, rarity: .mekaSuperRare),
                Item(name: "メカライオネル", attack: 70, probability: 10, health: 200, rarity: .mekaSuperRare),
                Item(name: "ロボ長 バーグ", attack: 60, probability: 5, health: 400, rarity: .mekaUltraRare),
                Item(name: "悪意ロボ ルーク", attack: 70, probability: 3, health: 450, rarity: .mekaUltraRare),
                Item(name: "究極完全体バーグ", attack: 200, probability: 3, health: 400, rarity: .mekaLegendRare)
            ]
        }
    }

    enum GachaMode { case normal, rare, meka }

    func shuffleItems() { items.shuffle() }

    func drawGacha() -> Item {
        let totalProbability = items.map { $0.probability }.reduce(0, +)
        let randomNumber = Int.random(in: 0..<totalProbability)
        var accumulatedProbability = 0
        for item in items {
            accumulatedProbability += item.probability
            if randomNumber < accumulatedProbability { return item }
        }
        return items[0]
    }
}

// MARK: - Color(hex:) Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}

// MARK: - ScaleButtonStyle
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

// MARK: - Rarity Display Helpers
extension GachaManager.Rarity {
    var displayColor: Color {
        switch self {
        case .normal: return Color(hex: "99A1B3")
        case .rare, .Rrare, .mekaRare: return Color(hex: "46C0FF")
        case .superRare, .RsuperRare, .mekaSuperRare: return Color(hex: "C97AFF")
        case .ultraRare, .RultraRare, .mekaUltraRare: return Color(hex: "FFB84A")
        case .legendRare, .mekaLegendRare: return Color(hex: "F7D433")
        }
    }

    var gradientColors: [Color] {
        switch self {
        case .normal: return [Color(hex: "58606E"), Color(hex: "99A1B3")]
        case .rare, .Rrare, .mekaRare: return [Color(hex: "1B5DFF"), Color(hex: "46C0FF")]
        case .superRare, .RsuperRare, .mekaSuperRare: return [Color(hex: "6A2CFF"), Color(hex: "FF4FA0")]
        case .ultraRare, .RultraRare, .mekaUltraRare: return [Color(hex: "FF8A34"), Color(hex: "FFD15C")]
        case .legendRare, .mekaLegendRare: return [Color(hex: "E44B4B"), Color(hex: "F7B733")]
        }
    }

    var glowColor: Color {
        switch self {
        case .normal: return Color.white.opacity(0.2)
        case .rare, .Rrare, .mekaRare: return Color.cyan.opacity(0.35)
        case .superRare, .RsuperRare, .mekaSuperRare: return Color.pink.opacity(0.4)
        case .ultraRare, .RultraRare, .mekaUltraRare: return Color.orange.opacity(0.42)
        case .legendRare, .mekaLegendRare: return Color.yellow.opacity(0.45)
        }
    }

    var backgroundGradient: LinearGradient {
        switch self {
        case .normal:
            return LinearGradient(colors: [Color(red: 0.22, green: 0.23, blue: 0.28), Color(red: 0.16, green: 0.17, blue: 0.2)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .rare, .Rrare, .mekaRare:
            return LinearGradient(colors: [Color(red: 0.12, green: 0.18, blue: 0.34), Color(red: 0.08, green: 0.12, blue: 0.24)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .superRare, .RsuperRare, .mekaSuperRare:
            return LinearGradient(colors: [Color(red: 0.2, green: 0.12, blue: 0.34), Color(red: 0.14, green: 0.08, blue: 0.24)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .ultraRare, .RultraRare, .mekaUltraRare:
            return LinearGradient(colors: [Color(red: 0.3, green: 0.18, blue: 0.1), Color(red: 0.2, green: 0.11, blue: 0.06)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .legendRare, .mekaLegendRare:
            return LinearGradient(colors: [Color(red: 0.28, green: 0.24, blue: 0.1), Color(red: 0.2, green: 0.16, blue: 0.04)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    var raritySortOrder: Int {
        switch self {
        case .normal: return 0
        case .rare, .Rrare, .mekaRare: return 1
        case .superRare, .RsuperRare, .mekaSuperRare: return 2
        case .ultraRare, .RultraRare, .mekaUltraRare: return 3
        case .legendRare, .mekaLegendRare: return 4
        }
    }
}

// MARK: - GachaView
struct GachaView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject private var authManager = AuthManager.shared
    @ObservedObject private var audioManager = AudioManager.shared
    @StateObject private var reward = Reward()

    private let gachaMachine = GachaManager(mode: .normal)
    private let cost = 300

    @State private var userMoney = 0
    @State private var ownedAvatarNames: Set<String> = []
    @State private var isDrawing = false
    @State private var showAnimation = false
    @State private var animatingItem: GachaManager.Item? = nil
    @State private var showingResultItem: GachaManager.Item? = nil
    @State private var showCatalogSheet = false
    @State private var spotlightFloating = false
    @State private var showInsufficientCoinsAlert = false
    @State private var showDrawErrorAlert = false
    @State private var drawErrorMessage = ""

    private var isCompact: Bool { UIScreen.main.bounds.width < 390 }

    private var ownedCountText: String { "\(ownedAvatarNames.count)/\(gachaMachine.items.count)" }

    private var heroFeaturedItem: GachaManager.Item {
        let sorted = gachaMachine.items.sorted { lhs, rhs in
            let lhsOwned = ownedAvatarNames.contains(lhs.name)
            let rhsOwned = ownedAvatarNames.contains(rhs.name)
            if lhsOwned != rhsOwned { return lhsOwned && !rhsOwned }
            if lhs.rarity.raritySortOrder != rhs.rarity.raritySortOrder { return lhs.rarity.raritySortOrder > rhs.rarity.raritySortOrder }
            return lhs.probability < rhs.probability
        }
        return sorted.first ?? gachaMachine.items[0]
    }

    var body: some View {
        ZStack {
            backgroundView

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    headerView
                    heroCard
                    drawButton
                    utilityButtons
                    catalogButton
                }
                .frame(maxWidth: 560)
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 120)
            }
            .disabled(isDrawing || showingResultItem != nil)
            .blur(radius: showingResultItem != nil ? 10 : 0)

            if let resultItem = showingResultItem {
                BokiGachaResultView(
                    item: resultItem,
                    cost: cost,
                    onClose: { showingResultItem = nil },
                    onPlayAgain: {
                        showingResultItem = nil
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { startDrawFlow() }
                    }
                )
                .transition(.opacity.combined(with: .scale(scale: 0.96)))
                .zIndex(2)
            }

            if isDrawing && !showAnimation {
                Color.black.opacity(0.24).ignoresSafeArea()
                    .overlay {
                        ProgressView().progressViewStyle(CircularProgressViewStyle(tint: .white)).scaleEffect(1.35)
                    }
                    .zIndex(1)
            }
        }
        .animation(.easeInOut(duration: 0.22), value: showingResultItem != nil)
        .fullScreenCover(isPresented: $showAnimation) {
            GachaAnimationView(rarity: animatingItem?.rarity) {
                showAnimation = false

                if let item = animatingItem {
                    isDrawing = false
                    showingResultItem = item
                    generateHapticFeedback()
                    checkTitleAwards()
                } else {
                    isDrawing = false
                }
            }
        }
        .sheet(isPresented: $showCatalogSheet) {
            BokiGachaCatalogSheet(items: gachaMachine.items, ownedAvatarNames: ownedAvatarNames)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
        .onAppear {
            userMoney = authManager.money
            reward.LoadReward()
            refreshResources()
            withAnimation(.easeInOut(duration: 2.2).repeatForever(autoreverses: true)) {
                spotlightFloating = true
            }
        }
        .onChange(of: authManager.money) { money in userMoney = money }
        .onChange(of: reward.rewardEarned) { earned in
            guard earned else { return }
            reward.rewardEarned = false
            refreshResources()
        }
        .alert("コインが足りません", isPresented: $showInsufficientCoinsAlert) {
            Button("広告を見て300コイン") { startRewardFlow() }
            Button("閉じる", role: .cancel) {}
        } message: { Text("ガチャを引くには\(cost)コイン必要です。") }
        .alert("ガチャを完了できませんでした", isPresented: $showDrawErrorAlert) {
            Button("OK") {}
        } message: { Text(drawErrorMessage) }
        .navigationBarBackButtonHidden(true)
    }

    // MARK: - Background
    private var backgroundView: some View {
        ZStack {
            LinearGradient(colors: [Color(hex: "191D2E"), Color(hex: "111629"), Color(hex: "1D1632")], startPoint: .topLeading, endPoint: .bottomTrailing)
            BokiGachaParticleField()
            Circle().fill(Color(hex: "6A2CFF").opacity(0.22)).frame(width: 320, height: 320).blur(radius: 40).offset(x: -130, y: -260)
            Circle().fill(Color(hex: "FF8A34").opacity(0.18)).frame(width: 260, height: 260).blur(radius: 44).offset(x: 140, y: -60)
            Circle().fill(Color(hex: "00A8C6").opacity(0.16)).frame(width: 240, height: 240).blur(radius: 48).offset(x: 120, y: 320)
        }
        .ignoresSafeArea()
    }

    // MARK: - Header
    private var headerView: some View {
        HStack(alignment: .center) {
            Button(action: {
                generateHapticFeedback()
                audioManager.playCancelSound()
                presentationMode.wrappedValue.dismiss()
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left").font(.system(size: 18, weight: .semibold))
                    Text("戻る").font(.system(size: 18, weight: .medium))
                }
                .foregroundColor(.white.opacity(0.92))
            }
            .buttonStyle(.plain)

            Spacer()

            HStack(spacing: 10) {
                Image("コイン").resizable().scaledToFit().frame(width: 30, height: 30)
                Text("\(userMoney)").font(.system(size: 20, weight: .black, design: .rounded)).foregroundColor(.white).monospacedDigit()
                Text("コイン").font(.system(size: 14, weight: .semibold)).foregroundColor(.white.opacity(0.72))
            }
            .padding(.horizontal, 16).padding(.vertical, 10)
            .background(Capsule().fill(Color.white.opacity(0.08)).overlay(Capsule().stroke(Color.white.opacity(0.16), lineWidth: 1)))
        }
    }

    // MARK: - Hero Card
    private var heroCard: some View {
        let item = heroFeaturedItem
        let isOwned = ownedAvatarNames.contains(item.name)

        return VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("レギュラーガチャ")
                        .font(.system(size: isCompact ? 28 : 32, weight: .black))
                        .foregroundColor(.white)
                        .lineLimit(1).minimumScaleFactor(0.8)
                }
                Spacer(minLength: 12)
                VStack(spacing: 8) {
                    chipView(title: "全\(gachaMachine.items.count)種", color: Color(hex: "46C0FF"))
                    chipView(title: "所持 \(ownedCountText)", color: Color(hex: "FFB84A"))
                }
            }

            HStack {
                Spacer()
                VStack(alignment: .leading, spacing: 12) {
                    Text("注目のおとも").font(.system(size: 14, weight: .bold)).foregroundColor(.white)

                    ZStack {
                        RoundedRectangle(cornerRadius: 28).fill(Color.white.opacity(0.06))
                        Circle()
                            .fill(RadialGradient(colors: [item.rarity.glowColor, .clear], center: .center, startRadius: 10, endRadius: 100))
                            .frame(width: 180, height: 180)
                        Image(isOwned ? item.name : "\(item.name)_シルエット")
                            .resizable().scaledToFit()
                            .frame(width: isCompact ? 120 : 140, height: isCompact ? 120 : 140)
                            .offset(y: spotlightFloating ? -8 : 8)
                            .shadow(color: .black.opacity(0.26), radius: 18, x: 0, y: 14)
                    }
                    .frame(width: isCompact ? 168 : 196, height: isCompact ? 178 : 206)

                    Text(isOwned ? item.name : "シークレット")
                        .font(.system(size: 20, weight: .black)).foregroundColor(.white).lineLimit(2)
                    Text(isOwned ? item.rarity.displayString : "仲間になるまでのお楽しみ")
                        .font(.system(size: 13, weight: .medium)).foregroundColor(.white.opacity(0.72))
                }
                .padding(16)
                .frame(maxWidth: isCompact ? .infinity : 212, alignment: .leading)
                Spacer()
            }
        }
        .padding(24)
        .background(RoundedRectangle(cornerRadius: 30).fill(Color.white.opacity(0.08)).overlay(RoundedRectangle(cornerRadius: 30).stroke(Color.white.opacity(0.14), lineWidth: 1.2)))
        .shadow(color: .black.opacity(0.18), radius: 18, x: 0, y: 12)
    }

    // MARK: - Draw Button
    private var drawButton: some View {
        Button(action: startDrawFlow) {
            HStack(spacing: 14) {
                Image(systemName: "sparkles").font(.system(size: 24, weight: .bold))
                VStack(spacing: 3) {
                    Text("ガチャを引く").font(.system(size: isCompact ? 24 : 26, weight: .black))
                    Text("\(cost)コイン").font(.system(size: 14, weight: .semibold)).foregroundColor(.white.opacity(0.86))
                }
                Image(systemName: "sparkles").font(.system(size: 24, weight: .bold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity).frame(height: 78)
            .background(LinearGradient(colors: [Color(hex: "6A2CFF"), Color(hex: "FF4FA0"), Color(hex: "FF8A34")], startPoint: .leading, endPoint: .trailing))
            .cornerRadius(24)
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color.white.opacity(0.26), lineWidth: 1.5))
            .shadow(color: Color(hex: "FF4FA0").opacity(0.26), radius: 18, x: 0, y: 10)
        }
        .buttonStyle(ScaleButtonStyle())
        .disabled(isDrawing)
    }

    // MARK: - Utility Buttons
    private var utilityButtons: some View {
        VStack(spacing: 12) {
            BokiGachaUtilityButton(
                iconName: "play.rectangle.fill",
                title: reward.rewardLoaded ? "広告ボーナス" : "広告を準備中",
                subtitle: reward.rewardLoaded ? "動画を見て300コイン獲得" : "少し待つと利用できます",
                gradientColors: reward.rewardLoaded ? [Color(hex: "F59E0B"), Color(hex: "F97316")] : [Color.gray.opacity(0.85), Color.gray.opacity(0.65)],
                isLoading: !reward.rewardLoaded,
                action: startRewardFlow
            )
            BokiGachaUtilityButton(
                iconName: "plus.circle.fill",
                title: "コイン補充",
                subtitle: "毎日広告でコインをゲット",
                gradientColors: [Color(hex: "12B886"), Color(hex: "2DD4BF")],
                action: { generateHapticFeedback(); startRewardFlow() }
            )
        }
    }

    // MARK: - Catalog Button
    private var catalogButton: some View {
        Button(action: { generateHapticFeedback(); showCatalogSheet = true }) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14).fill(Color.white.opacity(0.1)).frame(width: 50, height: 50)
                    Image(systemName: "square.grid.2x2.fill").font(.system(size: 22, weight: .bold)).foregroundColor(Color(hex: "46C0FF"))
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text("おとも一覧").font(.system(size: 18, weight: .bold)).foregroundColor(.white)
                    Text("仲間にしたおともを確認").font(.system(size: 13, weight: .medium)).foregroundColor(.white.opacity(0.7))
                }
                Spacer()
                Text(ownedCountText).font(.system(size: 14, weight: .black, design: .rounded)).foregroundColor(.white)
                    .padding(.horizontal, 12).padding(.vertical, 8)
                    .background(Capsule().fill(Color.white.opacity(0.08)))
            }
            .padding(.horizontal, 18).padding(.vertical, 16)
            .background(RoundedRectangle(cornerRadius: 24).fill(Color.white.opacity(0.08)).overlay(RoundedRectangle(cornerRadius: 24).stroke(Color.white.opacity(0.14), lineWidth: 1.2)))
        }
        .buttonStyle(ScaleButtonStyle())
    }

    // MARK: - Chip
    private func chipView(title: String, color: Color) -> some View {
        Text(title).font(.system(size: 13, weight: .black, design: .rounded)).foregroundColor(.white)
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(Capsule().fill(color.opacity(0.18)).overlay(Capsule().stroke(color.opacity(0.42), lineWidth: 1)))
    }

    // MARK: - Actions
    private func refreshResources() {
        authManager.getUserMoney { money in
            DispatchQueue.main.async { userMoney = money }
        }
        authManager.fetchAvatars {
            DispatchQueue.main.async {
                ownedAvatarNames = Set(authManager.avatars.map(\.name))
            }
        }
    }

    private func startRewardFlow() {
        generateHapticFeedback()
        audioManager.playSound()
        reward.ShowReward()
    }

    private func startDrawFlow() {
        guard !isDrawing else { return }
        guard userMoney >= cost else {
            generateHapticFeedback()
            showInsufficientCoinsAlert = true
            return
        }
        generateHapticFeedback()
        audioManager.playKetteiSound()
        isDrawing = true

        let drawnItem = gachaMachine.drawGacha()
        authManager.decreaseUserMoney(by: cost) { success in
            guard success else {
                completeDrawWithError("コインの更新に失敗しました。時間をおいてもう一度試してください。")
                return
            }
            let avatar = Avatar(
                name: drawnItem.name,
                attack: drawnItem.attack,
                health: drawnItem.health,
                usedFlag: ownedAvatarNames.isEmpty ? 1 : 0,
                count: 1
            )
            authManager.addAvatarToUser(avatar: avatar) { success in
                if success {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        animatingItem = drawnItem
                        showAnimation = true
                    }
                } else {
                    authManager.addMoney(amount: cost)
                    completeDrawWithError("おともの保存に失敗したため、コインを元に戻しました。")
                }
            }
        }
    }

    private func completeDrawWithError(_ message: String) {
        DispatchQueue.main.async {
            refreshResources()
            isDrawing = false
            drawErrorMessage = message
            showDrawErrorAlert = true
        }
    }

    private func checkTitleAwards() {
        guard let userId = authManager.currentUserId else { return }
        countAvatarsForUser(userId: userId) { count in
            if count > 9 {
                authManager.checkTitles(userId: userId, title: "おとも１０種類制覇") { exists in
                    if !exists { authManager.saveTitleForUser(userId: userId, title: "おとも１０種類制覇") }
                }
            }
            if count > 19 {
                authManager.checkTitles(userId: userId, title: "おとも２０種類制覇") { exists in
                    if !exists { authManager.saveTitleForUser(userId: userId, title: "おとも２０種類制覇") }
                }
            }
        }
        refreshResources()
    }

    private func countAvatarsForUser(userId: String, completion: @escaping (Int) -> Void) {
        let ref = Database.database().reference().child("users").child(userId).child("avatars")
        ref.observeSingleEvent(of: .value) { snapshot in completion(Int(snapshot.childrenCount)) }
    }
}

// MARK: - Particle Field
private struct BokiGachaParticleField: View {
    @State private var animate = false

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                ForEach(0..<24, id: \.self) { index in
                    Circle()
                        .fill(Color.white.opacity(index.isMultiple(of: 2) ? 0.34 : 0.18))
                        .frame(width: CGFloat(2 + index % 4), height: CGFloat(2 + index % 4))
                        .position(x: starX(index: index, width: proxy.size.width), y: starY(index: index, height: proxy.size.height))
                        .opacity(animate ? 1 : 0.25).scaleEffect(animate ? 1.15 : 0.8)
                        .animation(.easeInOut(duration: 1.6 + Double(index % 5) * 0.28).repeatForever(autoreverses: true), value: animate)
                }
            }
            .onAppear { animate = true }
        }
        .allowsHitTesting(false)
    }

    private func starX(index: Int, width: CGFloat) -> CGFloat { CGFloat(abs(sin(Double(index * 37) * 0.73))) * width }
    private func starY(index: Int, height: CGFloat) -> CGFloat { CGFloat(abs(cos(Double(index * 29) * 0.61))) * height }
}

// MARK: - Utility Button
private struct BokiGachaUtilityButton: View {
    let iconName: String
    let title: String
    let subtitle: String
    let gradientColors: [Color]
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: iconName).font(.system(size: 22, weight: .bold))
                VStack(alignment: .leading, spacing: 3) {
                    Text(title).font(.system(size: 14, weight: .semibold))
                    Text(subtitle).font(.system(size: 18, weight: .black)).lineLimit(2).minimumScaleFactor(0.8)
                }
                Spacer()
                Image(systemName: "chevron.right").font(.system(size: 16, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 20).padding(.vertical, 16)
            .background(LinearGradient(colors: gradientColors, startPoint: .leading, endPoint: .trailing))
            .cornerRadius(22)
            .overlay(RoundedRectangle(cornerRadius: 22).stroke(Color.white.opacity(0.22), lineWidth: 1.2))
            .overlay {
                if isLoading {
                    ZStack {
                        RoundedRectangle(cornerRadius: 22).fill(Color.black.opacity(0.26))
                        ProgressView().progressViewStyle(CircularProgressViewStyle(tint: .white))
                    }
                }
            }
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// MARK: - Catalog Sheet
struct BokiGachaCatalogSheet: View {
    let items: [GachaManager.Item]
    let ownedAvatarNames: Set<String>

    @Environment(\.dismiss) private var dismiss
    @State private var selectedRarity: GachaManager.Rarity? = nil
    @State private var selectedItem: GachaManager.Item? = nil

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]
    private let totalWeight: Int

    init(items: [GachaManager.Item], ownedAvatarNames: Set<String>) {
        self.items = items
        self.ownedAvatarNames = ownedAvatarNames
        self.totalWeight = items.map(\.probability).reduce(0, +)
    }

    private var filteredItems: [GachaManager.Item] {
        guard let rarity = selectedRarity else { return items }
        return items.filter { $0.rarity.raritySortOrder == rarity.raritySortOrder }
    }

    private var uniqueRarities: [GachaManager.Rarity] {
        var seen = Set<Int>()
        return items.compactMap { item in
            let order = item.rarity.raritySortOrder
            return seen.insert(order).inserted ? item.rarity : nil
        }.sorted { $0.raritySortOrder < $1.raritySortOrder }
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.08, green: 0.08, blue: 0.12), Color(red: 0.11, green: 0.11, blue: 0.17)], startPoint: .top, endPoint: .bottom).ignoresSafeArea()

            VStack(spacing: 0) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("レギュラーガチャのおとも一覧").font(.system(size: 24, weight: .bold, design: .rounded)).foregroundColor(.white)
                        Text("\(items.count)体のおともを確認できます").font(.system(size: 14, weight: .medium)).foregroundColor(.white.opacity(0.65))
                    }
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark").font(.system(size: 16, weight: .bold)).foregroundColor(.white)
                            .frame(width: 38, height: 38).background(Circle().fill(Color.white.opacity(0.12)))
                    }
                }
                .padding(.horizontal, 20).padding(.top, 18)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        Button(action: { withAnimation(.spring(response: 0.3)) { selectedRarity = nil } }) {
                            Text("すべて").font(.system(size: 14, weight: .semibold, design: .rounded))
                                .foregroundColor(selectedRarity == nil ? .white : Color.white.opacity(0.8))
                                .padding(.horizontal, 16).padding(.vertical, 8)
                                .background(Capsule().fill(selectedRarity == nil ? Color.white.opacity(0.8) : Color.white.opacity(0.15)))
                        }.buttonStyle(.plain)

                        ForEach(uniqueRarities, id: \.rawValue) { rarity in
                            Button(action: { withAnimation(.spring(response: 0.3)) { selectedRarity = rarity } }) {
                                Text(rarity.displayString).font(.system(size: 14, weight: .semibold, design: .rounded))
                                    .foregroundColor(selectedRarity?.raritySortOrder == rarity.raritySortOrder ? .white : rarity.displayColor.opacity(0.8))
                                    .padding(.horizontal, 16).padding(.vertical, 8)
                                    .background(Capsule().fill(selectedRarity?.raritySortOrder == rarity.raritySortOrder ? rarity.displayColor.opacity(0.8) : rarity.displayColor.opacity(0.15)))
                                    .overlay(Capsule().stroke(rarity.displayColor.opacity(selectedRarity?.raritySortOrder == rarity.raritySortOrder ? 0 : 0.3), lineWidth: 1))
                            }.buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 20).padding(.top, 14)
                }

                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(filteredItems, id: \.name) { item in
                            BokiCatalogCardView(item: item, isOwned: ownedAvatarNames.contains(item.name), isSelected: selectedItem?.name == item.name, totalWeight: totalWeight)
                                .onTapGesture {
                                    generateHapticFeedback()
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { selectedItem = item }
                                }
                        }
                    }
                    .padding(.horizontal, 16).padding(.top, 18).padding(.bottom, 100)
                }
            }

            if let item = selectedItem {
                BokiCatalogDetailOverlay(item: item, isOwned: ownedAvatarNames.contains(item.name), totalWeight: totalWeight) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { selectedItem = nil }
                }
            }
        }
    }
}

private struct BokiCatalogCardView: View {
    let item: GachaManager.Item
    let isOwned: Bool
    let isSelected: Bool
    let totalWeight: Int
    @State private var shimmer = false

    private var dropRateText: String {
        let pct = Double(item.probability) / Double(max(totalWeight, 1)) * 100
        return pct >= 10 ? String(format: "%.0f%%", pct) : String(format: "%.1f%%", pct)
    }

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                if item.rarity.raritySortOrder == 4 {
                    RoundedRectangle(cornerRadius: 16).fill(item.rarity.displayColor.opacity(0.22)).blur(radius: 10)
                }
                RoundedRectangle(cornerRadius: 16).fill(item.rarity.backgroundGradient)
                RoundedRectangle(cornerRadius: 16).stroke(isSelected ? item.rarity.displayColor : Color.white.opacity(0.1), lineWidth: isSelected ? 2 : 1)

                VStack(spacing: 8) {
                    ZStack {
                        if item.rarity.raritySortOrder >= 3 {
                            Circle().fill(AngularGradient(colors: [.yellow, .orange, .yellow, .white, .yellow], center: .center))
                                .frame(width: 64, height: 64).blur(radius: 14).rotationEffect(.degrees(shimmer ? 360 : 0))
                        }
                        Image(isOwned ? item.name : "\(item.name)_シルエット")
                            .resizable().scaledToFit().frame(width: 66, height: 66).opacity(isOwned ? 1 : 0.4)
                    }
                    Text(item.rarity.displayString).font(.system(size: 10, weight: .bold)).foregroundColor(.white)
                        .padding(.horizontal, 8).padding(.vertical, 4).background(Capsule().fill(item.rarity.displayColor.opacity(0.8)))
                }
                .padding(12)
            }
            .frame(height: 128)

            VStack(spacing: 4) {
                Text(isOwned ? item.name : "???").font(.system(size: 12, weight: .bold)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.7)
                Text("出現率 \(dropRateText)").font(.system(size: 10, weight: .medium)).foregroundColor(item.rarity.displayColor)
            }
        }
        .scaleEffect(isSelected ? 1.03 : 1.0).animation(.spring(response: 0.25, dampingFraction: 0.8), value: isSelected)
        .onAppear {
            if item.rarity.raritySortOrder >= 3 {
                withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) { shimmer = true }
            }
        }
    }
}

private struct BokiCatalogDetailOverlay: View {
    let item: GachaManager.Item
    let isOwned: Bool
    let totalWeight: Int
    let onClose: () -> Void
    @State private var appear = false
    @State private var floatAnimation = false
    @State private var glowAnimation = false

    private var dropRateText: String {
        let pct = Double(item.probability) / Double(max(totalWeight, 1)) * 100
        return pct >= 10 ? String(format: "%.0f%%", pct) : String(format: "%.1f%%", pct)
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.72).ignoresSafeArea().onTapGesture { onClose() }

            VStack(spacing: 22) {
                HStack {
                    Spacer()
                    Button(action: onClose) {
                        Image(systemName: "xmark").font(.system(size: 16, weight: .bold)).foregroundColor(.white)
                            .frame(width: 36, height: 36).background(Circle().fill(Color.white.opacity(0.18)))
                    }
                }

                Text(item.rarity.displayString).font(.system(size: 14, weight: .bold, design: .rounded)).foregroundColor(.white)
                    .padding(.horizontal, 20).padding(.vertical, 8).background(Capsule().fill(item.rarity.displayColor.opacity(0.92)))

                ZStack {
                    Circle().fill(RadialGradient(colors: [item.rarity.glowColor, Color.clear], center: .center, startRadius: 0, endRadius: 120))
                        .frame(width: 240, height: 240).scaleEffect(glowAnimation ? 1.08 : 0.92)
                    Image(isOwned ? item.name : "\(item.name)_シルエット")
                        .resizable().scaledToFit().frame(width: 170, height: 170).opacity(isOwned ? 1 : 0.5)
                        .shadow(color: item.rarity.displayColor.opacity(0.45), radius: 18, x: 0, y: 10)
                        .offset(y: floatAnimation ? -8 : 8)
                }

                VStack(spacing: 6) {
                    Text(isOwned ? item.name : "???").font(.system(size: 28, weight: .bold, design: .rounded)).foregroundColor(.white).multilineTextAlignment(.center)
                    Text("出現率 \(dropRateText)").font(.system(size: 14, weight: .bold)).foregroundColor(item.rarity.displayColor)
                        .padding(.horizontal, 14).padding(.vertical, 8).background(Capsule().fill(item.rarity.displayColor.opacity(0.16)))
                }

                if isOwned {
                    HStack(spacing: 36) {
                        BokiStatDisplay(icon: "heart.fill", value: item.health, label: "HP", color: .red)
                        BokiStatDisplay(icon: "bolt.fill", value: item.attack, label: "ATK", color: .blue)
                    }
                }
            }
            .padding(24)
            .background(RoundedRectangle(cornerRadius: 32).fill(LinearGradient(colors: [Color(red: 0.15, green: 0.15, blue: 0.2), Color(red: 0.1, green: 0.1, blue: 0.15)], startPoint: .top, endPoint: .bottom)).overlay(RoundedRectangle(cornerRadius: 32).stroke(item.rarity.displayColor.opacity(0.55), lineWidth: 2)))
            .padding(.horizontal, 28)
            .scaleEffect(appear ? 1 : 0.82).opacity(appear ? 1 : 0)
        }
        .onAppear {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { appear = true }
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) { floatAnimation = true }
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) { glowAnimation = true }
        }
    }
}

private struct BokiStatDisplay: View {
    let icon: String; let value: Int; let label: String; let color: Color

    var body: some View {
        VStack(spacing: 8) {
            ZStack { Circle().fill(color.opacity(0.2)).frame(width: 56, height: 56); Image(systemName: icon).font(.system(size: 24, weight: .bold)).foregroundColor(color) }
            Text("\(value)").font(.system(size: 24, weight: .bold, design: .rounded)).foregroundColor(.white)
            Text(label).font(.system(size: 12, weight: .medium, design: .rounded)).foregroundColor(.white.opacity(0.6))
        }
    }
}

// MARK: - Result View
private struct BokiGachaResultView: View {
    let item: GachaManager.Item
    let cost: Int
    let onClose: () -> Void
    let onPlayAgain: () -> Void
    @State private var showContent = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.52).ignoresSafeArea()

            VStack(spacing: 20) {
                Text(item.rarity.displayString).font(.system(size: 16, weight: .black, design: .rounded)).foregroundColor(.white)
                    .padding(.horizontal, 16).padding(.vertical, 8)
                    .background(Capsule().fill(LinearGradient(colors: item.rarity.gradientColors, startPoint: .leading, endPoint: .trailing)))

                ZStack {
                    Circle().fill(item.rarity.glowColor).frame(width: 210, height: 210).blur(radius: 18)
                    Circle().fill(Color.white.opacity(0.16)).frame(width: 174, height: 174)
                    Image(item.name).resizable().scaledToFit().frame(width: 142, height: 142).shadow(color: .black.opacity(0.24), radius: 14, x: 0, y: 10)
                }

                VStack(spacing: 8) {
                    Text("NEW OTOMO").font(.system(size: 12, weight: .heavy, design: .rounded)).tracking(2).foregroundColor(Color("fontGray").opacity(0.6))
                    Text(item.name).font(.system(size: 30, weight: .black)).foregroundColor(Color("fontGray")).multilineTextAlignment(.center)
                    Text(item.rarity.displayString).font(.system(size: 14, weight: .medium)).foregroundColor(item.rarity.displayColor)
                }

                HStack(spacing: 12) {
                    resultStatCard(title: "HP", value: item.health, color: .pink)
                    resultStatCard(title: "ATK", value: item.attack, color: .orange)
                }

                VStack(spacing: 10) {
                    Button(action: { generateHapticFeedback(); onPlayAgain() }) {
                        HStack(spacing: 10) {
                            Image(systemName: "arrow.clockwise.circle.fill").font(.system(size: 22, weight: .bold))
                            Text("もう一度引く").font(.system(size: 20, weight: .black))
                            Text("\(cost)コイン").font(.system(size: 13, weight: .bold)).foregroundColor(.white.opacity(0.82))
                        }
                        .foregroundColor(.white).frame(maxWidth: .infinity).frame(height: 58)
                        .background(LinearGradient(colors: [Color(hex: "6A2CFF"), Color(hex: "FF4FA0"), Color(hex: "FF8A34")], startPoint: .leading, endPoint: .trailing))
                        .cornerRadius(18)
                    }.buttonStyle(ScaleButtonStyle())

                    Button(action: { generateHapticFeedback(); onClose() }) {
                        Text("閉じる").font(.system(size: 17, weight: .bold)).foregroundColor(Color("fontGray"))
                            .frame(maxWidth: .infinity).frame(height: 52)
                            .background(RoundedRectangle(cornerRadius: 18).fill(Color.black.opacity(0.05)))
                    }.buttonStyle(ScaleButtonStyle())
                }
            }
            .padding(24).frame(maxWidth: 360)
            .background(RoundedRectangle(cornerRadius: 32).fill(Color.white).shadow(color: .black.opacity(0.24), radius: 20, x: 0, y: 10))
            .scaleEffect(showContent ? 1 : 0.92).opacity(showContent ? 1 : 0)
        }
        .onAppear { withAnimation(.spring(response: 0.48, dampingFraction: 0.8)) { showContent = true } }
    }

    private func resultStatCard(title: String, value: Int, color: Color) -> some View {
        VStack(spacing: 8) {
            Text(title).font(.system(size: 12, weight: .heavy, design: .rounded)).foregroundColor(color)
            Text("\(value)").font(.system(size: 24, weight: .black, design: .rounded)).foregroundColor(Color("fontGray")).monospacedDigit()
        }
        .frame(maxWidth: .infinity).padding(.vertical, 14)
        .background(RoundedRectangle(cornerRadius: 18).fill(color.opacity(0.1)))
    }
}

struct GachaView_Previews: PreviewProvider {
    static var previews: some View {
        GachaView()
    }
}
