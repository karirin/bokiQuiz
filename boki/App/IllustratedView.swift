//
//  IllustratedView.swift
//  it
//
//  Catalog design shared with itQuiz.
//

import SwiftUI
import UIKit

// MARK: - Illustrated View
struct IllustratedView: View {

    // MARK: - Item Model
    struct Item: Identifiable {
        let name: String
        let attack: Int
        let probability: Int
        let health: Int
        let rarity: Rarity
        var id: String { name }
    }

    // MARK: - Rarity Enum
    enum Rarity: CaseIterable {
        case normal, rare, superRare, ultraRare, legendRare, mythicRare

        var displayString: String {
            switch self {
            case .normal: return "ノーマル"
            case .rare: return "レア"
            case .superRare: return "スーパーレア"
            case .ultraRare: return "ウルトラレア"
            case .legendRare: return "レジェンド"
            case .mythicRare: return "神レア"
            }
        }

        var color: Color {
            switch self {
            case .normal: return Color(red: 0.6, green: 0.6, blue: 0.65)
            case .rare: return Color(red: 0.3, green: 0.5, blue: 0.9)
            case .superRare: return Color(red: 0.6, green: 0.3, blue: 0.9)
            case .ultraRare: return Color(red: 0.95, green: 0.6, blue: 0.2)
            case .mythicRare: return Color(hex: "7CECF3")
            case .legendRare: return Color(red: 0.95, green: 0.8, blue: 0.2)
            }
        }

        var gradient: LinearGradient {
            switch self {
            case .normal:
                return LinearGradient(
                    colors: [Color(red: 0.5, green: 0.5, blue: 0.55), Color(red: 0.4, green: 0.4, blue: 0.45)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .rare:
                return LinearGradient(
                    colors: [Color(red: 0.3, green: 0.5, blue: 0.95), Color(red: 0.2, green: 0.4, blue: 0.8)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .superRare:
                return LinearGradient(
                    colors: [Color(red: 0.7, green: 0.3, blue: 0.95), Color(red: 0.5, green: 0.2, blue: 0.8)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .ultraRare:
                return LinearGradient(
                    colors: [Color(red: 1, green: 0.6, blue: 0.2), Color(red: 0.9, green: 0.4, blue: 0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .mythicRare:
                return LinearGradient(colors: [Color(hex: "2179BF"), Color(hex: "823ED3")],
                                      startPoint: .topLeading, endPoint: .bottomTrailing)
            case .legendRare:
                return LinearGradient(
                    colors: [Color(red: 1, green: 0.9, blue: 0.3), Color(red: 0.95, green: 0.7, blue: 0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        }

        var backgroundGradient: LinearGradient {
            switch self {
            case .normal:
                return LinearGradient(
                    colors: [Color(red: 0.2, green: 0.2, blue: 0.25), Color(red: 0.15, green: 0.15, blue: 0.18)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .rare:
                return LinearGradient(
                    colors: [Color(red: 0.1, green: 0.15, blue: 0.3), Color(red: 0.08, green: 0.1, blue: 0.2)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .superRare:
                return LinearGradient(
                    colors: [Color(red: 0.2, green: 0.1, blue: 0.3), Color(red: 0.15, green: 0.08, blue: 0.25)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .ultraRare:
                return LinearGradient(
                    colors: [Color(red: 0.25, green: 0.15, blue: 0.1), Color(red: 0.2, green: 0.1, blue: 0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .mythicRare:
                return LinearGradient(colors: [Color(hex: "103E59"), Color(hex: "301C58")],
                                      startPoint: .topLeading, endPoint: .bottomTrailing)
            case .legendRare:
                return LinearGradient(
                    colors: [Color(red: 0.25, green: 0.22, blue: 0.1), Color(red: 0.2, green: 0.18, blue: 0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        }
    }

    // MARK: - Data
    static let catalog: [Item] = {
        var seen = Set<String>()
        let modes = GachaTheme.lineup.map(\.mode) + LimitedGachaEvent.allCases.map(GachaMode.limited)
        return modes.flatMap { GachaManager(mode: $0).catalogItems }
            .filter { seen.insert($0.name).inserted }
            .map { item in
                let rarity: Rarity
                switch item.rarity.catalogTier {
                case .mythicRare: rarity = .mythicRare
                case .normal: rarity = .normal
                case .rare: rarity = .rare
                case .superRare: rarity = .superRare
                case .ultraRare: rarity = .ultraRare
                default: rarity = .legendRare
                }
                return Item(name: item.name, attack: item.attack, probability: item.probability,
                            health: item.health, rarity: rarity)
            }
    }()
    var allItems: [Item] { Self.catalog }
    static let rarityByName = Dictionary(uniqueKeysWithValues: catalog.map { ($0.name, $0.rarity) })

    // MARK: - State
    @State private var selectedItem: Item?
    @State private var selectedRarity: Rarity? = nil
    @ObservedObject var authManager = AuthManager.shared
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var audioManager = AudioManager.shared
    @Binding var isPresenting: Bool

    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
    }

    // Count each catalog character once, even when duplicate avatars are owned.
    private var ownedNames: Set<String> {
        Set(authManager.avatars.map(\.name))
    }

    private var collectedCount: Int {
        let owned = ownedNames
        return allItems.filter { owned.contains($0.name) }.count
    }

    private var collectionProgress: Double {
        allItems.isEmpty ? 0 : Double(collectedCount) / Double(allItems.count)
    }

    private var availableRarities: [Rarity] {
        Rarity.allCases.filter { rarity in
            allItems.contains { $0.rarity == rarity }
        }
    }

    var filteredItems: [Item] {
        if let rarity = selectedRarity {
            return allItems.filter { $0.rarity == rarity }
        }
        return allItems
    }

    // MARK: - Body
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.08, blue: 0.12),
                    Color(red: 0.1, green: 0.1, blue: 0.15)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                headerView

                // Rarity filter
                rarityFilterView
                    .padding(.vertical, 12)

                // Grid
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(filteredItems) { item in
                            Button {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                                    selectedItem = item
                                }
                                generateHapticFeedback()
                                audioManager.playSound()
                            } label: {
                                IllustratedItemCardView(
                                    item: item,
                                    isOwned: ownedNames.contains(item.name),
                                    isSelected: selectedItem?.name == item.name
                                )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(ownedNames.contains(item.name) ? item.name : "未入手のおとも")
                            .accessibilityHint("詳細を表示")
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 100)
                }
            }
            .accessibilityHidden(selectedItem != nil)
            .allowsHitTesting(selectedItem == nil)

            // Detail overlay
            if let item = selectedItem {
                IllustratedDetailOverlayView(
                    item: item,
                    isOwned: ownedNames.contains(item.name),
                    onClose: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            selectedItem = nil
                        }
                    }
                )
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color(red: 0.08, green: 0.08, blue: 0.12), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(leading: backButton.disabled(selectedItem != nil))
        .interactiveSwipeBackEnabled(selectedItem == nil, onBack: { presentationMode.wrappedValue.dismiss() })
        .onAppear {
            authManager.fetchAvatars {}
        }
    }

    // MARK: - Header View
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("おとも図鑑")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text("\(collectedCount) / \(allItems.count) 収集済み")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.6))
            }

            Spacer()

            // Collection progress ring
            ZStack {
                Circle()
                    .stroke(Color.white.opacity(0.1), lineWidth: 4)
                    .frame(width: 50, height: 50)

                Circle()
                    .trim(from: 0, to: CGFloat(collectionProgress))
                    .stroke(
                        LinearGradient(
                            colors: [.purple, .cyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 4, lineCap: .round)
                    )
                    .frame(width: 50, height: 50)
                    .rotationEffect(.degrees(-90))

                Text("\(Int(collectionProgress * 100))%")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
    }

    // MARK: - Rarity Filter View
    private var rarityFilterView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                IllustratedFilterChip(
                    title: "すべて",
                    isSelected: selectedRarity == nil,
                    color: .white
                ) {
                    withAnimation(.spring(response: 0.3)) {
                        selectedRarity = nil
                    }
                }

                ForEach(availableRarities, id: \.self) { rarity in
                    IllustratedFilterChip(
                        title: rarity.displayString,
                        isSelected: selectedRarity == rarity,
                        color: rarity.color
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            selectedRarity = rarity
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
        }
    }

    // MARK: - Back Button
    private var backButton: some View {
        Button(action: {
            generateHapticFeedback()
            presentationMode.wrappedValue.dismiss()
            audioManager.playCancelSound()
        }) {
            HStack(spacing: 6) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                Text("戻る")
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(Color.white.opacity(0.15))
            )
        }
    }
}

private extension IllustratedView.Item {
    var imageName: String {
        IllustratedAvatarAssetResolver.imageName(for: name)
    }
}

private enum IllustratedAvatarAssetResolver {
    /// 未所持でも本物のおとも画像を使い、表示側で黒く塗って隠す。
    /// 専用のシークレット画像は用意しない(本体の形と食い違うため)。
    static func imageName(for name: String) -> String {
        UIImage(named: name) != nil ? name : "questionmark.circle.fill"
    }
}

// MARK: - Filter Chip
private struct IllustratedFilterChip: View {
    let title: String
    let isSelected: Bool
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(isSelected ? .white : color.opacity(0.8))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(isSelected ? color.opacity(0.8) : color.opacity(0.15))
                )
                .overlay(
                    Capsule()
                        .stroke(color.opacity(isSelected ? 0 : 0.3), lineWidth: 1)
                )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Item Card View
private struct IllustratedItemCardView: View {
    let item: IllustratedView.Item
    let isOwned: Bool
    let isSelected: Bool

    @State private var shimmer = false

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                // Background glow for owned items
                if isOwned {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(item.rarity.color.opacity(0.2))
                        .blur(radius: 8)
                }

                // Card background
                RoundedRectangle(cornerRadius: 16)
                    .fill(item.rarity.backgroundGradient)

                // Border
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isSelected ?
                        item.rarity.color :
                        Color.white.opacity(0.1),
                        lineWidth: isSelected ? 2 : 1
                    )

                VStack(spacing: 8) {
                    // Character image
                    ZStack {
                        if isOwned && (item.rarity == .legendRare || item.rarity == .mythicRare) {
                            // Shimmer effect for legend
                            Circle()
                                .fill(
                                    AngularGradient(
                                        colors: [.yellow, .orange, .yellow, .white, .yellow],
                                        center: .center
                                    )
                                )
                                .frame(width: 70, height: 70)
                                .blur(radius: 15)
                                .rotationEffect(.degrees(shimmer ? 360 : 0))
                        }

                        avatarImage(width: 70, height: 70)
                    }

                    // Rarity indicator
                    HStack(spacing: 2) {
                        ForEach(0..<rarityStars, id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .font(.system(size: 8))
                                .foregroundColor(item.rarity.color)
                        }
                    }
                }
                .padding(12)
            }
            .frame(height: 120)

            // Name
            Text(isOwned ? item.name : "???")
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundColor(isOwned ? .white : .white.opacity(0.4))
                .lineLimit(1)
        }
        .scaleEffect(isSelected ? 1.05 : 1)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
        .onAppear {
            if isOwned && (item.rarity == .legendRare || item.rarity == .mythicRare) {
                withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                    shimmer = true
                }
            }
        }
    }

    private var rarityStars: Int {
        switch item.rarity {
        case .normal: return 1
        case .rare: return 2
        case .superRare: return 3
        case .ultraRare: return 4
        case .legendRare: return 5
        case .mythicRare: return 6
        }
    }

    @ViewBuilder
    private func avatarImage(width: CGFloat, height: CGFloat) -> some View {
        let imageName = item.imageName

        if imageName == "questionmark.circle.fill" {
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .frame(width: width, height: height)
                .foregroundColor(.white.opacity(isOwned ? 0.9 : 0.35))
        } else {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: width, height: height)
                .colorMultiply(isOwned ? .white : .black)
        }
    }
}

// MARK: - Detail Overlay View
private struct IllustratedDetailOverlayView: View {
    let item: IllustratedView.Item
    let isOwned: Bool
    let onClose: () -> Void

    @State private var appear = false
    @State private var floatAnimation = false
    @State private var glowAnimation = false

    var body: some View {
        ZStack {
            // Background blur
            Color.black.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture {
                    onClose()
                }

            // Detail card
            VStack(spacing: 24) {
                // Close button
                HStack {
                    Spacer()
                    Button(action: onClose) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(Circle().fill(Color.white.opacity(0.2)))
                    }
                    .accessibilityLabel("詳細を閉じる")
                }

                // Rarity badge
                Text(item.rarity.displayString)
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(
                        Capsule()
                            .fill(item.rarity.gradient)
                    )

                // Character
                ZStack {
                    // Glow effect
                    if isOwned {
                        Circle()
                            .fill(
                                RadialGradient(
                                    colors: [item.rarity.color.opacity(0.5), Color.clear],
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 120
                                )
                            )
                            .frame(width: 240, height: 240)
                            .scaleEffect(glowAnimation ? 1.1 : 0.9)
                    }

                    avatarImage(width: 180, height: 180)
                        .shadow(color: item.rarity.color.opacity(0.5), radius: 20, x: 0, y: 10)
                        .offset(y: floatAnimation ? -10 : 10)
                }

                // Name
                Text(isOwned ? item.name : "???")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                // Stats
                if isOwned {
                    HStack(spacing: 40) {
                        IllustratedStatDisplay(
                            icon: "heart.fill",
                            value: item.health,
                            label: "HP",
                            color: .red
                        )

                        IllustratedStatDisplay(
                            icon: "bolt.fill",
                            value: item.attack,
                            label: "ATK",
                            color: .blue
                        )
                    }
                }
            }
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: 32)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.15, green: 0.15, blue: 0.2),
                                Color(red: 0.1, green: 0.1, blue: 0.15)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 32)
                            .stroke(item.rarity.color.opacity(0.5), lineWidth: 2)
                    )
            )
            .padding(.horizontal, 32)
            .scaleEffect(appear ? 1 : 0.8)
            .opacity(appear ? 1 : 0)
        }
        .accessibilityAddTraits(.isModal)
        .accessibilityAction(.escape, onClose)
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                appear = true
            }
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                floatAnimation = true
            }
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                glowAnimation = true
            }
        }
    }

    @ViewBuilder
    private func avatarImage(width: CGFloat, height: CGFloat) -> some View {
        let imageName = item.imageName

        if imageName == "questionmark.circle.fill" {
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .frame(width: width, height: height)
                .foregroundColor(.white.opacity(isOwned ? 0.9 : 0.4))
        } else {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: width, height: height)
                .colorMultiply(isOwned ? .white : .black)
        }
    }
}

// MARK: - Stat Display
private struct IllustratedStatDisplay: View {
    let icon: String
    let value: Int
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.2))
                    .frame(width: 56, height: 56)

                Image(systemName: icon)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(color)
            }

            Text("\(value)")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            Text(label)
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}

// MARK: - Preview
struct IllustratedView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            IllustratedView(isPresenting: .constant(false))
        }
    }
}
