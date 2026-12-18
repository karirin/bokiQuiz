//
//  QuizResultComponents.swift
//  it
//
//  通常クイズの結果画面（学習レポート型）とレベルアップカードの部品。
//

import SwiftUI

// MARK: - Palette

/// 結果画面の色。Color(questHex:)は固定色なので、面や文字はダークモードで切り替える。
enum QuestParityResultPalette {
    static func dynamic(_ light: String, _ dark: String) -> Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color(questHex: dark)) : UIColor(Color(questHex: light))
        })
    }

    static let screen = dynamic("F2F4F8", "000000")
    static let card = Color(.secondarySystemGroupedBackground)
    static let track = dynamic("E8ECF3", "2C2F36")
    static let progress = Color(questHex: "2F7CF6")
    static let segmentBackground = dynamic("E3E7EF", "1F2229")
    static let segmentSelected = dynamic("FFFFFF", "3A3D45")
    static let barBorder = dynamic("E3E7EF", "2C2F36")
    static let outline = dynamic("C9D0DD", "4A4F5A")
    static let primaryButton = Color(questHex: "2F6FDB")
    static let primaryText = dynamic("1B2333", "F2F4F8")

    static let expBackground = dynamic("EFEAFE", "2E2650")
    static let expText = dynamic("5B3FD0", "C9B8FF")
    static let coinBackground = dynamic("FFF4D6", "3D3115")
    static let coinText = dynamic("8A5A00", "F5C451")

    static let incorrectBadge = dynamic("FDE8E8", "4A1E1E")
    static let incorrectText = dynamic("C62828", "FF8A80")
    static let correctBadge = dynamic("E3F4E5", "1C3A22")
    static let correctText = dynamic("1E7B34", "7DDB8E")
    static let userAnswerBackground = dynamic("FDF2F2", "3A1F1F")
    static let correctAnswerBackground = dynamic("EEF6EE", "1D3322")
}

private extension Font {
    static func questParityResultRounded(_ size: CGFloat, _ weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }
}

struct QuestParityOtomoExperienceResultCard: View {
    let award: QuestParityOtomoExperienceAward

    var body: some View {
        HStack(spacing: 12) {
            Image(questParityOtomo: award.name)
                .resizable()
                .scaledToFit()
                .frame(width: 42, height: 42)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text("オトモ経験値")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(award.name)
                    .font(.subheadline.bold())
            }
            Spacer(minLength: 8)
            Text("+\(award.experience) EXP")
                .font(.questParityResultRounded(16))
                .foregroundStyle(QuestParityResultPalette.expText)
                .monospacedDigit()
        }
        .padding(14)
        .background(QuestParityResultPalette.card, in: RoundedRectangle(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Reward modal

struct QuestParityResultExperienceProgress: Equatable {
    let level: Int
    let current: Int
    let required: Int

    static func player(level: Int, experience: Int) -> Self {
        let level = max(1, level)
        let required = playerRequirement(level)
        return Self(level: level, current: min(max(0, experience), required), required: required)
    }

    static func playerRequirement(_ level: Int) -> Int {
        let (required, overflow) = level.multipliedReportingOverflow(by: 100)
        return overflow ? Int.max : required
    }

    static func otomo(experience: Int) -> Self {
        let growth = QuestParityOtomoProgress(experience: experience)
        return Self(level: growth.level, current: growth.current, required: growth.required)
    }

    var fraction: Double { required == 0 ? 1 : Double(current) / Double(required) }
}

struct QuestParityResultOtomoReward {
    let name: String
    let gain: Int
    let progress: QuestParityResultExperienceProgress?
    let previousProgress: QuestParityResultExperienceProgress?
}

struct QuestParityResultRewardCard: View {
    let victory: Bool
    let playerGain: Int
    let player: QuestParityResultExperienceProgress
    var previousPlayer: QuestParityResultExperienceProgress? = nil
    var otomo: QuestParityResultOtomoReward? = nil
    let coins: Int
    var items: [InventoryReward] = []
    var isPending = false
    let onContinue: () -> Void

    private var playerTint: Color { QuestParityResultPalette.dynamic("285FC5", "ADC9FF") }
    private var outcomeTint: Color { victory ? QuestParityResultPalette.correctText : QuestParityResultPalette.incorrectText }

    var body: some View {
        VStack(spacing: 15) {
            header
            VStack(spacing: 9) {
                QuestParityResultRewardGrowthRow(
                    title: "あなた", gain: playerGain, progress: player, previousProgress: previousPlayer,
                    requiredExperience: QuestParityResultExperienceProgress.playerRequirement,
                    tint: playerTint, surface: QuestParityResultPalette.dynamic("EDF4FF", "1C2B47")
                ) {
                    Image(systemName: "person.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(playerTint)
                }

                if let otomo {
                    QuestParityResultRewardGrowthRow(
                        title: "オトモ", name: otomo.name, gain: otomo.gain,
                        progress: otomo.progress, previousProgress: otomo.previousProgress,
                        requiredExperience: QuestParityOtomoProgress.requiredExperience(from:),
                        tint: QuestParityResultPalette.expText, surface: QuestParityResultPalette.expBackground
                    ) {
                        Image(questParityOtomo: otomo.name).resizable().scaledToFit().padding(3)
                    }
                    .accessibilityIdentifier("companion.result.growth")
                }

                coinRow

                ForEach(Array(items.enumerated()), id: \.offset) { entry in
                    let item = entry.element
                    HStack(spacing: 8) {
                        InventoryItemArtworkView(type: item.type, width: 28, height: 28, cornerRadius: 8)
                            .accessibilityHidden(true)
                        Text(item.type.displayName)
                        Spacer(minLength: 8)
                        Text("×\(item.amount)").monospacedDigit()
                    }
                    .font(.footnote.weight(.semibold))
                    .padding(10)
                    .background(QuestParityResultPalette.screen, in: RoundedRectangle(cornerRadius: 11))
                    .accessibilityElement(children: .combine)
                }

                if isPending {
                    Text("経験値は同期後に反映されます")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            Button(action: onContinue) {
                Text("続ける")
                    .font(.system(.headline, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, minHeight: 46)
                    .padding(.horizontal, 12)
                    .background(Color(questHex: "285FC5"), in: RoundedRectangle(cornerRadius: 13))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("result.reward.continue")
        }
        .padding(19)
        .frame(maxWidth: 342)
        .background {
            RoundedRectangle(cornerRadius: 25)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.24), radius: 22, y: 10)
        }
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(.isModal)
        .accessibilityAction(.escape, onContinue)
        .accessibilityIdentifier("result.reward.modal")
    }

    private var header: some View {
        VStack(spacing: 6) {
            Image(systemName: victory ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 29, weight: .semibold))
                .foregroundStyle(outcomeTint)
                .frame(width: 53, height: 53)
                .background(victory ? QuestParityResultPalette.correctBadge : QuestParityResultPalette.incorrectBadge, in: Circle())
                .accessibilityHidden(true)
            Text(victory ? "クリア！" : "ゲームオーバー")
                .font(.system(.title, design: .rounded, weight: .heavy))
                .accessibilityAddTraits(.isHeader)
            Text("今回の報酬")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
    }

    private var coinRow: some View {
        HStack(spacing: 8) {
            Image("コイン").resizable().scaledToFit().frame(width: 16, height: 16)
                .accessibilityHidden(true)
            Text("コイン").font(.footnote.bold())
            Spacer(minLength: 8)
            Text("+\(coins)").font(.headline.monospacedDigit())
        }
        .foregroundStyle(QuestParityResultPalette.coinText)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(QuestParityResultPalette.coinBackground, in: RoundedRectangle(cornerRadius: 11))
        .accessibilityElement(children: .combine)
    }
}

private struct QuestParityResultRewardGrowthRow<Icon: View>: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.colorScheme) private var colorScheme
    @State private var animationProgress: QuestParityResultExperienceProgress?
    @State private var finishedAnimation: AnimationTarget?

    let title: String
    var name: String? = nil
    let gain: Int
    let progress: QuestParityResultExperienceProgress?
    let previousProgress: QuestParityResultExperienceProgress?
    let requiredExperience: (Int) -> Int
    let tint: Color
    let surface: Color
    @ViewBuilder let icon: () -> Icon

    private var layout: AnyLayout {
        typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 6))
            : AnyLayout(HStackLayout(spacing: 8))
    }

    private var animationTarget: AnimationTarget {
        .init(start: previousProgress, end: progress, reduceMotion: reduceMotion)
    }

    private var isAnimating: Bool {
        guard !reduceMotion, let start = previousProgress, let end = progress else { return false }
        return start != end && start.level <= end.level && finishedAnimation != animationTarget
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            layout {
                HStack(spacing: 10) {
                    icon()
                        .frame(width: 42, height: 42)
                        .background(Color.white.opacity(colorScheme == .dark ? 0.10 : 0.8),
                                    in: RoundedRectangle(cornerRadius: 12))
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 1) {
                        if let name {
                            Text(title).font(.caption2.weight(.semibold)).foregroundStyle(.secondary)
                            Text(name).font(.callout.bold())
                        } else {
                            Text(title).font(.callout.bold())
                        }
                    }
                    .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Text("+\(gain) EXP")
                    .font(.system(.headline, design: .rounded, weight: .heavy).monospacedDigit())
                    .foregroundStyle(tint)
            }

            if let progress {
                let displayed = isAnimating ? animationProgress ?? previousProgress ?? progress : progress
                gauge(displayed: displayed, final: progress)
            }
        }
        .padding(12)
        .background(surface, in: RoundedRectangle(cornerRadius: 16))
        .accessibilityElement(children: .combine)
        .task(id: animationTarget) {
            await animateProgress()
        }
    }

    private func gauge(displayed: QuestParityResultExperienceProgress, final: QuestParityResultExperienceProgress) -> some View {
        let oldLevel = previousProgress?.level ?? final.level
        let didLevelUp = oldLevel < final.level
        let showsLevelUp = didLevelUp && !isAnimating
        let levelText = showsLevelUp ? "Lv. \(oldLevel) → Lv. \(final.level)" : "Lv. \(displayed.level)"
        return VStack(alignment: .leading, spacing: 6) {
            if didLevelUp {
                Label("レベルアップ！", systemImage: "sparkles")
                    .foregroundStyle(tint)
                    .opacity(showsLevelUp ? 1 : 0)
            }
            layout {
                Text(levelText)
                    .foregroundStyle(tint)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(displayed.required == 0 ? "レベルMAX" : "\(displayed.current) / \(displayed.required) EXP")
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            GeometryReader { proxy in
                Capsule()
                    .fill(tint.opacity(0.16))
                    .overlay(alignment: .leading) {
                        Capsule()
                            .fill(tint.gradient)
                            .frame(width: proxy.size.width * displayed.fraction)
                    }
            }
            .frame(height: 6)
            .accessibilityHidden(true)
        }
        .font(.caption.weight(.semibold))
        .accessibilityRepresentation {
            Text(didLevelUp ? "レベル\(oldLevel)から\(final.level)にアップ" : "レベル\(final.level)")
            Text(final.required == 0 ? "レベルMAX" : "経験値\(final.current)／\(final.required)")
        }
    }

    private struct AnimationTarget: Equatable {
        let start: QuestParityResultExperienceProgress?
        let end: QuestParityResultExperienceProgress?
        let reduceMotion: Bool
    }

    @MainActor
    private func animateProgress() async {
        animationProgress = nil
        guard isAnimating, let start = previousProgress, let end = progress else { return }

        let target = animationTarget
        animationProgress = start
        let levels = end.level - start.level + 1
        let stepDuration = min(0.55, 1.65 / Double(levels))
        for level in start.level...end.level {
            let required = level == end.level ? end.required : requiredExperience(level)
            if level != start.level {
                animationProgress = .init(level: level, current: 0, required: required)
            }
            let experience = level == end.level ? end.current : required
            do {
                try await Task.sleep(for: .milliseconds(70))
                withAnimation(.easeOut(duration: stepDuration)) {
                    animationProgress = .init(level: level, current: experience, required: required)
                }
                try await Task.sleep(for: .seconds(stepDuration))
            } catch {
                return
            }
        }
        finishedAnimation = target
    }
}

#Preview("報酬・ユーザーとオトモ") {
    QuestParityResultRewardCard(
        victory: true,
        playerGain: 40,
        player: .player(level: 3, experience: 20),
        previousPlayer: .player(level: 2, experience: 180),
        otomo: .init(name: "ネッキー", gain: 25, progress: .otomo(experience: 110),
                     previousProgress: .otomo(experience: 85)),
        coins: 20,
        onContinue: {}
    )
    .padding(20)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(QuestParityResultPalette.screen)
}


extension QuestParityResultExperienceProgress {
    static func previousPlayer(final: Self, gain: Int) -> Self {
        var level = final.level
        var current = final.current - max(0, gain)
        while current < 0 && level > 1 { level -= 1; current += playerRequirement(level) }
        return .player(level: level, experience: max(0, current))
    }
}
