#if DEBUG
import SwiftUI
import UIKit

/// Deterministic, local-only screens for checking the shared UI without changing account data.
struct BokiParityPreview: View {
    @State private var showsMenu = UserDefaults.standard.bool(forKey: "HomeMenuPreview")
    @State private var showsLearningVideos = false
    @State private var fixturePresented = true
    @State private var coinError: String?
    @State private var retryCount = 0
    @State private var screen = UserDefaults.standard.string(forKey: "ParityScreen") ?? "home"

    var body: some View {
        NavigationStack {
            Group {
                switch screen {
                case "learning": ManagerListView(isPresenting: .constant(false), showsBackButton: false)
                case "story":
                    QuestParityStoryAdventureView(accountID: "quest-parity-ui", isPreview: true,
                        defaults: UserDefaults(suiteName: "questParity.ui-verification")!, mapStyle: .storybook)
                case "reward":
                    if fixturePresented {
                        QuestParityResultRewardCard(victory: true, playerGain: 20,
                            player: .player(level: 2, experience: 40), previousPlayer: .player(level: 2, experience: 20),
                            otomo: .init(name: "電太くん", gain: 15, progress: .otomo(experience: 105), previousProgress: .otomo(experience: 90)),
                            coins: 10, isPending: false) { fixturePresented = false }.padding(20)
                    } else { Text("報酬の表示を確認しました") }
                case "glossary": GlossaryHomeView()
                case "bookmarks": BookmarkedQuestionsView()
                case "analysis": LearningAnalysisPreview()
                case "lesson":
                    ScrollView {
                        BookkeepingAnimatedLessonView(topicID: UserDefaults.standard.string(forKey: "LessonTopic") ?? "allowance").padding(20)
                    }
                    .background(RecoveryStyle.background)
                case "dungeonMap": DungeonMapParityPreview()
                case "dungeonResult": DungeonResultParityPreview()
                case "dungeonLoading": DungeonLoadingParityPreview()
                case "dungeonQuestion": DungeonReadingParityPreview()
                case "dungeonGuide":
                    if fixturePresented { TutorialStoryModalView(isPresented: $fixturePresented, isTutorialStart: .constant(false)) }
                    else { Text("ガイドを閉じました") }
                case "backup": LocalCloudBackupView()
                case "effects": BokiBattleEffectsPreview()
                case "grounding": PracticeGroundingPreview()
                case "reading": PracticeReadingPreview()
                case "loginBonus":
                    LoginBonusModernView(isPresented: $fixturePresented, loginCount: 3,
                                         currentBonus: 500, authManager: AuthManager.shared)
                case "encounter":
                    if fixturePresented {
                        StoryMonsterModalView(monster: .constant(1), isPresented: $fixturePresented,
                            showQuizList: .constant(false), audioManager: AudioManager.shared,
                            viewModel: PositionViewModel.shared)
                    } else { Text("ダイアログを閉じました") }
                case "treasure":
                    if fixturePresented {
                        DungeonEncounterPanel(imageName: "コイン5", title: "宝箱を発見！", accent: .orange,
                            actionTitle: "ダンジョンに戻る", actionSymbol: "arrow.right",
                            onAction: { fixturePresented = false }, onClose: { fixturePresented = false }, celebratesReward: true) {
                            Text("500コインゲット！！").font(.title2.bold())
                            DungeonStatBadge(title: "獲得コイン", symbol: "circle.fill", value: 500, color: .orange)
                        }
                    } else { Text("ダイアログを閉じました") }
                case "coinError":
                    VStack(spacing: 20) {
                        Text("残高の再読み込み：\(retryCount)回")
                        Button("通信エラーを表示") {
                            coinError = "通信状態を確認して、再読み込みしてください。"
                        }.buttonStyle(.bordered)
                    }
                        .modifier(CoinBalanceStatusModifier(error: $coinError, reload: {
                            retryCount += 1; coinError = nil
                        }))
                        .onAppear { coinError = "通信状態を確認して、再読み込みしてください。" }
                case "question":
                    VStack(spacing: 24) {
                        Text("問題文の表示確認").font(.headline)
                        QuestionCardView(
                            question: "売掛金の期末残高は500,000円、貸倒引当金の決算整理前残高は3,000円である。商品売買は三分法で記帳し、消費税は考慮しない。\n差額補充法により売掛金の2％を貸倒引当金として設定するとき、適切な仕訳はどれか。\n（借）貸倒引当金繰入 ／（貸）貸倒引当金\n必要な見積額と、すでにある引当金の残高を区別して考える。",
                            selectedAnswerIndex: nil, correctAnswerIndex: 0, maximumHeight: 180)
                        Spacer()
                    }.padding(20)
                default:
                    home
                }
            }
        }
    }

    private var home: some View {
        VStack(spacing: 0) {
            HomeH1View(
                status: HomeH1Status(userName: "簿記の学習者", level: 12, experience: 64,
                    maxExperience: 100, coins: 300, otomoName: "電太くん", hp: 120, attack: 40),
                avatarName: "電太くん",
                suggestion: .learning(.quickQuiz(.notStarted)),
                canShowNextSuggestion: false,
                isSubscribed: false,
                otomoLineContext: HomeOtomoLineContext(date: Date(), otomoName: "電太くん", loginStreak: 5),
                menuState: HomeMenuState(missionClaimableCount: 2),
                isPresentingMenu: $showsMenu,
                registerName: {}, showUpdates: {}, startSuggestion: { screen = "question" },
                showNextSuggestion: {}, openDungeon: {}, openLearningMode: {},
                openMenuDestination: { destination in
                    if destination == .glossary { screen = "glossary" }
                    if destination == .bookmarks { screen = "bookmarks" }
                }, openLearningVideos: { showsLearningVideos = true })
            BokiMainTabBarPreview()
        }
        .fullScreenCover(isPresented: $showsLearningVideos) {
            LearningVideoLibraryView(accountID: "video-qa", entrySource: "qa")
        }
    }
}
private struct BokiBattleEffectsPreview: View {
    @State private var skillActivation: QuestParityOtomoSkillActivation?
    @State private var lungeID: UUID?
    @State private var impact: QuizAttackImpact?
    @State private var sequence = 0
    @State private var isEnabled = true

    var body: some View {
        VStack(spacing: 20) {
            Text("戦闘演出の確認").font(.headline)
            QuizMonsterImpactView(imageName: "itBasicMonster1", width: 180, impact: impact,
                                  skillHitID: (skillActivation?.followup ?? 0) > 0 ? skillActivation?.id : nil,
                                  skillHitDelay: QuestParityOtomoSkillPresentation.duration * 0.22,
                                  isIdleEnabled: isEnabled, motionStyle: .breathing,
                                  allowsHopping: true, lungeID: lungeID, isMotionEnabled: isEnabled, usesPoseArtwork: true)
                .overlay {
                    QuestParityOtomoSkillOverlay(activation: skillActivation, placement: .enemy, isEnabled: isEnabled)
                }
                .frame(height: 240)
            Text("HP 80 / 100")
                .font(.headline).padding(12).frame(maxWidth: 280)
                .background(.black.opacity(0.6), in: Capsule()).foregroundStyle(.white)
                .overlay {
                    QuestParityOtomoSkillOverlay(activation: skillActivation, placement: .player, isEnabled: isEnabled)
                }
            HStack {
                ForEach([1, 8, 12], id: \.self) { combo in
                    Button("コンボ\(combo)") {
                        skillActivation = nil
                        lungeID = nil
                        sequence += 1
                        impact = QuizAttackImpact(damage: 60, isBoosted: combo >= 8,
                                                  sequence: sequence, comboCount: combo)
                    }.buttonStyle(.borderedProminent)
                }
            }
            HStack {
                Button("雷") { showSkill(.raijin) }
                Button("炎") { showSkill(.redDragon) }
                Button("回復") { showSkill(.ussan) }
                Button("防御") { showSkill(.tama) }
            }.buttonStyle(.borderedProminent)
            Button("モンスターの攻撃") {
                skillActivation = nil
                impact = nil
                lungeID = UUID()
            }.buttonStyle(.bordered)
            Toggle("演出を有効にする", isOn: $isEnabled).padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { QuizBackgroundView(imageName: "itBasicBackground", isMotionEnabled: isEnabled) }
        .quizFinisherPresentation(impact: impact, isEnabled: isEnabled)
        .task {
            if ProcessInfo.processInfo.arguments.contains("-BattleEffectsCapture") {
                await captureBattleEffects()
            }
        }
    }

    /// Optional device verification uses the local fixture and never changes learning records.
    @MainActor
    private func captureBattleEffects() async {
        do {
            try await Task.sleep(nanoseconds: 800_000_000)
            try saveFrame("00-idle")
            for index in 1...6 {
                sequence = index
                impact = QuizAttackImpact(damage: 30, isBoosted: false, sequence: index)
                try await Task.sleep(nanoseconds: 160_000_000)
                try saveFrame("0\(index)-hit")
                try await Task.sleep(nanoseconds: 800_000_000)
            }
            impact = nil
            lungeID = UUID()
            try await Task.sleep(nanoseconds: 450_000_000)
            try saveFrame("07-monster-attack")
            try await Task.sleep(nanoseconds: 500_000_000)
            lungeID = nil
            impact = QuizAttackImpact(damage: 60, isBoosted: true, sequence: 8, comboCount: 12)
            try await Task.sleep(nanoseconds: 550_000_000)
            try saveFrame("08-combo")
            isEnabled = false
            try await Task.sleep(nanoseconds: 100_000_000)
            try saveFrame("09-paused")
            isEnabled = true
            for (name, skill) in [("10-skill-lightning", QuestParityOtomoSkill.raijin),
                                  ("11-skill-fire", .redDragon), ("12-skill-healing", .ussan),
                                  ("13-skill-shield", .tama)] {
                showSkill(skill)
                try await Task.sleep(nanoseconds: 300_000_000)
                try saveFrame(name)
                try await Task.sleep(nanoseconds: 700_000_000)
            }
            print("BOKI_BATTLE_EFFECTS_CAPTURE_COMPLETE")
        } catch {
            print("BOKI_BATTLE_EFFECTS_CAPTURE_FAILED: \(error)")
        }
    }

    private func showSkill(_ skill: QuestParityOtomoSkill) {
        impact = nil
        lungeID = nil
        let outcome: QuestParityOtomoBattleOutcome
        switch skill {
        case .ussan: outcome = .init(hp: 100, enemyHP: 100, recovered: 20)
        case .tama: outcome = .init(hp: 80, enemyHP: 100, shieldGained: 25)
        default: outcome = .init(hp: 80, enemyHP: 60, followup: 40, hitCount: 1)
        }
        skillActivation = outcome.activation(for: skill, step: 3)
    }

    @MainActor
    private func saveFrame(_ name: String) throws {
        guard let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene,
              let window = scene.windows.first(where: \.isKeyWindow) else {
            throw CocoaError(.fileWriteUnknown)
        }
        let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("BattleEffectsVerification", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let image = UIGraphicsImageRenderer(bounds: window.bounds).pngData { _ in
            window.drawHierarchy(in: window.bounds, afterScreenUpdates: true)
        }
        try image.write(to: directory.appendingPathComponent("\(name).png"))
    }
}
#endif
