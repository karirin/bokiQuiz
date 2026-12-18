import SwiftUI

/// Answer space depends on the viewport, never on the current question's length.
/// The answer area stays put while QuestParityQuizBattleReadingLayout shares the space above it.
struct QuestParityQuizBattleLayoutMetrics {
    static let groundedStageBottomInset: CGFloat = 14
    static let spriteBottomInset: CGFloat = 2

    let availableHeight: CGFloat
    let isPad: Bool
    var reservedFooterHeight: CGFloat = 0

    var answerHeight: CGFloat {
        let fourAnswerHeight: CGFloat = isPad ? 352 : 276
        return min(fourAnswerHeight, availableHeight * 0.46)
    }

    func passportStageHeight(topInset: CGFloat, bottomInset: CGFloat) -> CGFloat {
        // The background fills the full screen, while this stack starts below the top safe area.
        let fullHeight = availableHeight + topInset + bottomInset
        let stageTop = topInset + 46 + 8
        let ground = fullHeight * 0.44
        return max(44, min(ground - stageTop, availableHeight * 0.39))
    }

    func stageHeight(groundPosition: CGFloat, topInset: CGFloat, bottomInset: CGFloat) -> CGFloat {
        let fullHeight = availableHeight + topInset + bottomInset
        let stageTop = topInset + 46 + 8
        return max(44, fullHeight * groundPosition - stageTop
                   + Self.groundedStageBottomInset + Self.spriteBottomInset)
    }

    static func practiceMonsterSize(width: CGFloat, height: CGFloat, isPad: Bool) -> CGFloat {
        min(isPad ? 360 : 264, width * 0.62, height)
    }

    var monsterSize: CGFloat {
        let maximumSize: CGFloat = isPad ? 190 : 160
        let minimumSize: CGFloat = reservedFooterHeight > 0 ? 88 : 116
        let readingHeight = availableHeight - reservedFooterHeight
        return min(maximumSize, max(minimumSize, (readingHeight - 440) * 0.5))
    }

    var questionMaximumHeight: CGFloat {
        min(isPad ? 320 : 270, max(88, availableHeight * 0.36))
    }
}

/// The choices take their full height. The monster and question share what remains.
struct QuestParityPracticeBattleLayout: Layout {
    let metrics: QuestParityQuizBattleLayoutMetrics
    let stageHeights: ClosedRange<CGFloat>
    private let spacing: CGFloat = 8
    private let bottomInset: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        let allocation = allocate(width: width, subviews: subviews)
        return CGSize(width: width, height: max(metrics.availableHeight, totalHeight(allocation)))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let heights = allocate(width: bounds.width, subviews: subviews)
        // Once the original floor is reached, balance any remaining space around the card.
        let extraSpace = max(0, bounds.height - totalHeight(heights)) / 2
        var y = bounds.minY
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.midX, y: y), anchor: .top,
                          proposal: .init(width: bounds.width, height: heights[index]))
            y += heights[index] + spacing
            if index == 1 || index == 2 { y += extraSpace }
        }
    }

    private func totalHeight(_ heights: [CGFloat]) -> CGFloat {
        heights.reduce(0, +) + CGFloat(heights.count - 1) * spacing + bottomInset
    }

    private func allocate(width: CGFloat, subviews: Subviews) -> [CGFloat] {
        // Header, monster stage, question card, ally HP/progress, then choices.
        let natural = ProposedViewSize(width: width, height: nil)
        let header = subviews[0].sizeThatFits(natural).height
        let question = subviews[2].sizeThatFits(natural).height
        let status = subviews[3].sizeThatFits(natural).height
        let naturalAnswers = subviews[4].sizeThatFits(natural).height
        let freeHeight = metrics.availableHeight - totalHeight([header, stageHeights.lowerBound, 0, status, 0])
        let minimumReading = min(question, metrics.isPad ? 180 : 150)
        let answers = min(naturalAnswers, max(64, freeHeight - minimumReading))
        let readingHeight = metrics.availableHeight - totalHeight([header, 0, 0, status, answers])
        let allocation = QuestParityPracticeReadingAllocation(
            availableHeight: readingHeight, naturalQuestionHeight: question,
            preferredQuestionHeight: minimumReading, stageHeights: stageHeights
        )
        return [header, allocation.stageHeight, allocation.questionHeight, status, answers]
    }
}

struct QuestParityPracticeReadingAllocation {
    let stageHeight: CGFloat
    let questionHeight: CGFloat

    init(availableHeight: CGFloat, naturalQuestionHeight: CGFloat,
         preferredQuestionHeight: CGFloat, stageHeights: ClosedRange<CGFloat>) {
        // Grow only into space left after measuring the full card and all visible answers.
        let spare = availableHeight - naturalQuestionHeight
        stageHeight = min(stageHeights.upperBound, max(stageHeights.lowerBound, spare))
        questionHeight = min(naturalQuestionHeight, max(preferredQuestionHeight, availableHeight - stageHeight))
    }
}

enum QuestParityQuizReadingRole {
    case accessory, question, monster
}

struct QuestParityQuizReadingRoleKey: LayoutValueKey {
    static let defaultValue = QuestParityQuizReadingRole.accessory
}

/// Measure the actual rendered text before sharing space with the monster.
/// Keeping this in Layout avoids a measurement/state feedback loop between questions.
struct QuestParityQuizBattleReadingLayout: Layout {
    let metrics: QuestParityQuizBattleLayoutMetrics
    var scrollViewportHeight: CGFloat? = nil
    private let spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        let availableHeight = scrollViewportHeight ?? proposal.height.flatMap { $0.isFinite ? max(0, $0) : nil }
        let heights = heights(width: width, availableHeight: availableHeight, subviews: subviews)
        let contentHeight = totalHeight(heights)
        let height = scrollViewportHeight.map { max($0, contentHeight) } ?? (availableHeight ?? contentHeight)
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let heights = heights(width: bounds.width, availableHeight: bounds.height, subviews: subviews)
        let extraSpace = max(0, bounds.height - totalHeight(heights)) / 2
        var y = bounds.minY + extraSpace
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.midX, y: y), anchor: .top,
                          proposal: .init(width: bounds.width, height: heights[index]))
            y += heights[index] + spacing
            if subview[QuestParityQuizReadingRoleKey.self] == .question { y += extraSpace }
        }
    }

    private func totalHeight(_ heights: [CGFloat]) -> CGFloat {
        heights.reduce(0, +) + CGFloat(max(0, heights.count - 1)) * spacing
    }

    private func heights(width: CGFloat, availableHeight: CGFloat?, subviews: Subviews) -> [CGFloat] {
        var heights = subviews.map { $0.sizeThatFits(.init(width: width, height: nil)).height }
        guard let question = subviews.firstIndex(where: { $0[QuestParityQuizReadingRoleKey.self] == .question }),
              let monster = subviews.firstIndex(where: { $0[QuestParityQuizReadingRoleKey.self] == .monster }) else {
            return heights
        }
        let naturalHeight = heights[question]
        heights[monster] = metrics.monsterSize
        heights[question] = 0
        let fixedHeight = totalHeight(heights) - metrics.monsterSize
        let readingHeight = availableHeight ?? (fixedHeight + metrics.monsterSize + metrics.questionMaximumHeight)
        // The scroll container can make room for a readable card when the viewport is short.
        let minimumContentHeight = scrollViewportHeight == nil ? 0
            : metrics.monsterSize + min(naturalHeight, QuestParityQuizQuestionHeightLayout.minimumHeight)
        let allocation = QuestParityQuizReadingAllocation(
            naturalQuestionHeight: naturalHeight,
            questionMaximumHeight: metrics.questionMaximumHeight,
            monsterSize: metrics.monsterSize,
            availableHeight: max(minimumContentHeight, readingHeight - fixedHeight)
        )
        heights[question] = allocation.questionHeight
        heights[monster] = allocation.monsterSize
        return heights
    }
}

/// Only shrink when a small adjustment can reveal the entire question.
struct QuestParityQuizReadingAllocation {
    let questionHeight: CGFloat
    let monsterSize: CGFloat

    init(naturalQuestionHeight: CGFloat, questionMaximumHeight: CGFloat,
         monsterSize: CGFloat, availableHeight: CGFloat) {
        let baselineHeight = max(0, min(naturalQuestionHeight, questionMaximumHeight, availableHeight - monsterSize))
        // Keep readable text above the full-question button on compact screens.
        let readableMinimum = min(naturalQuestionHeight, 112)
        if baselineHeight < readableMinimum {
            self.questionHeight = min(readableMinimum, max(0, availableHeight))
            self.monsterSize = min(monsterSize, max(0, availableHeight - self.questionHeight))
            return
        }
        let overflow = max(0, naturalQuestionHeight - baselineHeight)
        let shrinkBudget = min(40, max(0, monsterSize - 80))
        if overflow > 0, overflow <= shrinkBudget {
            let reduction = max(0, naturalQuestionHeight + monsterSize - availableHeight)
            self.questionHeight = naturalQuestionHeight
            self.monsterSize = monsterSize - reduction
        } else {
            self.questionHeight = baselineHeight
            self.monsterSize = monsterSize
        }
    }
}

/// Let the image and its effects use the size chosen by the reading layout.
struct QuestParityQuizReadingMonsterView<Content: View>: View {
    let maximumSize: CGFloat
    @ViewBuilder var content: (CGFloat) -> Content

    var body: some View {
        GeometryReader { geometry in
            content(min(maximumSize, geometry.size.height))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .layoutValue(key: QuestParityQuizReadingRoleKey.self, value: .monster)
    }
}

/// Keeps short questions compact while allowing long questions to use the available space.
struct QuestParityQuizQuestionHeightLayout: Layout {
    static let minimumHeight: CGFloat = 88
    let maximumHeight: CGFloat
    var hasTimerRow = false

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        let naturalHeight = subviews.first?.sizeThatFits(.init(width: width, height: nil)).height ?? Self.minimumHeight
        let availableHeight = proposal.height ?? maximumHeight
        return CGSize(width: width, height: min(max(hasTimerRow ? 0 : Self.minimumHeight, naturalHeight), maximumHeight, availableHeight))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        subviews.last?.place(
            at: CGPoint(x: bounds.midX, y: bounds.midY),
            anchor: .center,
            proposal: .init(width: bounds.width, height: bounds.height)
        )
    }
}

/// Keep the answers in a separate viewport even when the question and battle status need to scroll.
struct QuestParityQuizBattleReadingScrollView<Content: View>: View {
    let metrics: QuestParityQuizBattleLayoutMetrics
    let questionIndex: Int
    @ViewBuilder var content: () -> Content

    var body: some View {
        GeometryReader { geometry in
            QuestParityQuizBattleScrollView(questionIndex: questionIndex) {
                QuestParityQuizBattleReadingLayout(metrics: metrics, scrollViewportHeight: geometry.size.height) {
                    content()
                }
            }
        }
    }
}

/// Reset only the scroll position between questions, preserving feedback state.
struct QuestParityQuizBattleScrollView<Content: View>: View {
    let questionIndex: Int
    var scrollTarget: AnyHashable? = nil
    @ViewBuilder var content: Content

    @Namespace private var topID

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 0) {
                    Color.clear.frame(height: 0).id(topID)
                    content
                }
            }
            .onChange(of: questionIndex) { _ in
                var transaction = Transaction()
                transaction.disablesAnimations = true
                withTransaction(transaction) {
                    proxy.scrollTo(topID, anchor: .top)
                }
            }
            .onAppear {
                if let scrollTarget { proxy.scrollTo(scrollTarget) }
            }
            .onChange(of: scrollTarget) { target in
                if let target {
                    proxy.scrollTo(target)
                } else {
                    proxy.scrollTo(topID, anchor: .top)
                }
            }
        }
    }
}

typealias QuestParityQuizAnswerScrollView<Content: View> = QuestParityQuizBattleScrollView<Content>

struct QuestParityPracticeBattleHeader<Status: View>: View {
    @Environment(\.practiceAreaTheme) private var theme
    var menuLabel = "メニュー"
    var isMenuDisabled = false
    let onMenu: () -> Void
    @ViewBuilder var status: () -> Status

    var body: some View {
        HStack(spacing: 8) {
            Button(action: onMenu) {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 46, height: 46)
                    .background(theme.menu.gradient, in: Circle())
                    .overlay { Circle().strokeBorder(PracticePalette.gold, lineWidth: 2) }
                    .shadow(color: PracticePalette.night.opacity(0.4), radius: 2, y: 2)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(menuLabel)
            .disabled(isMenuDisabled)

            status()
        }
        .padding(.horizontal, 12)
        .fixedSize(horizontal: false, vertical: true)
    }
}

struct QuestParityPracticeBattleStage<Artwork: View>: View {
    let isGrounded: Bool
    @ViewBuilder var artwork: (CGFloat) -> Artwork

    var body: some View {
        GeometryReader { slot in
            let bottomInset = isGrounded ? QuestParityQuizBattleLayoutMetrics.groundedStageBottomInset : 4
            let height = max(0, slot.size.height - bottomInset)
            let size = QuestParityQuizBattleLayoutMetrics.practiceMonsterSize(
                width: slot.size.width, height: height, isPad: isIPad())
            artwork(size)
                .frame(width: slot.size.width, height: height, alignment: .bottom)
        }
        .anchorPreference(key: PracticeStageBounds.self, value: .bounds) { $0 }
    }
}

struct QuestParityPracticeQuestionTimer: View {
    let remainingSeconds: Int
    let totalSeconds: Int

    var body: some View {
        let seconds = max(0, remainingSeconds)
        let fraction = min(1, CGFloat(seconds) / CGFloat(max(1, totalSeconds)))
        let urgent = seconds <= 5
        HStack(spacing: 8) {
            GeometryReader { bar in
                Capsule().fill(Color(hex: "18354E").opacity(0.11))
                    .overlay(alignment: .leading) {
                        Capsule().fill(Color(hex: urgent ? "AC2342" : "4F94D5"))
                            .frame(width: bar.size.width * fraction)
                    }
            }
            .frame(height: 5)
            HStack(spacing: 4) {
                Image(systemName: urgent ? "exclamationmark.circle.fill" : "timer")
                Text("\(seconds)秒").monospacedDigit()
            }
            .font(.system(size: 15, weight: .heavy, design: .rounded))
            .foregroundStyle(Color(hex: urgent ? "AC2342" : "2367AC"))
            .fixedSize()
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("残り時間")
        .accessibilityValue("残り\(seconds)秒")
    }
}

struct QuestParityPracticeEnemyHealthPanel: View {
    let hp: Int
    let maximum: Int
    var title = "モンスター"
    var level: Int? = nil

    var body: some View {
        let hpText = "\(max(0, hp)) / \(maximum)"
        let fraction = min(1, CGFloat(max(0, hp)) / CGFloat(max(1, maximum)))
        let shape = RoundedRectangle(cornerRadius: 16)
        VStack(spacing: 5) {
            HStack(spacing: 5) {
                if let level {
                    Text("Lv.\(level)")
                        .font(.system(size: 12, weight: .black, design: .rounded))
                        .padding(.horizontal, 5).padding(.vertical, 1)
                        .foregroundStyle(.black)
                        .background(.yellow, in: Capsule())
                }
                Text(title)
                Spacer(minLength: 0)
                Text(hpText).monospacedDigit()
            }
            .lineLimit(1)
            .minimumScaleFactor(0.7)
            .font(.system(size: 14, weight: .bold))
            .foregroundStyle(.white)
            GeometryReader { bar in
                ZStack(alignment: .leading) {
                    Capsule().fill(.white.opacity(0.19))
                    Capsule().fill(
                        LinearGradient(colors: [.orange, .red], startPoint: .leading, endPoint: .trailing)
                    )
                    .frame(width: bar.size.width * fraction)
                }
            }
            .frame(height: 7)
        }
        .padding(.horizontal, 12)
        .frame(height: 46)
        .background(.black.opacity(0.58), in: shape)
        .overlay { shape.strokeBorder(.white.opacity(0.2)) }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title)のHP")
        .accessibilityValue(level.map { "レベル\($0)、\(hpText)" } ?? hpText)
    }
}

struct QuestParityPracticeGroundedMonsterStage<Artwork: View>: View {
    let imageName: String
    let size: CGFloat
    let showsShadow: Bool
    var measuresFooting = false
    var isAirborne = false
    @ViewBuilder var artwork: () -> Artwork

    var body: some View {
        let footing = measuresFooting
            ? QuestParityPracticeMonsterFooting.measured(for: imageName)
                ?? QuestParityPracticeMonsterFooting.forArtwork(imageName)
            : QuestParityPracticeMonsterFooting.forArtwork(imageName)
        let baseline = size - QuestParityQuizBattleLayoutMetrics.spriteBottomInset
        let lift = isAirborne ? min(26, size * 0.1) : 0
        ZStack {
            if showsShadow, let footing, size > 2 {
                let width = size * footing.shadowWidth
                Circle()
                    .fill(
                        RadialGradient(colors: [.black.opacity(0.58), .black.opacity(0.29), .clear],
                                       center: .center, startRadius: 0, endRadius: width / 2)
                    )
                    .frame(width: width, height: width)
                    .scaleEffect(x: 1, y: 0.18)
                    .opacity(isAirborne ? 0.55 : 1)
                    .position(x: size * footing.center, y: baseline - 1)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }

            artwork()
                .offset(y: footing.map { baseline - size * $0.bottom - lift } ?? 0)
        }
        .frame(width: size, height: size)
    }
}

// The square sprites have different transparent margins around their feet.
private struct QuestParityPracticeMonsterFooting {
    let center: CGFloat
    let bottom: CGFloat
    let shadowWidth: CGFloat

    private final class Measurement {
        let footing: QuestParityPracticeMonsterFooting?
        init(_ footing: QuestParityPracticeMonsterFooting?) { self.footing = footing }
    }

    private static let measurements: NSCache<NSString, Measurement> = {
        let cache = NSCache<NSString, Measurement>()
        cache.countLimit = 64
        return cache
    }()

    static func measured(for name: String) -> Self? {
        let key = name as NSString
        if let cached = measurements.object(forKey: key) { return cached.footing }
        let footing = UIImage(named: name)?.cgImage.flatMap(measure)
        measurements.setObject(Measurement(footing), forKey: key)
        return footing
    }

    // Sample the same aspect-fit square as the sprite, ignoring nearly transparent pixels.
    private static func measure(_ image: CGImage) -> Self? {
        let side = 64
        let scale = CGFloat(side) / CGFloat(max(image.width, image.height))
        let width = CGFloat(image.width) * scale
        let height = CGFloat(image.height) * scale
        guard let bitmap = CGContext(data: nil, width: side, height: side, bitsPerComponent: 8,
                                     bytesPerRow: side * 4, space: CGColorSpaceCreateDeviceRGB(),
                                     bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue),
              let data = bitmap.data else { return nil }
        bitmap.draw(image, in: CGRect(x: (CGFloat(side) - width) / 2, y: (CGFloat(side) - height) / 2,
                                      width: width, height: height))
        let pixels = data.assumingMemoryBound(to: UInt8.self)
        var bottom: Int?
        var left = side
        var right = -1
        for row in (0..<side).reversed() {
            if let bottom, bottom - row > side / 5 { break }
            for column in 0..<side where pixels[(row * side + column) * 4 + 3] >= 96 {
                if bottom == nil { bottom = row }
                left = min(left, column)
                right = max(right, column)
            }
        }
        guard let bottom else { return nil }
        return .init(center: CGFloat(left + right + 1) / CGFloat(side * 2),
                     bottom: CGFloat(bottom + 1) / CGFloat(side),
                     shadowWidth: max(0.28, CGFloat(right - left + 1) / CGFloat(side)))
    }

    static func forArtwork(_ name: String) -> Self? {
        switch name {
        case "itBasicMonster1": return .init(center: 0.544, bottom: 0.888, shadowWidth: 0.74)
        case "itBasicMonster2": return .init(center: 0.508, bottom: 0.910, shadowWidth: 0.64)
        case "itStrategyMonster1": return .init(center: 0.502, bottom: 0.960, shadowWidth: 0.64)
        case "itStrategyMonster2": return .init(center: 0.510, bottom: 0.934, shadowWidth: 0.76)
        case "itTechnologyMonster1": return .init(center: 0.508, bottom: 0.986, shadowWidth: 0.88)
        case "itTechnologyMonster2": return .init(center: 0.558, bottom: 0.918, shadowWidth: 0.70)
        case "itManagementMonster1": return .init(center: 0.508, bottom: 0.991, shadowWidth: 0.84)
        case "itManagementMonster2": return .init(center: 0.502, bottom: 0.982, shadowWidth: 0.72)
        default: return nil
        }
    }
}

private enum PracticePalette {
    static let night = Color(hex: "231C49")
    static let gold = Color(hex: "FFDA72")
}

/// The same artwork always selects the same colors, including when a course overrides its background.
struct PracticeAreaTheme {
    let enemy: Color
    let player: Color
    let combo: Color
    let menu: Color

    private init(_ enemy: String, _ player: String, _ combo: String, _ menu: String) {
        self.enemy = Color(hex: enemy)
        self.player = Color(hex: player)
        self.combo = Color(hex: combo)
        self.menu = Color(hex: menu)
    }

    static let sky = Self("1969B3", "2076B9", "104C8D", "247AC1")
    static let forest = Self("10564D", "146659", "0B403C", "1C7769")
    static let amber = Self("97501E", "A55B1C", "683717", "B16321")
    static let violet = Self("454389", "514B92", "2D2A62", "5B53AB")
    static let cocoa = Self("844220", "985229", "602D18", "A65627")
    static let teal = Self("09596E", "0D697D", "073E55", "10768B")
    static let berry = Self("823552", "994161", "62233D", "9D4368")
    static let night = Self("282451", "383753", "231D49", "493681")

    static func resolve(_ background: String) -> Self {
        switch background {
        case "itBasicBackground", "grade1IndustrialBackground", "advancedBackground": return .cocoa
        case "itStrategyBackground", "infoZeimuBackground", "grade1AccountingBackground",
             "kaihatuBackground": return .forest
        case "infoBasicBackground", "grade1CommercialBackground", "kikakuBackground",
             "beginnerBackground", "timeBeginnerBackground": return .sky
        case "itTechnologyBackground", "infoTechnologyBackground", "grade1CostBackground",
             "intermediateBackground", "timeIntermediateBackground": return .violet
        case "itManagementBackground", "appliedBasicBackground", "appliedManagementBackground",
             "sekkeiBackground", "timeAdvancedBackground": return .amber
        case "infoManagementBackground", "appliedStrategyBackground", "unyouHoshuBackground": return .teal
        case "infoStrategyBackground", "appliedTechnologyBackground", "zeimuBackground",
             "itZeimuBackground", "appliedZeimuBackground": return .berry
        default: return .night
        }
    }
}

private enum PracticeAreaThemeKey: EnvironmentKey {
    static let defaultValue = PracticeAreaTheme.night
}

extension EnvironmentValues {
    var practiceAreaTheme: PracticeAreaTheme {
        get { self[PracticeAreaThemeKey.self] }
        set { self[PracticeAreaThemeKey.self] = newValue }
    }
}

struct PracticeEnemyHUD: View {
    @Environment(\.practiceAreaTheme) private var theme
    let name: String
    let level: Int?
    let hp: Int
    let maximum: Int
    var isMotionEnabled = true

    var body: some View {
        let hpText = "\(max(0, hp)) / \(maximum)"
        let shape = RoundedRectangle(cornerRadius: 17, style: .continuous)
        VStack(spacing: 4) {
            HStack(spacing: 6) {
                if let level {
                    Text("Lv.\(level)")
                        .font(.system(size: 12, weight: .black, design: .rounded))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 1)
                        .foregroundStyle(PracticePalette.night)
                        .background(PracticePalette.gold.gradient, in: Capsule())
                        .fixedSize()
                }
                Text(name).lineLimit(1).minimumScaleFactor(0.78)
                Spacer(minLength: 0)
                Text(hpText).monospacedDigit().lineLimit(1).minimumScaleFactor(0.68).layoutPriority(1)
            }
            .foregroundStyle(.white)
            .font(.system(size: 14, weight: .bold, design: .rounded))
            PracticeHealthBar(hp: hp, maximum: maximum, enemy: true, isMotionEnabled: isMotionEnabled)
        }
        .padding(.horizontal, 12)
        .frame(height: 46)
        .background(theme.enemy, in: shape)
        .overlay { shape.strokeBorder(.white.opacity(0.6), lineWidth: 1.5) }
        .shadow(color: PracticePalette.night.opacity(0.3), radius: 2, y: 2)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(name)のHP")
        .accessibilityValue(level.map { "レベル\($0)、\(hpText)" } ?? hpText)
    }
}

private struct PracticeHealthBar: View {
    let hp: Int
    let maximum: Int
    let enemy: Bool
    var isMotionEnabled = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let fraction = min(1, max(0, CGFloat(hp) / CGFloat(max(1, maximum))))
        let animate = isMotionEnabled && !reduceMotion
        let colors = enemy ? [Color(hex: "FF9970"), Color(hex: "FF4368")]
                           : [Color(hex: "60E4D1"), Color(hex: "95F58C")]
        GeometryReader { proxy in
            let width = proxy.size.width * fraction
            ZStack(alignment: .leading) {
                Color.white.opacity(0.18)
                PracticePalette.gold.frame(width: width)
                    .animation(animate ? .easeOut(duration: 0.35).delay(0.14) : nil, value: fraction)
                LinearGradient(colors: colors, startPoint: .leading, endPoint: .trailing)
                    .overlay(alignment: .top) { Color.white.opacity(0.35).frame(height: 2) }
                    .frame(width: width)
                    .animation(animate ? .easeOut(duration: 0.16) : nil, value: fraction)
                ForEach(1..<5) { tick in
                    PracticePalette.night.opacity(0.4).frame(width: 1)
                        .offset(x: proxy.size.width * CGFloat(tick) / 5)
                }
            }
            .clipShape(Capsule())
        }
        .frame(height: 9)
        .accessibilityHidden(true)
    }
}

struct QuestParityPracticeAllyHealthPanel<Portrait: View>: View {
    @Environment(\.practiceAreaTheme) private var theme
    let hp: Int
    let maximum: Int
    var shield = 0
    var combo = 0
    var isSkillReady = false
    var isPulsing = false
    var showsMultiplier = true
    var isMotionEnabled = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ViewBuilder let portrait: () -> Portrait

    var body: some View {
        let hpText = "\(max(0, hp))/\(maximum)"
        let celebrate = isPulsing && isMotionEnabled && !reduceMotion
        HStack(spacing: 10) {
            portrait()
                .frame(width: 44, height: 44)
                .background(Color(hex: "FAF0CE"), in: Circle())
                .background(Circle().fill(PracticePalette.gold).padding(-2))
                .rotationEffect(.degrees(celebrate ? -10 : 0))
                .offset(y: celebrate ? -6 : 0)
                .animation(isMotionEnabled && !reduceMotion ? .spring(response: 0.25, dampingFraction: 0.52) : nil,
                           value: celebrate)
            VStack(spacing: 4) {
                HStack(spacing: 5) {
                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 5) {
                            Image(systemName: "heart.fill").foregroundStyle(Color(hex: "FF809A"))
                            Text(hpText)
                        }
                        Text(hpText).font(.system(size: 13, weight: .heavy, design: .rounded))
                    }
                    .monospacedDigit()
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("あなたのHP")
                    .accessibilityValue(hpText)
                    Spacer(minLength: 0)
                    if shield > 0 { QuestParityOtomoSkillStatus(shield: shield).fixedSize() }
                }
                .font(.system(size: 15, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
                PracticeHealthBar(hp: hp, maximum: maximum, enemy: false, isMotionEnabled: isMotionEnabled)
            }
            PracticeComboMeter(count: combo, isPulsing: isPulsing, showsMultiplier: showsMultiplier, isMotionEnabled: isMotionEnabled)
        }
        .padding(.trailing, 4)
        .frame(height: 44)
        .background {
            if isSkillReady {
                Capsule()
                    .fill(LinearGradient(colors: [Color(hex: "BC431D"), theme.player, theme.combo],
                                         startPoint: .leading, endPoint: .trailing))
                    .overlay { Capsule().strokeBorder(PracticePalette.gold, lineWidth: 2) }
                    .shadow(color: Color.orange.opacity(0.8), radius: 6)
            } else {
                Capsule().fill(theme.player)
            }
        }
    }
}

struct PracticeComboMeter: View {
    @Environment(\.practiceAreaTheme) private var theme
    let count: Int
    var isPulsing = false
    var showsMultiplier = true
    var isMotionEnabled = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let multiplier = String(format: "%.1f", MonsterComboSystem.multiplier(for: count))
        let motion = isMotionEnabled && !reduceMotion
        HStack(spacing: 4) {
            Image(systemName: "flame.fill")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(count > 0 ? PracticePalette.gold : Color.white.opacity(0.55))
            Text("\(count)")
                .font(.system(size: count >= 100 ? 14 : count >= 10 ? 20 : 25,
                              weight: .black, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(PracticePalette.gold)
                .fixedSize()
            VStack(spacing: 1) {
                Text("COMBO").tracking(0.4)
                if showsMultiplier && count >= 2 {
                    Text("×\(multiplier)").foregroundStyle(PracticePalette.gold)
                } else {
                    HStack(spacing: 3) {
                        ForEach(MonsterComboSystem.tiers.reversed(), id: \.requiredStreak) { tier in
                            Image(systemName: "star.fill")
                                .font(.system(size: 9))
                                .foregroundStyle(count >= tier.requiredStreak ? PracticePalette.gold : .white.opacity(0.35))
                        }
                    }
                }
            }
            .font(.system(size: 10, weight: .black, design: .rounded))
            .foregroundStyle(.white)
            .fixedSize()
        }
        .lineLimit(1)
        .padding(.leading, 8)
        .padding(.trailing, 13)
        .frame(minWidth: 118, minHeight: 38)
        .fixedSize()
        .background(theme.combo, in: Capsule())
        .overlay { Capsule().strokeBorder(count >= 2 ? PracticePalette.gold : .white.opacity(0.24), lineWidth: 1.5) }
        .scaleEffect(motion && isPulsing ? 1.07 : 1, anchor: .trailing)
        .animation(motion ? .spring(response: 0.24, dampingFraction: 0.55) : nil, value: isPulsing)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(count)コンボ" + (showsMultiplier ? "、攻撃倍率\(multiplier)倍" : ""))
    }
}

/// The story screen still uses the open arc around the portrait.
enum QuestParityPracticeAllyHPTrack {
    static func portraitOutline(lineWidth: CGFloat) -> some View {
        Circle()
            .inset(by: lineWidth / 2)
            .trim(from: 0, to: 277.0 / 360)
            .stroke(style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
            .rotationEffect(.degrees(195))
    }
}
