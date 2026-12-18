import SwiftUI

struct QuestParityCompanionStatusStage: View {
    let name: String
    let experience: Int
    let health: Int
    let attack: Int
    var count: Int = 1
    let rarityTitle: String?
    let rarityDescription: String?
    let rarityColor: Color

    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @State private var stageFeetY: CGFloat?
    @State private var showsDetails = false

    private let panelColor = Color(red: 1, green: 0.988, blue: 0.961)
    private let inset: CGFloat = 8
    private let portraitBottomInset: CGFloat = 28
    private let ringSize: CGFloat = 48

    private var growth: QuestParityOtomoProgress { .init(experience: experience) }
    private var skill: QuestParityOtomoSkill.Details? { QuestParityOtomoSkill(companionName: name)?.details }
    private var stageHeight: CGFloat { verticalSizeClass == .compact ? 154 : 248 }
    private var portraitMaxSize: CGFloat { verticalSizeClass == .compact ? 112 : 196 }

    var body: some View {
        GeometryReader { proxy in
            let contentWidth = min(proxy.size.width, 460)
            let statsWidth = min(68, max(56, contentWidth * 0.18))
            let portraitSize = min(portraitMaxSize, max(1, contentWidth - 2 * inset))

            ZStack(alignment: .bottom) {
                portrait(size: portraitSize)
                    .padding(.bottom, portraitBottomInset)

                skillRibbon
                    .padding(inset)
                    .padding(.leading, verticalSizeClass == .compact ? statsWidth + inset : 0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .overlay(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    levelBadge
                        .padding(.leading, (statsWidth - ringSize) / 2)
                    statsPanel
                        .frame(width: statsWidth)
                }
                .padding(.top, 4)
                .padding(.horizontal, inset)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(width: contentWidth)
            .frame(maxWidth: .infinity)
        }
        .frame(height: stageHeight)
        .background {
            HomeH1Background(anchorY: stageFeetY)
                .allowsHitTesting(false)
        }
        .foregroundStyle(HomeH1Palette.ink)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(HomeH1Palette.ink, lineWidth: HomeH1Palette.borderWidth)
                .allowsHitTesting(false)
        }
        .onPreferenceChange(HomeStageFeetKey.self) { stageFeetY = $0 }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("otomo.status.stage")
        .sheet(isPresented: $showsDetails) {
            QuestParityCompanionStatusDetailSheet(name: name, growth: growth, skill: skill)
        }
    }

    private func portrait(size: CGFloat) -> some View {
        HomeStageView(avatarName: name, size: size)
            .id(name)
            .transition(.scale(scale: 0.85).combined(with: .opacity))
            .background {
                GeometryReader { proxy in
                    Color.clear.preference(
                        key: HomeStageFeetKey.self,
                        value: proxy.frame(in: .global).maxY - size * 0.025
                    )
                }
            }
    }

    private var levelBadge: some View {
        Button {
            showsDetails = true
        } label: {
            HStack(alignment: .top, spacing: 2) {
                ZStack {
                    Circle().fill(panelColor.opacity(0.88))
                    Circle().stroke(HomeH1Palette.experienceTrack, lineWidth: 5)
                    Circle().trim(from: 0, to: growth.fraction)
                        .stroke(HomeH1Palette.experienceFill, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                    Text("Lv.\(growth.level)")
                        .font(.system(size: 12, weight: .heavy, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(HomeH1Palette.experienceFill)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .padding(5)
                }
                .padding(3)
                .frame(width: ringSize, height: ringSize)

                HStack(spacing: 5) {
                    Text(name)
                        .font(.system(size: 12, weight: .heavy, design: .rounded))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                    if let rarityTitle {
                        Text(rarityTitle)
                            .foregroundStyle(rarityColor)
                            .fixedSize()
                    }
                    if count > 1 {
                        Text("×\(count)")
                            .monospacedDigit()
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                    }
                }
                .font(.system(size: 10, weight: .heavy, design: .rounded))
                .padding(.trailing, 7)
                .frame(height: 18)
                .padding(.top, 2)
            }
            .background(alignment: .topLeading) {
                Capsule()
                    .fill(panelColor.opacity(0.88))
                    .frame(height: 18)
                    .padding(.leading, ringSize / 2)
                    .padding(.top, 2)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("otomo.status.progress")
        .accessibilityLabel([
            name, rarityDescription, "所持\(count)体", "レベル\(growth.level)"
        ].compactMap { $0 }.joined(separator: "、"))
        .accessibilityValue(growth.remaining == 0 ? "レベルMAX" : "次のレベルまで\(growth.remaining)EXP")
        .accessibilityHint("レベルと固有スキルの詳細を開きます")
    }

    private var statsPanel: some View {
        VStack(spacing: 5) {
            stat(title: "HP", symbol: "heart.fill", value: health, color: HomeH1Palette.hp)
            Divider().padding(.horizontal, 8)
            stat(title: "攻撃", symbol: "bolt.fill", value: attack, color: HomeH1Palette.attack)
        }
        .padding(.vertical, 4)
        .background(panelColor.opacity(0.88), in: RoundedRectangle(cornerRadius: 12))
    }

    private func stat(title: String, symbol: String, value: Int, color: Color) -> some View {
        VStack(spacing: 1) {
            HStack(spacing: 3) {
                Image(systemName: symbol)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(color)
                Text(title)
                    .font(.system(size: 9, weight: .bold))
            }
            Text(value.formatted())
                .font(.system(size: value >= 1_000 ? 14 : 17, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.65)
        }
        .padding(.horizontal, 3)
        .frame(maxWidth: .infinity, minHeight: 34)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title)\(value)")
    }

    private var skillRibbon: some View {
        Button {
            showsDetails = true
        } label: {
            HStack(spacing: 6) {
                VStack(alignment: .leading, spacing: 2) {
                    Label {
                        Text(skill?.title ?? "固有スキルなし")
                    } icon: {
                        Image(systemName: "sparkles")
                            .foregroundStyle(HomeH1Palette.experienceFill)
                    }
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                    .lineLimit(1)
                    if let skill {
                        Text(skill.description)
                            .font(.system(size: 10, weight: .medium))
                            .foregroundStyle(HomeH1Palette.ink.opacity(0.8))
                            .lineLimit(verticalSizeClass == .compact ? 1 : 2)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: "chevron.right")
                    .font(.system(size: 8, weight: .bold))
            }
            .padding(.horizontal, 10)
            .frame(height: 44)
            .background(panelColor.opacity(0.8), in: RoundedRectangle(cornerRadius: 13))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("otomo.skill.details")
        .accessibilityLabel(skill.map { "\($0.title)、\($0.description)" } ?? "固有スキルなし")
        .accessibilityHint("レベルと固有スキルの詳細を開きます")
    }
}

private struct QuestParityCompanionStatusDetailSheet: View {
    let name: String
    let growth: QuestParityOtomoProgress
    let skill: QuestParityOtomoSkill.Details?

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Image(questParityOtomo: name)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 160)
                        .frame(maxWidth: .infinity)
                        .accessibilityHidden(true)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Lv.\(growth.level)")
                            .font(.headline)
                        ProgressView(value: growth.fraction)
                            .tint(HomeH1Palette.experienceFill)
                            .accessibilityLabel("経験値")
                        Text(growth.remaining == 0
                             ? "レベルMAX"
                             : "\(growth.current) / \(growth.required) EXP・次のLvまで \(growth.remaining) EXP")
                            .font(.subheadline.monospacedDigit())
                    }

                    if let skill {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("固有スキル")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                            Label(skill.title, systemImage: "sparkles")
                                .font(.headline)
                            Text(skill.description)
                        }
                    } else {
                        Text("固有スキルなし")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(20)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
            }
            .navigationTitle(name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("閉じる") { dismiss() }
                }
            }
        }
    }
}

