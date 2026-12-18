//
//  GuildBossBattleView.swift
//  it
//
//  ギルド画面から直接挑戦する、ギルドボス専用のバトル画面です。
//  問題演習画面(QuizView)やゲリラボス画面(GuerrillaBattleView)と同じ
//  「モンスターHP + 問題カード + 選択肢」のデザイン言語をそのまま踏襲し、
//  正解のたびにGuildManager経由でギルド共有のボスHPへダメージを反映します。
//
//  ボスHP自体はギルドに所属した時点からGuildManagerが常時観測しているため、
//  この画面はGuildManager.shared.raidを読むだけで他メンバーの攻撃も
//  リアルタイムに反映されます。プレイヤー自身のHPやコンボはこの画面だけの
//  ローカル状態で、通常のクイズ画面と同様にFirebaseへは保存しません。
//

import SwiftUI

struct GuildBossBattleView: View {
    @ObservedObject private var guildManager = GuildManager.shared
    @ObservedObject private var authManager = AuthManager.shared
    @ObservedObject private var audioManager = AudioManager.shared
    @StateObject private var interstitial = Interstitial()
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var isPresenting: Bool

    private enum Phase: Equatable {
        case fighting
        case victory
        case defeat
        case alreadyResolved
    }

    @State private var phase: Phase = .fighting
    @State private var quizzes: [QuizQuestion] = []
    @State private var currentQuizIndex = 0
    @State private var selectedAnswerIndex: Int?
    @State private var hasAnswered = false
    @State private var quizResults: [QuizResult] = []
    @State private var navigateToQuizResultView = false

    // プレイヤーHP・攻撃力(ローカル管理。問題演習画面と同じ考え方)
    @State private var playerHP: Int = 100
    @State private var playerMaxHP: Int = 100
    @State private var userAttack: Int = 30
    @State private var bossAttackValue: Int = 20
    @State private var avatarLoaded = false
    @State private var avatarName: String?
    @State private var activeHelper: ActiveHelper?

    // コンボ
    @State private var comboCount = 0
    @State private var comboPulse = false

    // エフェクト
    @State private var showAttackImage = false
    @State private var attackImpact: NativeGuildAttackImpact?
    @State private var showMonsterDownImage = false
    @State private var showIncorrectBackground = false

    // このセッションでの成果(結果表示用。ギルドの合計はGuildManager側で管理)
    @State private var sessionDamage = 0
    @State private var sessionCorrectCount = 0

    @State private var showSettingsModal = false
    @State private var showExplanationModal = false
    @State private var isExplanationEnabled = true

    private var currentQuiz: QuizQuestion? {
        quizzes.indices.contains(currentQuizIndex) ? quizzes[currentQuizIndex] : nil
    }

    private var bossName: String { guildManager.raid?.bossName.isEmpty == false ? guildManager.raid!.bossName : "ギルドボス" }
    private var bossImageName: String { guildManager.raid?.bossImageName ?? "" }
    private var bossHP: Int { max(0, guildManager.raid?.bossHP ?? 0) }
    private var bossMaxHP: Int { max(1, guildManager.raid?.bossMaxHP ?? 1) }

    var body: some View {
        NavigationStack {
            ZStack {
                Image("ゲリラボス背景")
                    .resizable()
                    .edgesIgnoringSafeArea(.all)

                GeometryReader { geometry in
                    let layout = QuizBattleLayoutMetrics(
                        availableHeight: geometry.size.height,
                        isPad: isIPad()
                    )
                    VStack(spacing: 8) {
                        header
                            .fixedSize(horizontal: false, vertical: true)

                        if phase == .fighting, let quiz = currentQuiz {
                            ScrollView {
                                battleContent(quiz: quiz)
                                    .padding(.vertical, 8)
                            }
                            .id(currentQuizIndex)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)

                            QuizAnswerScrollView(questionIndex: currentQuizIndex) {
                                AnswerSelectionView(
                                    choices: quiz.choices,
                                    correctAnswerIndex: hasAnswered ? quiz.correctAnswerIndex : nil
                                ) { index in
                                    answerSelectionAction(index: index)
                                }
                                .frame(maxWidth: .infinity)
                                .shadow(radius: 1)
                            }
                            .frame(height: layout.answerHeight)
                        }
                    }
                    .padding(.bottom, 8)
                    .background(showIncorrectBackground ? Color.red.opacity(0.1) : Color.white.opacity(0))
                }

                if showSettingsModal {
                    GuildBossSettingsModalView(
                        isPresented: $showSettingsModal,
                        isExplanationEnabled: $isExplanationEnabled,
                        audioManager: audioManager,
                        onToggleExplanation: updateExplanationPreference
                    )
                }

                if showExplanationModal,
                   let quiz = currentQuiz,
                   let selectedIndex = selectedAnswerIndex,
                   quiz.choices.indices.contains(selectedIndex),
                   quiz.choices.indices.contains(quiz.correctAnswerIndex) {
                    GuildBossExplanationModalView(
                        isPresented: $showExplanationModal,
                        question: quiz.question,
                        userAnswer: quiz.choices[selectedIndex],
                        correctAnswer: quiz.choices[quiz.correctAnswerIndex],
                        explanation: quiz.explanation,
                        isCorrect: selectedIndex == quiz.correctAnswerIndex,
                        onContinue: moveToNextQuiz,
                        onDisableExplanation: disableExplanationAndContinue
                    )
                }

                // 開始前に他メンバーが討伐した場合だけ、専用の案内を表示する。
                // 実際に戦った後は通常の問題結果画面へ遷移する。
                if phase == .alreadyResolved {
                    resultOverlay
                }
            }
            .nativeGuildFinisherPresentation(impact: attackImpact, avatarName: avatarName ?? "defaultIcon",
                                      isEnabled: !showSettingsModal && !showExplanationModal && !navigateToQuizResultView)
            .navigationBarHidden(true)
            .navigationDestination(isPresented: $navigateToQuizResultView) {
                QuizResultView(
                    results: quizResults,
                    authManager: authManager,
                    isPresenting: $isPresenting,
                    navigateToQuizResultView: $navigateToQuizResultView,
                    playerExperience: 0,
                    playerMoney: 0,
                    elapsedTime: 0,
                    quizBossLevel: .none,
                    quizLevel: .daily,
                    interstitial: interstitial,
                    isCleared: phase == .victory
                )
                .navigationBarBackButtonHidden(true)
            }
            .onAppear(perform: setupBattle)
            .onChange(of: guildManager.raid?.bossHP) { newValue in
                guard phase == .fighting, let hp = newValue, hp <= 0 else { return }
                handleVictory()
            }
            .onChange(of: authManager.userFlag) { userFlag in
                isExplanationEnabled = userFlag == 0
            }
            .onChange(of: phase) { newPhase in
                guard newPhase == .victory || newPhase == .defeat else { return }
                navigateToQuizResultView = true
            }
        }
    }

    // MARK: - ヘッダー

    private var header: some View {
        HStack {
            Button {
                generateHapticFeedback()
                audioManager.playSound()
                showSettingsModal = true
            } label: {
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 52, height: 52)
                        .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 4)
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(Color("fontGray"))
                }
            }
            .padding(.leading)
            .accessibilityLabel("設定")
            .accessibilityHint("解説画面の表示設定を変更できます")

            Spacer()

            if phase == .fighting, !quizzes.isEmpty {
                Text("第\(currentQuizIndex + 1)問")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.black.opacity(0.4))
                    .clipShape(Capsule())
                    .padding(.trailing)
                    .accessibilityLabel("\(currentQuizIndex + 1)問目")
            }
        }
    }

    // MARK: - バトル本体(問題演習画面と同じ構成)

    private func battleContent(quiz: QuizQuestion) -> some View {
        VStack {
            QuestionCardView(
                question: quiz.question,
                selectedAnswerIndex: selectedAnswerIndex,
                correctAnswerIndex: quiz.correctAnswerIndex,
                maximumHeight: .infinity
            )
            // 問題文は自然な高さを保ち、外側のScrollViewで全文を読む。
            .fixedSize(horizontal: false, vertical: true)
            .scrollDisabled(true)
            .padding(.horizontal, 16)

            // ボス画像 + コンボバッジ
            ZStack {
                Group {
                    if !bossImageName.isEmpty, UIImage(named: bossImageName) != nil {
                        Image(bossImageName)
                            .resizable()
                            .scaledToFit()
                            .shadow(radius: 10)
                            .frame(width: isSmallDevice() ? 100 : 160)
                    } else {
                        Image(systemName: "flame.fill")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.red)
                            .frame(width: isSmallDevice() ? 70 : 110)
                    }
                }
                .nativeGuildMonsterDefeat(imageName: bossImageName, width: isSmallDevice() ? 100 : 160,
                               isDefeated: showMonsterDownImage, attackStyle: attackImpact?.style.rawValue ?? 0,
                               isEnabled: !showSettingsModal && !showExplanationModal)

                if let selected = selectedAnswerIndex, selected == quiz.correctAnswerIndex, showAttackImage {
                    if let attackImpact {
                        NativeGuildAnimatedBattleEffect(eventID: attackImpact.id.uuidString,
                                                 style: attackImpact.style.effectStyle,
                                                 strength: attackImpact.comboStrength,
                                                 width: isSmallDevice() ? 100 : 160,
                                                 startDelay: attackImpact.hitDelay,
                                                 isMotionEnabled: !showSettingsModal && !showExplanationModal)
                            .frame(width: 0, height: 0)
                    }
                }


                if comboCount >= 2 {
                    MonsterComboBadgeView(
                        comboCount: comboCount,
                        multiplier: MonsterComboSystem.multiplier(for: comboCount),
                        isPulsing: reduceMotion ? false : comboPulse
                    )
                    .offset(x: isSmallDevice() ? 65 : 90, y: 32)
                    .transition(reduceMotion ? .opacity : .scale.combined(with: .opacity))
                    .animation(reduceMotion ? nil : .spring(response: 0.3, dampingFraction: 0.6), value: comboCount)
                }
            }
            .frame(height: isSmallDevice() ? 100 : 160)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(bossName)。残りHP\(bossHP)、最大\(bossMaxHP)")

            // HPバー
            ZStack {
                VStack {
                    HStack {
                        ProgressBar3(value: Double(bossHP), maxValue: Double(bossMaxHP), color: Color("hpMonsterColor"))
                            .frame(height: 20)
                        Text("\(bossHP)/\(bossMaxHP)")
                            .padding(.horizontal, 10)
                            .padding(.vertical, 3)
                            .foregroundColor(.white)
                            .background(Color.black.opacity(0.5))
                            .cornerRadius(30)
                    }
                    .padding(.horizontal)
                    .accessibilityHidden(true)

                    HStack {
                        if !avatarLoaded {
                            ProgressView()
                                .frame(width: 30, height: 30)
                        } else if let avatarName {
                            Image(otomo: avatarName)
                                .resizable()
                                .frame(width: 30, height: 30)
                        } else {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 30, height: 30)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 14))
                                        .foregroundColor(.white.opacity(0.5))
                                )
                        }
                        ProgressBar3(value: Double(max(0, playerHP)), maxValue: Double(playerMaxHP), color: Color("hpUserColor"))
                            .frame(height: 20)
                        Text("\(max(0, playerHP))/\(playerMaxHP)")
                            .padding(.horizontal, 10)
                            .padding(.vertical, 3)
                            .foregroundColor(.white)
                            .background(Color.black.opacity(0.5))
                            .cornerRadius(30)
                    }
                    .padding(.horizontal)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("あなたの残りHP\(max(0, playerHP))、最大\(playerMaxHP)")

                    if let activeHelper {
                        HStack(spacing: 7) {
                            Image(otomo: activeHelper.avatarName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 26, height: 26)
                            Text("\(activeHelper.ownerName)の助っ人と共闘中（攻撃+\(activeHelper.attackBonus)）")
                                .font(.system(size: 11, weight: .semibold))
                                .lineLimit(1)
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(SocialTheme.friend.gradient)
                        .clipShape(Capsule())
                        .padding(.horizontal)
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel("\(activeHelper.ownerName)さんの助っ人と共闘中。攻撃力プラス\(activeHelper.attackBonus)")
                    }
                }

                if let selected = selectedAnswerIndex, selected != quiz.correctAnswerIndex, showAttackImage {
                    NativeGuildPlayerDamageEffectView(sequence: currentQuizIndex, damage: bossAttackValue,
                                               isMotionEnabled: !showSettingsModal && !showExplanationModal)
                        .offset(y: 15)
                        .accessibilityHidden(true)
                }
            }
        }
    }

    // MARK: - 初期設定

    private func setupBattle() {
        guard let raid = guildManager.raid, raid.status == "active", raid.bossHP > 0 else {
            phase = .alreadyResolved
            return
        }
        isExplanationEnabled = authManager.userFlag == 0
        authManager.fetchUserFlag()
        if let boss = guildRaidBosses.first(where: { $0.name == raid.bossName }) {
            bossAttackValue = boss.bossAttack
        }
        loadQuizBatch()
        let helper = FriendManager.shared.consumeActiveHelperIfNeeded()
        activeHelper = helper

        authManager.fetchUsedAvatars { usedAvatars in
            let avatarAttack = usedAvatars.first?.attack ?? 0
            let avatarHealth = usedAvatars.first?.health ?? 0
            avatarName = usedAvatars.first?.name
            avatarLoaded = true
            authManager.fetchUserInfo { (_, _, _, hp, attack, _) in
                let baseAttack = attack ?? 20
                let baseHp = hp ?? 100
                userAttack = baseAttack + avatarAttack + (helper?.attackBonus ?? 0)
                playerMaxHP = baseHp + avatarHealth
                playerHP = playerMaxHP
            }
        }
    }

    private func loadQuizBatch() {
        quizzes = Self.combinedQuizPool().shuffled()
        currentQuizIndex = 0
        selectedAnswerIndex = nil
        hasAnswered = false
    }

    private static func combinedQuizPool() -> [QuizQuestion] {
        let categories: [BattleCategory] = [.itPassport, .security, .fundamentalInfo, .appliedInfo]
        var seenQuestions = Set<String>()
        return categories
            .flatMap { $0.questionPool }
            .filter { seenQuestions.insert($0.question).inserted }
    }

    // MARK: - 撃破処理

    private func handleVictory() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15 + (attackImpact?.hitDelay ?? 0)) {
            guard phase == .fighting else { return }
            showMonsterDownImage = true
        }
        audioManager.playGameClearSound()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            phase = .victory
        }
    }

    // MARK: - 回答処理

    private func answerSelectionAction(index: Int) {
        guard phase == .fighting, let quiz = currentQuiz, !hasAnswered else { return }
        hasAnswered = true
        selectedAnswerIndex = index

        let isCorrect = index == quiz.correctAnswerIndex
        if quiz.choices.indices.contains(index), quiz.choices.indices.contains(quiz.correctAnswerIndex) {
            quizResults.append(
                QuizResult(
                    question: quiz.question,
                    userAnswer: quiz.choices[index],
                    correctAnswer: quiz.choices[quiz.correctAnswerIndex],
                    explanation: quiz.explanation,
                    isCorrect: isCorrect
                )
            )
        }
        OtomoWeekExperiment.shared.recordAnswer(userID: authManager.currentUserId ?? InitialLearningPlanStore.localGuestID,
                                                question: quiz, correct: isCorrect)
        authManager.recordAnswer(isCorrect: isCorrect)

        if isCorrect {
            audioManager.playCorrectSound()
            let damage = comboAdjustedDamage()
            comboCount += 1
            let feedbackDelay = NativeGuildFinisherChoreography.windUp(strength: NativeGuildComboPresentation.strength(for: comboCount))
            sessionDamage += damage
            sessionCorrectCount += 1

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                audioManager.playAttackSound()
                attackImpact = NativeGuildAttackImpact(damage: damage, isBoosted: damage > userAttack,
                                                sequence: currentQuizIndex + 1, comboCount: comboCount)
                attackImpact?.playHaptic()
                showAttackImage = true
                registerSuccessfulCombo()
                guildManager.attackRaidBossIfPossible(damage: damage)
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5 + feedbackDelay) {
                guard phase == .fighting, bossHP > 0 else { return }
                finishAnsweredQuestion()
            }
        } else {
            audioManager.playUnCorrectSound()
            comboCount = 0

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                audioManager.playMonsterAttackSound()
                playerHP -= bossAttackValue
                showAttackImage = true
                showIncorrectBackground = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                showIncorrectBackground = false
                guard phase == .fighting else { return }
                if playerHP <= 0 {
                    phase = .defeat
                    return
                }
                finishAnsweredQuestion()
            }
        }
    }

    private func finishAnsweredQuestion() {
        guard phase == .fighting else { return }
        if isExplanationEnabled {
            showExplanationModal = true
        } else {
            moveToNextQuiz()
        }
    }

    private func updateExplanationPreference() {
        isExplanationEnabled.toggle()
        let userFlag = isExplanationEnabled ? 0 : 1
        authManager.userFlag = userFlag
        if let userId = authManager.currentUserId {
            authManager.updateUserFlag(userId: userId, userFlag: userFlag)
        }
    }

    private func disableExplanationAndContinue() {
        guard phase == .fighting else { return }
        isExplanationEnabled = false
        authManager.userFlag = 1
        if let userId = authManager.currentUserId {
            authManager.updateUserFlag(userId: userId, userFlag: 1)
        }
        moveToNextQuiz()
    }

    private func moveToNextQuiz() {
        guard phase == .fighting else { return }

        if currentQuizIndex + 1 >= quizzes.count {
            let nextRound = Self.combinedQuizPool().shuffled()
            guard !nextRound.isEmpty else { return }
            quizzes.append(contentsOf: nextRound)
        }

        currentQuizIndex += 1
        selectedAnswerIndex = nil
        hasAnswered = false
        showAttackImage = false
        attackImpact = nil
        showIncorrectBackground = false
    }

    // MARK: - コンボ

    private func comboAdjustedDamage() -> Int {
        let multiplier = MonsterComboSystem.multiplier(for: comboCount + 1)
        return max(Int((Double(userAttack) * multiplier).rounded()), userAttack)
    }

    private func registerSuccessfulCombo() {
        comboPulse = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            comboPulse = false
        }
    }

    // MARK: - 結果オーバーレイ

    @ViewBuilder
    private var resultOverlay: some View {
        ZStack {
            Color.black.opacity(0.72).ignoresSafeArea()
            resultCard
                .padding(.horizontal, 28)
        }
        .transition(reduceMotion ? .opacity : .opacity.combined(with: .scale(scale: 0.96)))
        .animation(reduceMotion ? nil : .spring(response: 0.4, dampingFraction: 0.8), value: phase)
    }

    private var resultCard: some View {
        VStack(spacing: 16) {
            Image(systemName: resultIcon)
                .font(.system(size: 40, weight: .bold))
                .foregroundColor(resultTint)

            Text(resultTitle)
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .foregroundColor(.black)
                .multilineTextAlignment(.center)

            Text(resultMessage)
                .font(.system(size: 13))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            if phase != .alreadyResolved {
                HStack(spacing: 10) {
                    statPill(value: "\(sessionDamage)", label: "与えたダメージ")
                    statPill(value: "\(sessionCorrectCount)", label: "正解数")
                }
            }

            VStack(spacing: 10) {
                Button {
                    generateHapticFeedback()
                    dismiss()
                } label: {
                    Text("閉じる")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 48)
                        .background(SocialTheme.guild.gradient)
                        .cornerRadius(12)
                }
            }
        }
        .padding(24)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(radius: 12)
        .accessibilityElement(children: .contain)
    }

    private func statPill(value: String, label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.black)
            Text(label)
                .font(.system(size: 10))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color.black.opacity(0.05))
        .cornerRadius(10)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(label)\(value)")
    }

    private var resultIcon: String {
        switch phase {
        case .victory: return "crown.fill"
        case .defeat: return "flag.fill"
        case .alreadyResolved: return "checkmark.seal.fill"
        case .fighting: return "flame.fill"
        }
    }

    private var resultTint: Color {
        switch phase {
        case .victory: return Color(hex: "11998e")
        case .defeat: return Color(hex: "f5576c")
        case .alreadyResolved: return Color(hex: "38ef7d")
        case .fighting: return .orange
        }
    }

    private var resultTitle: String {
        switch phase {
        case .victory: return "ギルドボスを討伐した"
        case .defeat: return "力尽きた…"
        case .alreadyResolved: return "すでに決着しています"
        case .fighting: return ""
        }
    }

    private var resultMessage: String {
        switch phase {
        case .victory:
            return "ギルドの仲間と一緒に\(bossName)を倒しました。ギルドミッションの進捗にも反映されます。"
        case .defeat:
            return "HPが0になりました。ここまでに与えたダメージはギルドにそのまま反映されています。"
        case .alreadyResolved:
            return guildManager.raid?.status == "completed"
                ? "ギルドボスはすでに討伐されています。100問正解して次のボスを召喚しましょう。"
                : "ギルドボスの情報を確認できませんでした。時間をおいて開き直してください。"
        case .fighting:
            return ""
        }
    }
}

// MARK: - 設定モーダル(学習モードと同じデザイン)

private struct GuildBossSettingsModalView: View {
    @Binding var isPresented: Bool
    @Binding var isExplanationEnabled: Bool
    @ObservedObject var audioManager: AudioManager
    var onToggleExplanation: () -> Void

    @State private var showContent = false
    @State private var showMenuButton = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.5)
                .ignoresSafeArea()
                .onTapGesture(perform: dismissModal)

            VStack(spacing: 0) {
                ZStack {
                    LinearGradient(
                        colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )

                    VStack(spacing: 8) {
                        Image(systemName: "pause.circle.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.2), radius: 4, y: 2)

                        Text("一時停止")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    .padding(.vertical, 24)
                }
                .frame(height: 120)

                VStack(spacing: 12) {
                    MenuButton(
                        icon: isExplanationEnabled ? "eye.slash.fill" : "eye.fill",
                        title: isExplanationEnabled ? "解説画面を非表示" : "解説画面を表示",
                        iconColor: Color(hex: "4ECDC4"),
                        action: {
                            generateHapticFeedback()
                            onToggleExplanation()
                            audioManager.playSound()
                        }
                    )
                    .scaleEffect(showMenuButton ? 1 : 0.8)
                    .opacity(showMenuButton ? 1 : 0)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)

                Button(action: dismissModal) {
                    HStack(spacing: 8) {
                        Image(systemName: "play.fill")
                            .font(.system(size: 14, weight: .bold))
                        Text("クイズに戻る")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                    .shadow(color: Color(hex: "667eea").opacity(0.4), radius: 8, y: 4)
                }
                .buttonStyle(ScaleButtonStyle())
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .background(Color.white)
            .cornerRadius(24)
            .shadow(color: .black.opacity(0.25), radius: 20, y: 10)
            .padding(.horizontal, 32)
            .scaleEffect(showContent ? 1 : 0.9)
            .opacity(showContent ? 1 : 0)
        }
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                showContent = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    showMenuButton = true
                }
            }
        }
    }

    private func dismissModal() {
        generateHapticFeedback()
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            showContent = false
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            isPresented = false
            audioManager.playCancelSound()
        }
    }
}

// MARK: - 解説モーダル

private struct GuildBossExplanationModalView: View {
    @Binding var isPresented: Bool
    let question: String
    let userAnswer: String
    let correctAnswer: String
    let explanation: String
    let isCorrect: Bool
    let onContinue: () -> Void
    let onDisableExplanation: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.7).ignoresSafeArea()

            VStack(spacing: 16) {
                HStack(spacing: 10) {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(isCorrect ? Color.green : Color.red)
                    Text(isCorrect ? "正解" : "不正解")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(Color(hex: "2D3436"))
                    Spacer()

                    Button {
                        generateHapticFeedback()
                        isPresented = false
                        onDisableExplanation()
                    } label: {
                        Label("今後は非表示", systemImage: "eye.slash.fill")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(Color(hex: "636E72"))
                    }
                }

                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        explanationSection(title: "問題内容", text: question)
                        explanationSection(title: "あなたの回答", text: userAnswer)
                        explanationSection(title: "正解", text: correctAnswer)
                        explanationSection(title: "解説", text: explanation)
                    }
                }

                Button {
                    generateHapticFeedback()
                    isPresented = false
                    onContinue()
                } label: {
                    HStack(spacing: 8) {
                        Text("次の問題へ")
                        Image(systemName: "arrow.right")
                    }
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                }
                .buttonStyle(ScaleButtonStyle())
            }
            .padding(20)
            .frame(maxHeight: 620)
            .background(Color.white)
            .cornerRadius(24)
            .shadow(color: .black.opacity(0.25), radius: 20, y: 10)
            .padding(.horizontal, 20)
        }
    }

    private func explanationSection(title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundColor(Color(hex: "667eea"))
            Text(text)
                .font(.system(size: 15))
                .foregroundColor(Color(hex: "2D3436"))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color(hex: "F8F9FA"))
        .cornerRadius(12)
    }
}

// MARK: - プレビュー

#if DEBUG
struct GuildBossBattleView_Previews: PreviewProvider {
    static var previews: some View {
        GuildBossBattleView(isPresenting: .constant(true))
            .previewDisplayName("ギルドボス戦")
    }
}
#endif


// MARK: - Current Quest guild battle presentation (code/Canvas only)
import UIKit
enum NativeGuildAttackStyle: Int, CaseIterable {
    case slash
    case crossSlash
    case shockwave
    case lightning
    case flame
    case frost

    var effectStyle: NativeGuildBattleEffectStyle {
        NativeGuildBattleEffectStyle(rawValue: rawValue) ?? .slash
    }

    var finisherTitle: String {
        switch self {
        case .slash: return "閃光斬"
        case .crossSlash: return "双刃乱舞"
        case .shockwave: return "轟天波"
        case .lightning: return "雷鳴一閃"
        case .flame: return "紅蓮爆破"
        case .frost: return "氷華乱舞"
        }
    }
}
struct NativeGuildAttackImpact: Identifiable {
    static let delay: TimeInterval = 0.15

    let id = UUID()
    let damage: Int?
    let isBoosted: Bool
    let style: NativeGuildAttackStyle
    let comboStrength: Int
    let comboCount: Int

    var isFinisher: Bool { comboStrength >= 4 }
    var hitDelay: Double { NativeGuildFinisherChoreography.windUp(strength: comboStrength) }

    init(damage: Int?, isBoosted: Bool, sequence: Int, comboCount: Int = 0) {
        self.damage = damage
        self.isBoosted = isBoosted
        self.style = NativeGuildAttackStyle.allCases[(max(sequence, 1) - 1) % NativeGuildAttackStyle.allCases.count]
        self.comboStrength = NativeGuildComboPresentation.strength(for: comboCount)
        self.comboCount = max(0, comboCount)
    }

    func playHaptic() {
        UIImpactFeedbackGenerator(style: .rigid)
            .impactOccurred(intensity: min(1, 0.65 + Double(comboStrength) * 0.07 + (isBoosted ? 0.1 : 0)))
    }
}

/// Presentation tiers are independent of damage multipliers.
enum NativeGuildComboPresentation {
    static func strength(for comboCount: Int) -> Int {
        switch comboCount {
        case 12...: return 5
        case 8...: return 4
        case 5...: return 3
        case 2...: return 2
        default: return 1
        }
    }
}

struct NativeGuildEffectPlayback {
    private(set) var consumedEventID: String?

    mutating func begin(eventID: String, isEnabled: Bool) -> Bool {
        guard consumedEventID != eventID else { return false }
        consumedEventID = eventID
        return isEnabled
    }
}

enum NativeGuildBattleEffectStyle: Int, CaseIterable {
    case slash, crossSlash, shockwave, lightning, flame, frost
    case claw, darkPulse, rubble

    var color: Color {
        switch self {
        case .slash, .crossSlash, .shockwave: return .cyan
        case .lightning: return .yellow
        case .flame: return .orange
        case .frost: return Color(red: 0.4, green: 0.8, blue: 1)
        case .claw: return .red
        case .darkPulse: return .purple
        case .rubble: return Color(red: 0.9, green: 0.65, blue: 0.35)
        }
    }

    static func damageStyle(sequence: Int) -> Self {
        let styles: [Self] = [.claw, .darkPulse, .rubble, .lightning, .flame, .frost]
        return styles[max(0, sequence) % styles.count]
    }
}

/// Runs only for a hit's lifetime. Pausing/foregrounding never replays a consumed hit.
struct NativeGuildAnimatedBattleEffect: View {
    let eventID: String
    let style: NativeGuildBattleEffectStyle
    let strength: Int
    let width: CGFloat
    var startDelay: Double = 0
    var isMotionEnabled = true

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @State private var startedAt = Date()
    @State private var isRunning = false
    @State private var playback = NativeGuildEffectPlayback()

    private struct PlaybackKey: Equatable {
        let eventID: String
        let enabled: Bool
        let reduceMotion: Bool
    }

    private var playbackKey: PlaybackKey {
        .init(eventID: eventID, enabled: isMotionEnabled && scenePhase == .active,
              reduceMotion: reduceMotion)
    }

    private var duration: Double { 0.48 + Double(min(5, max(1, strength))) * 0.065 }

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: !isRunning || reduceMotion)) { timeline in
            Canvas { context, size in
                guard isRunning else { return }
                let progress = reduceMotion ? 0.28 : min(1, max(0, timeline.date.timeIntervalSince(startedAt) / duration))
                NativeGuildBattleEffectRenderer(style: style, strength: strength, reduceMotion: reduceMotion)
                    .draw(in: &context, size: size, progress: progress)
            }
        }
        .frame(width: width * 1.8, height: width * 1.5)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .task(id: playbackKey) {
            isRunning = false
            guard playback.begin(eventID: eventID, isEnabled: playbackKey.enabled) else { return }
            do {
                try await Task.sleep(nanoseconds: UInt64(max(0, startDelay) * 1_000_000_000))
                try Task.checkCancellation()
                startedAt = Date()
                isRunning = true
                try await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
                try Task.checkCancellation()
                isRunning = false
            } catch {
                // The replacement task owns state after cancellation.
            }
        }
    }
}

/// All geometry changes over time; no raster attack artwork is needed.
private struct NativeGuildBattleEffectRenderer {
    let style: NativeGuildBattleEffectStyle
    let strength: Int
    let reduceMotion: Bool

    func draw(in context: inout GraphicsContext, size: CGSize, progress: Double) {
        let center = CGPoint(x: size.width / 2, y: size.height / 2)
        let radius = min(size.width / 2, size.height / 2) * 0.83
        let level = min(5, max(1, strength))
        let color = level >= 4 ? Color.orange : style.color
        if reduceMotion {
            // One steady mark avoids flashes, travelling particles, and camera motion.
            let ring = Path(ellipseIn: CGRect(x: center.x - radius * 0.38, y: center.y - radius * 0.38,
                                             width: radius * 0.76, height: radius * 0.76))
            context.stroke(ring, with: .color(color.opacity(0.7)), lineWidth: 3)
            return
        }

        context.opacity = min(1, (1 - progress) * 4)
        context.blendMode = .plusLighter
        let pulses = level >= 5 ? 5 : (level >= 4 ? 4 : (level >= 3 ? 2 : 1))
        for pulse in 0..<pulses {
            let local = (progress - Double(pulse) * 0.12) / (1 - Double(pulse) * 0.12)
            guard local >= 0, local < 1 else { continue }
            var layer = context
            layer.opacity *= 1 - local
            drawStrike(in: &layer, center: center, radius: radius,
                       progress: local, pulse: pulse, color: color)
        }

        drawParticles(in: &context, center: center, radius: radius,
                      progress: progress, count: level >= 4 ? 64 : 8 + level * 7, color: color)
        if level >= 2 || style == .shockwave || style == .darkPulse {
            let rings = level >= 4 ? 3 : (level >= 3 ? 2 : 1)
            for ring in 0..<rings {
                let local = max(0, progress - Double(ring) * 0.1)
                guard local > 0 else { continue }
                let r = radius * CGFloat(0.15 + local * (0.65 + Double(level) * 0.05))
                var layer = context
                layer.opacity *= (1 - local) * 0.75
                layer.stroke(Path(ellipseIn: CGRect(x: center.x - r, y: center.y - r, width: r * 2, height: r * 2)),
                             with: .color(color), lineWidth: CGFloat(2 + level - ring))
            }
        }
        if level >= 4 {
            // An expanding energy core and broad beams amplify the finisher impact.
            let coreRadius = radius * CGFloat(0.12 + min(progress * 3, 1) * 0.36)
            let core = Path(ellipseIn: CGRect(x: center.x - coreRadius, y: center.y - coreRadius,
                                             width: coreRadius * 2, height: coreRadius * 2))
            var coreLayer = context
            coreLayer.opacity *= max(0, 1 - progress * 2.5)
            coreLayer.fill(core, with: .radialGradient(Gradient(colors: [.white, .yellow, .orange.opacity(0)]),
                                                      center: center, startRadius: 0, endRadius: coreRadius))
            for beam in 0..<(level == 5 ? 6 : 4) {
                let angle = Double(beam) * .pi / (level == 5 ? 3 : 2) + .pi / 4
                let spread = 0.035 + (1 - progress) * 0.07
                var path = Path()
                path.move(to: center)
                path.addLine(to: point(center, angle: angle - spread, radius: radius))
                path.addLine(to: point(center, angle: angle + spread, radius: radius))
                path.closeSubpath()
                context.fill(path, with: .color(.yellow.opacity((1 - progress) * 0.28)))
            }
            // Rotating arcs and radial speed lines form the combo finisher.
            for index in 0..<(level == 5 ? 12 : 8) {
                let angle = Double(index) * .pi / (level == 5 ? 6 : 4) + progress * 0.7
                let inner = radius * CGFloat(0.36 + progress * 0.25)
                let outer = radius * CGFloat(0.6 + progress * 0.34)
                var ray = Path()
                ray.move(to: point(center, angle: angle, radius: inner))
                ray.addLine(to: point(center, angle: angle, radius: outer))
                context.stroke(ray, with: .color(.yellow.opacity(1 - progress)), lineWidth: level == 5 ? 3 : 2)
            }
            for index in 0..<(level == 5 ? 3 : 2) {
                var arc = Path()
                let angle = progress * 160 + Double(index) * 120
                arc.addArc(center: center, radius: radius * CGFloat(0.6 + progress * 0.24),
                           startAngle: .degrees(angle), endAngle: .degrees(angle + 72), clockwise: false)
                context.stroke(arc, with: .color(.yellow.opacity(1 - progress)),
                               style: StrokeStyle(lineWidth: 4, lineCap: .round))
            }
        }
    }

    private func drawStrike(in context: inout GraphicsContext, center: CGPoint, radius: CGFloat,
                            progress: Double, pulse: Int, color: Color) {
        switch style {
        case .slash, .crossSlash, .claw:
            let count = style == .claw ? 3 : (style == .crossSlash ? 2 : 1)
            for index in 0..<count {
                var layer = context
                layer.translateBy(x: center.x, y: center.y)
                layer.rotate(by: .degrees((style == .crossSlash && index == 1 ? 55 : -35) + Double(pulse) * 18))
                let travel = CGFloat(progress) * radius * 0.5
                let offset = style == .claw ? CGFloat(index - 1) * radius * 0.22 : 0
                var slash = Path()
                slash.move(to: CGPoint(x: -radius * 0.75 + travel, y: radius * 0.1 + offset))
                slash.addQuadCurve(to: CGPoint(x: radius * 0.65 + travel, y: -radius * 0.16 + offset),
                                   control: CGPoint(x: 0, y: -radius * 0.45 + offset))
                stroke(slash, in: &layer, color: color, width: max(2, radius * 0.11 * CGFloat(1 - progress)))
            }
        case .lightning:
            for bolt in 0..<(strength >= 3 ? 3 : 2) {
                let x = center.x + CGFloat(bolt - 1) * radius * 0.42
                var path = Path()
                path.move(to: CGPoint(x: x - radius * 0.25, y: center.y - radius * 0.9))
                let reach = min(1, progress * 3)
                for step in 1...6 {
                    let jitter = sin(Double(step * 7 + bolt * 13)) * 0.21
                    path.addLine(to: CGPoint(x: x + radius * CGFloat(jitter),
                                            y: center.y - radius * 0.9 + radius * CGFloat(Double(step) / 6 * 1.5 * reach)))
                }
                stroke(path, in: &context, color: color, width: 5)
            }
        case .flame, .darkPulse:
            let count = style == .flame ? 7 : 5
            for index in 0..<count {
                let angle = Double(index) * .pi * 2 / Double(count) + progress * 1.8
                let distance = radius * CGFloat(0.1 + progress * 0.65)
                let location = point(center, angle: angle, radius: distance)
                let r = radius * CGFloat((style == .flame ? 0.24 : 0.3) * (1 - progress))
                let orb = Path(ellipseIn: CGRect(x: location.x - r, y: location.y - r, width: r * 2, height: r * 2))
                context.fill(orb, with: .radialGradient(Gradient(colors: [.white, color, color.opacity(0)]),
                                                       center: location, startRadius: 0, endRadius: r))
            }
        case .frost, .rubble:
            for index in 0..<8 {
                let angle = Double(index) * .pi / 4 + Double(pulse) * 0.25
                let location = point(center, angle: angle, radius: radius * CGFloat(0.1 + progress * 0.7))
                let r = radius * CGFloat(0.17 * (1 - progress))
                var shard = Path()
                shard.move(to: CGPoint(x: location.x, y: location.y - r * 1.7))
                shard.addLine(to: CGPoint(x: location.x + r * 0.55, y: location.y))
                shard.addLine(to: CGPoint(x: location.x, y: location.y + r))
                shard.addLine(to: CGPoint(x: location.x - r * 0.55, y: location.y))
                shard.closeSubpath()
                context.fill(shard, with: .linearGradient(Gradient(colors: [.white, color]),
                                                         startPoint: CGPoint(x: location.x, y: location.y - r),
                                                         endPoint: CGPoint(x: location.x, y: location.y + r)))
            }
        case .shockwave:
            let r = radius * CGFloat(0.15 + progress * 0.7)
            var burst = Path()
            for index in 0..<24 {
                let position = point(center, angle: Double(index) * .pi / 12,
                                     radius: r * (index.isMultiple(of: 2) ? 1 : 0.4))
                if index == 0 { burst.move(to: position) } else { burst.addLine(to: position) }
            }
            burst.closeSubpath()
            context.fill(burst, with: .radialGradient(Gradient(colors: [.white, color, color.opacity(0)]),
                                                     center: center, startRadius: 0, endRadius: r))
        }
    }

    private func drawParticles(in context: inout GraphicsContext, center: CGPoint, radius: CGFloat,
                               progress: Double, count: Int, color: Color) {
        for index in 0..<count {
            let angle = Double(index) * 2.39996 + Double(style.rawValue) * 0.4
            let speed = 0.5 + Double(index % 5) * 0.1
            let location = point(center, angle: angle, radius: radius * CGFloat(progress * speed))
            let length = radius * CGFloat(0.045 + Double(index % 3) * 0.02) * CGFloat(1 - progress)
            var spark = Path()
            spark.move(to: location)
            spark.addLine(to: point(location, angle: angle, radius: length))
            context.stroke(spark, with: .color(index.isMultiple(of: 3) ? .white : color),
                           style: StrokeStyle(lineWidth: index.isMultiple(of: 4) ? 3 : 2, lineCap: .round))
        }
    }

    private func stroke(_ path: Path, in context: inout GraphicsContext, color: Color, width: CGFloat) {
        context.stroke(path, with: .color(color.opacity(0.45)), style: StrokeStyle(lineWidth: width * 2.5, lineCap: .round))
        context.stroke(path, with: .color(color), style: StrokeStyle(lineWidth: width, lineCap: .round))
        context.stroke(path, with: .color(.white), style: StrokeStyle(lineWidth: max(1, width * 0.28), lineCap: .round))
    }

    private func point(_ center: CGPoint, angle: Double, radius: CGFloat) -> CGPoint {
        CGPoint(x: center.x + CGFloat(cos(angle)) * radius, y: center.y + CGFloat(sin(angle)) * radius)
    }
}

/// Appears at the player's HP bar and never participates in its layout.
struct NativeGuildPlayerDamageEffectView: View {
    let sequence: Int
    var damage: Int? = nil
    var isMotionEnabled = true

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @State private var showsDamage = false
    @State private var hasRisen = false
    @State private var consumedSequence: Int?

    private var canPresent: Bool { isMotionEnabled && scenePhase == .active }

    var body: some View {
        Color.clear
            .frame(width: 240, height: 90)
            .overlay {
                NativeGuildAnimatedBattleEffect(eventID: "damage.\(sequence)",
                                         style: .damageStyle(sequence: sequence), strength: 1, width: 110,
                                         isMotionEnabled: isMotionEnabled)
            }
            .overlay {
                if let damage, damage > 0 {
                    Text("−\(damage)")
                        .font(.system(size: 26, weight: .black, design: .rounded))
                        .foregroundColor(.red)
                        .shadow(color: .white, radius: 2)
                        .shadow(color: .black.opacity(0.5), radius: 3, y: 2)
                        .offset(y: reduceMotion ? -12 : (hasRisen ? -24 : 0))
                        .opacity(showsDamage && canPresent ? 1 : 0)
                }
            }
            // Keep the effect centered on the HP bars without enlarging their ZStack.
            .frame(width: 0, height: 0)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            .task(id: "\(sequence).\(canPresent).\(reduceMotion)") {
                showsDamage = false
                hasRisen = false
                guard consumedSequence != sequence else { return }
                consumedSequence = sequence
                guard canPresent else { return }
                showsDamage = true
                do {
                    try await Task.sleep(nanoseconds: 30_000_000)
                    withAnimation(reduceMotion ? nil : .easeOut(duration: 0.4)) { hasRisen = true }
                    try await Task.sleep(nanoseconds: 350_000_000)
                    withAnimation(.easeOut(duration: 0.12)) { showsDamage = false }
                } catch { }
            }
    }
}


enum NativeGuildMonsterDefeatStyle: Int, CaseIterable {
    case starlight, crystal, vortex, burst

    static func resolve(imageName: String, attackStyle: Int) -> Self {
        // Stable across renders; different artwork and finishing attacks vary the exit.
        let seed = imageName.utf8.reduce(0) { ($0 + Int($1)) % allCases.count }
        return allCases[(seed + max(0, attackStyle) % allCases.count) % allCases.count]
    }

    var color: Color {
        switch self {
        case .starlight: return Color(red: 1, green: 0.82, blue: 0.35)
        case .crystal: return Color(red: 0.4, green: 0.9, blue: 1)
        case .vortex: return Color(red: 0.78, green: 0.57, blue: 1)
        case .burst: return Color(red: 1, green: 0.57, blue: 0.3)
        }
    }
}

enum NativeGuildMonsterDefeatChoreography {
    // Fits the shortest existing interval: down at 0.65s, next question at 1.2s.
    static let duration = 0.48

    static func phase(_ progress: Double, from start: Double, to end: Double) -> Double {
        let p = min(1, max(0, (progress - start) / (end - start)))
        return p * p * (3 - 2 * p)
    }

    static func pose(style: NativeGuildMonsterDefeatStyle, progress: Double, reduceMotion: Bool)
        -> (scaleX: Double, scaleY: Double, rotation: Double, rise: Double, opacity: Double) {
        let p = min(1, max(0, progress))
        guard !reduceMotion else { return (1, 1, 0, 0, 1 - p) }
        let release = phase(p, from: 0.12, to: 0.88)
        let impact = sin(min(1, p / 0.3) * .pi)
        let fade = 1 - phase(p, from: 0.12, to: 0.75)
        switch style {
        case .starlight:
            return (1 - release * 0.24, 1 + release * 0.2, -impact * 2, -release * 0.22, fade)
        case .crystal:
            return (1 + impact * 0.06, 1 - impact * 0.06, -impact * 3, 0, fade)
        case .vortex:
            let scale = max(0.01, 1 - release)
            return (scale, scale, release * 210, -release * 0.08, 1 - release)
        case .burst:
            return (1 + impact * 0.14, 1 - impact * 0.14, impact * 4, 0, fade)
        }
    }

    static func fragment(index: Int, style: NativeGuildMonsterDefeatStyle, progress: Double)
        -> (x: Double, y: Double, rotation: Double, scale: Double, opacity: Double) {
        let p = phase(progress, from: 0.09, to: 0.94)
        let column = (index / 2) % 3
        let row = index / 6
        let direction = Double(column - 1) + (index.isMultiple(of: 2) ? -0.28 : 0.28)
        let power = style == .burst ? 1.3 : 0.85
        let x = direction * p * 0.46 * power
        let y = (Double(row) - 0.7) * p * 0.55 * power + p * p * 0.23
        let rotation = Double((index * 7) % 11 - 5) * p * 13
        return (x, y, rotation, 1 - p * 0.3, 1 - phase(progress, from: 0.32, to: 0.96))
    }
}

struct NativeGuildMonsterDefeatPlayback {
    private var imageName: String?
    private var consumed = false

    mutating func begin(imageName: String, isDefeated: Bool, isEnabled: Bool) -> Bool {
        if self.imageName != imageName || !isDefeated {
            self.imageName = imageName
            consumed = false
        }
        guard isDefeated, !consumed else { return false }
        consumed = true
        return isEnabled
    }
}

private struct NativeGuildMonsterDefeatModifier: ViewModifier {
    let imageName: String
    let width: CGFloat
    let isDefeated: Bool
    let attackStyle: Int
    let isEnabled: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @State private var playback = NativeGuildMonsterDefeatPlayback()
    @State private var startedAt = Date()
    @State private var isRunning = false
    @State private var hasFinished = false
    @State private var presentedStyle = NativeGuildMonsterDefeatStyle.starlight

    private struct PlaybackKey: Equatable {
        let imageName: String
        let defeated: Bool
        let enabled: Bool
        let reduceMotion: Bool
    }

    private var playbackKey: PlaybackKey {
        .init(imageName: imageName, defeated: isDefeated,
              enabled: isEnabled && scenePhase == .active, reduceMotion: reduceMotion)
    }

    func body(content: Content) -> some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: !isRunning)) { timeline in
            let progress = !isDefeated ? 0 : (isRunning
                ? min(1, max(0, timeline.date.timeIntervalSince(startedAt) / NativeGuildMonsterDefeatChoreography.duration))
                : (hasFinished ? 1.0 : 0))
            NativeGuildMonsterDefeatFrame(style: presentedStyle, width: width, progress: progress,
                                   showsEffect: isDefeated && playbackKey.enabled,
                                   isRunning: isRunning, reduceMotion: reduceMotion) {
                content
            }
        }
        .task(id: playbackKey) {
            isRunning = false
            hasFinished = isDefeated
            guard playback.begin(imageName: imageName, isDefeated: isDefeated,
                                 isEnabled: playbackKey.enabled) else { return }
            presentedStyle = .resolve(imageName: imageName, attackStyle: attackStyle)
            startedAt = Date()
            isRunning = true
            do {
                try await Task.sleep(nanoseconds: UInt64(NativeGuildMonsterDefeatChoreography.duration * 1_000_000_000))
                try Task.checkCancellation()
                isRunning = false
            } catch {
                // The successor task settles the defeated sprite; it never replays on resume.
            }
        }
    }
}

extension View {
    func nativeGuildMonsterDefeat(imageName: String, width: CGFloat, isDefeated: Bool,
                       attackStyle: Int = 0, isEnabled: Bool = true) -> some View {
        modifier(NativeGuildMonsterDefeatModifier(imageName: imageName, width: width, isDefeated: isDefeated,
                                          attackStyle: attackStyle, isEnabled: isEnabled))
    }
}

/// Shared by the battle and the rendered preview, including the actual sprite fragments.
struct NativeGuildMonsterDefeatFrame<Artwork: View>: View {
    let style: NativeGuildMonsterDefeatStyle
    let width: CGFloat
    let progress: Double
    let showsEffect: Bool
    let isRunning: Bool
    let reduceMotion: Bool
    @ViewBuilder var artwork: () -> Artwork

    private var fragmentsArtwork: Bool {
        showsEffect && !reduceMotion && (style == .crystal || style == .burst)
    }

    var body: some View {
        let pose = NativeGuildMonsterDefeatChoreography.pose(style: style, progress: progress,
                                                    reduceMotion: reduceMotion)
        artwork()
            .scaleEffect(x: pose.scaleX, y: pose.scaleY)
            .rotationEffect(.degrees(pose.rotation))
            .offset(y: width * pose.rise)
            .opacity(fragmentsArtwork ? 0 : pose.opacity)
            .background {
                if showsEffect, isRunning, !reduceMotion {
                    Canvas { context, size in
                        NativeGuildMonsterDefeatRenderer(style: style)
                            .drawBackdrop(in: &context, size: size, progress: progress)
                    }
                    .frame(width: width * 1.9, height: width * 1.7)
                }
            }
            .overlay {
                if fragmentsArtwork, isRunning {
                    Canvas { context, size in
                        if let sprite = context.resolveSymbol(id: 0) {
                            NativeGuildMonsterDefeatRenderer(style: style)
                                .drawFragments(sprite, in: &context, size: size, width: width, progress: progress)
                        }
                    } symbols: {
                        artwork().frame(width: width, height: width).tag(0)
                    }
                    .frame(width: width * 1.9, height: width * 1.7)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                }
            }
            .overlay {
                if showsEffect, isRunning, !reduceMotion {
                    Canvas { context, size in
                        NativeGuildMonsterDefeatRenderer(style: style)
                            .drawParticles(in: &context, size: size, progress: progress)
                    }
                    .frame(width: width * 1.9, height: width * 1.7)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                }
            }
    }
}

private struct NativeGuildMonsterDefeatRenderer {
    let style: NativeGuildMonsterDefeatStyle

    private func point(_ center: CGPoint, angle: Double, radius: Double) -> CGPoint {
        CGPoint(x: center.x + cos(angle) * radius, y: center.y + sin(angle) * radius)
    }

    private func glow(in context: inout GraphicsContext, center: CGPoint, radius: Double, opacity: Double) {
        guard radius > 0, opacity > 0 else { return }
        var layer = context
        layer.opacity *= opacity
        layer.fill(Path(ellipseIn: CGRect(x: center.x - radius, y: center.y - radius,
                                          width: radius * 2, height: radius * 2)),
                   with: .radialGradient(Gradient(colors: [style.color.opacity(0.8), style.color.opacity(0.2), .clear]),
                                         center: center, startRadius: 0, endRadius: radius))
    }

    func drawBackdrop(in context: inout GraphicsContext, size: CGSize, progress p: Double) {
        guard p > 0, p < 1 else { return }
        let center = CGPoint(x: size.width / 2, y: size.height / 2)
        let radius = min(size.width, size.height) * 0.44
        let release = NativeGuildMonsterDefeatChoreography.phase(p, from: 0.08, to: 0.92)
        let fade = 1 - NativeGuildMonsterDefeatChoreography.phase(p, from: 0.48, to: 1)
        context.opacity = fade
        glow(in: &context, center: center, radius: radius * (0.5 + release * 0.5),
             opacity: sin(p * .pi) * 0.75)

        switch style {
        case .starlight:
            // Long rising columns give this exit a vertical silhouette.
            for index in 0..<7 {
                let x = center.x + Double(index - 3) * radius * 0.16
                let height = radius * (0.55 + Double(index % 3) * 0.17) * sin(p * .pi)
                let rect = CGRect(x: x - radius * 0.025, y: center.y - height,
                                  width: radius * 0.05, height: height * 1.4)
                context.fill(Path(roundedRect: rect, cornerRadius: radius * 0.025),
                             with: .linearGradient(Gradient(colors: [.clear, style.color.opacity(0.65), .clear]),
                                                   startPoint: CGPoint(x: x, y: rect.minY),
                                                   endPoint: CGPoint(x: x, y: rect.maxY)))
            }
        case .crystal:
            // Three long cuts cross before the actual sprite separates into shards.
            for index in 0..<3 {
                let angle = Double(index) * .pi / 3 + 0.25
                var cut = Path()
                cut.move(to: point(center, angle: angle, radius: radius * (0.15 + release * 0.9)))
                cut.addLine(to: point(center, angle: angle + .pi, radius: radius * (0.15 + release * 0.9)))
                context.stroke(cut, with: .color(style.color.opacity((1 - release) * 0.8)), lineWidth: 2)
            }
        case .vortex:
            let core = radius * (0.45 - release * 0.3)
            context.fill(Path(ellipseIn: CGRect(x: center.x - core, y: center.y - core,
                                                width: core * 2, height: core * 2)),
                         with: .radialGradient(Gradient(colors: [Color(red: 0.08, green: 0.04, blue: 0.15),
                                                                 style.color.opacity(0.45), .clear]),
                                               center: center, startRadius: 0, endRadius: core))
            for index in 0..<4 {
                let r = radius * (0.91 - release * 0.73) * (1 - Double(index) * 0.13)
                let angle = Double(index) * 90 + release * 290
                var arc = Path()
                arc.addArc(center: center, radius: r, startAngle: .degrees(angle),
                           endAngle: .degrees(angle + 195), clockwise: false)
                context.stroke(arc, with: .color(index.isMultiple(of: 2) ? style.color : .white.opacity(0.8)),
                               style: StrokeStyle(lineWidth: index == 0 ? 3 : 1.5, lineCap: .round))
            }
        case .burst:
            let r = radius * (0.3 + release * 0.72)
            var burst = Path()
            for index in 0..<24 {
                let a = Double(index) * .pi / 12
                let reach = r * (index.isMultiple(of: 2) ? (index.isMultiple(of: 6) ? 1.18 : 0.92) : 0.5)
                let position = point(center, angle: a, radius: reach)
                if index == 0 { burst.move(to: position) } else { burst.addLine(to: position) }
            }
            burst.closeSubpath()
            context.fill(burst, with: .radialGradient(Gradient(colors: [.yellow.opacity(0.65), style.color.opacity(0.4), .clear]),
                                                     center: center, startRadius: 0, endRadius: r))
            context.stroke(burst, with: .color(style.color.opacity((1 - release) * 0.6)), lineWidth: 1.5)
        }
        if style != .vortex {
            let r = radius * (0.25 + release * 0.85)
            let squash = style == .starlight ? 0.32 : 0.72
            context.stroke(Path(ellipseIn: CGRect(x: center.x - r, y: center.y - r * squash,
                                                  width: r * 2, height: r * squash * 2)),
                           with: .color(style.color.opacity((1 - release) * 0.8)), lineWidth: 2)
        }
    }

    func drawFragments(_ sprite: GraphicsContext.ResolvedSymbol, in context: inout GraphicsContext,
                       size: CGSize, width: CGFloat, progress: Double) {
        guard progress < 1 else { return }
        for index in 0..<12 {
            let column = (index / 2) % 3
            let row = index / 6
            let x = Double(column) * width / 3 - width / 2
            let y = Double(row) * width / 2 - width / 2
            let w = width / 3
            let h = width / 2
            let points: [CGPoint] = index.isMultiple(of: 2)
                ? [.init(x: x, y: y), .init(x: x + w, y: y), .init(x: x, y: y + h)]
                : [.init(x: x + w, y: y), .init(x: x + w, y: y + h), .init(x: x, y: y + h)]
            let pivot = CGPoint(x: points.map(\.x).reduce(0, +) / 3,
                                y: points.map(\.y).reduce(0, +) / 3)
            let pose = NativeGuildMonsterDefeatChoreography.fragment(index: index, style: style, progress: progress)
            var piece = context
            piece.opacity *= pose.opacity
            piece.translateBy(x: size.width / 2 + pivot.x + width * pose.x,
                              y: size.height / 2 + pivot.y + width * pose.y)
            piece.rotate(by: .degrees(pose.rotation))
            piece.scaleBy(x: pose.scale, y: pose.scale)
            piece.translateBy(x: -pivot.x, y: -pivot.y)
            var clip = Path()
            clip.addLines(points)
            clip.closeSubpath()
            piece.clip(to: clip)
            piece.draw(sprite, at: .zero)
        }
    }

    func drawParticles(in context: inout GraphicsContext, size: CGSize, progress p: Double) {
        guard p > 0, p < 1 else { return }
        let center = CGPoint(x: size.width / 2, y: size.height / 2)
        let radius = min(size.width, size.height) * 0.44
        let release = NativeGuildMonsterDefeatChoreography.phase(p, from: 0.05, to: 0.98)
        context.opacity = 1 - NativeGuildMonsterDefeatChoreography.phase(p, from: 0.55, to: 1)
        context.blendMode = .plusLighter
        for index in 0..<32 {
            let angle = Double(index) * 2.39996
            let speed = 0.55 + Double(index % 5) * 0.1
            let position: CGPoint
            switch style {
            case .starlight:
                position = CGPoint(x: center.x + sin(angle) * radius * (0.15 + release * 0.5),
                                   y: center.y + cos(angle) * radius * 0.32 - release * radius * 0.9)
            case .crystal:
                position = CGPoint(x: center.x + cos(angle) * radius * release * speed,
                                   y: center.y + sin(angle) * radius * release * speed + release * release * radius * 0.35)
            case .vortex:
                position = point(center, angle: angle + release * 5.4,
                                 radius: radius * (1 - release) * speed)
            case .burst:
                position = point(center, angle: angle, radius: radius * (0.08 + release * speed))
                if index.isMultiple(of: 2) {
                    var ray = Path()
                    ray.move(to: position)
                    ray.addLine(to: point(center, angle: angle, radius: radius * max(0, release * speed - 0.15)))
                    context.stroke(ray, with: .color(style.color.opacity(0.7)),
                                   style: StrokeStyle(lineWidth: 2, lineCap: .round))
                }
            }
            let r = radius * (0.018 + Double(index % 3) * 0.012) * (1 - release * 0.65)
            var particle = Path()
            if style == .crystal {
                particle.move(to: CGPoint(x: position.x - r, y: position.y + r))
                particle.addLine(to: CGPoint(x: position.x + r * 0.4, y: position.y - r * 2.6))
                particle.addLine(to: CGPoint(x: position.x + r, y: position.y + r * 0.7))
            } else if style == .vortex {
                particle.addEllipse(in: CGRect(x: position.x - r, y: position.y - r, width: r * 2, height: r * 2))
            } else {
                for corner in 0..<8 {
                    let a = Double(corner) * .pi / 4 + release * 0.5
                    let reach = r * (corner.isMultiple(of: 2) ? 1.8 : 0.35)
                    let vertex = point(position, angle: a, radius: reach)
                    if corner == 0 { particle.move(to: vertex) } else { particle.addLine(to: vertex) }
                }
            }
            particle.closeSubpath()
            context.fill(particle, with: .color(index.isMultiple(of: 4) ? .white : style.color))
        }
    }
}



enum NativeGuildFinisherChoreography {
    static func windUp(strength: Int) -> Double {
        strength >= 5 ? 0.38 : (strength >= 4 ? 0.32 : 0)
    }

    static func shakeDuration(strength: Int) -> Double { strength >= 5 ? 0.46 : 0.34 }
    static func shakeAmplitude(strength: Int) -> Double { strength >= 5 ? 12 : (strength >= 4 ? 8 : 0) }

    static func envelope(progress: Double) -> Double {
        guard progress > 0, progress < 1 else { return 0 }
        return min(1, sin(.pi * progress) * (1 - progress) * 1.8)
    }

    static func cameraOffset(progress: Double, strength: Int) -> (x: Double, y: Double) {
        let amplitude = shakeAmplitude(strength: strength) * envelope(progress: progress)
        return (sin(progress * .pi * 14) * amplitude,
                sin(progress * .pi * 10) * amplitude * 0.55)
    }
}

private struct NativeGuildFinisherCameraEffect: GeometryEffect {
    var progress: Double
    let strength: Int

    var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }

    func effectValue(size: CGSize) -> ProjectionTransform {
        let offset = NativeGuildFinisherChoreography.cameraOffset(progress: progress, strength: strength)
        // A small zoom covers the viewport edges while the whole battle shakes.
        let zoom = 1 + CGFloat(NativeGuildFinisherChoreography.shakeAmplitude(strength: strength)
                              * NativeGuildFinisherChoreography.envelope(progress: progress) * 2) / max(1, size.width)
        return ProjectionTransform(CGAffineTransform(a: zoom, b: 0, c: 0, d: zoom,
                                                     tx: (1 - zoom) * size.width / 2 + CGFloat(offset.x),
                                                     ty: (1 - zoom) * size.height / 2 + CGFloat(offset.y)))
    }
}

private struct NativeGuildFinisherPresentationModifier: ViewModifier {
    let impact: NativeGuildAttackImpact?
    let avatarName: String
    let isEnabled: Bool
    let shakesBattleContent: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @State private var playback = NativeGuildEffectPlayback()
    @State private var presentedImpact: NativeGuildAttackImpact?
    @State private var showsCutIn = false
    @State private var cutInProgress: CGFloat = 0
    @State private var cameraProgress: Double = 1

    private struct PlaybackKey: Equatable {
        let id: UUID?
        let enabled: Bool
        let reduceMotion: Bool
    }

    private var playbackKey: PlaybackKey {
        .init(id: impact?.id, enabled: isEnabled && scenePhase == .active, reduceMotion: reduceMotion)
    }

    @ViewBuilder
    private func cameraContent(_ content: Content) -> some View {
        if shakesBattleContent {
            content
                .modifier(NativeGuildFinisherCameraEffect(progress: cameraProgress,
                                                  strength: reduceMotion ? 0 : (presentedImpact?.comboStrength ?? 0)))
        } else {
            content
        }
    }

    func body(content: Content) -> some View {
        cameraContent(content)
            .overlay {
                if let presentedImpact {
                    NativeGuildFinisherCutInView(impact: presentedImpact, avatarName: avatarName,
                                         progress: cutInProgress, reduceMotion: reduceMotion)
                        .opacity(showsCutIn ? 1 : 0)
                        .animation(.easeOut(duration: 0.12), value: showsCutIn)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
            .task(id: playbackKey) {
                resetPresentation()
                guard let impact, impact.isFinisher,
                      playback.begin(eventID: impact.id.uuidString, isEnabled: playbackKey.enabled) else { return }
                presentedImpact = impact
                showsCutIn = true
                do {
                    await Task.yield()
                    try Task.checkCancellation()
                    withAnimation(reduceMotion ? nil : .easeOut(duration: 0.16)) { cutInProgress = 1 }
                    try await Task.sleep(nanoseconds: UInt64(impact.hitDelay * 1_000_000_000))
                    try Task.checkCancellation()
                    if !reduceMotion {
                        UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 1)
                        if shakesBattleContent {
                            cameraProgress = 0
                            withAnimation(.linear(duration: NativeGuildFinisherChoreography.shakeDuration(strength: impact.comboStrength))) {
                                cameraProgress = 1
                            }
                        }
                    }
                    try await Task.sleep(nanoseconds: 160_000_000)
                    showsCutIn = false
                } catch {
                    // A new hit, pause, or disappearance cancels the entire choreography.
                }
            }
    }

    private func resetPresentation() {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            presentedImpact = nil
            showsCutIn = false
            cutInProgress = 0
            cameraProgress = 1
        }
    }
}

extension View {
    func nativeGuildFinisherPresentation(impact: NativeGuildAttackImpact?, avatarName: String, isEnabled: Bool = true,
                                 shakesBattleContent: Bool = true) -> some View {
        modifier(NativeGuildFinisherPresentationModifier(impact: impact, avatarName: avatarName,
                                                  isEnabled: isEnabled, shakesBattleContent: shakesBattleContent))
    }
}

private struct NativeGuildFinisherCutInView: View {
    let impact: NativeGuildAttackImpact
    let avatarName: String
    let progress: CGFloat
    let reduceMotion: Bool

    private var isUltimate: Bool { impact.comboStrength >= 5 }
    private var accent: Color { isUltimate ? .purple : .orange }

    var body: some View {
        if reduceMotion {
            HStack(spacing: 10) {
                Image(systemName: "bolt.fill").foregroundColor(.yellow)
                Text("\(isUltimate ? "極限奥義" : "必殺技") · \(impact.style.finisherTitle)")
                    .font(.headline)
                Text("\(impact.comboCount) COMBO").font(.caption.bold())
            }
            .foregroundColor(.white)
            .padding(14)
            .background(.black.opacity(0.85), in: RoundedRectangle(cornerRadius: 14))
            .padding(.horizontal, 16)
            .padding(.top, 72)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        } else {
            GeometryReader { geometry in
                let bannerWidth = min(geometry.size.width + 48, 720)
                let compact = geometry.size.width < 390
                ZStack {
                    Color.black.opacity(0.3).ignoresSafeArea()
                    ZStack {
                        NativeGuildFinisherBandShape()
                            .fill(LinearGradient(colors: [.black, accent.opacity(0.95), .black],
                                                 startPoint: .leading, endPoint: .trailing))
                        NativeGuildFinisherSpeedLines()
                            .stroke(.yellow.opacity(0.4), lineWidth: 1.5)
                            .offset(x: (progress - 0.5) * 80)
                        NativeGuildFinisherBandShape()
                            .stroke(.yellow.opacity(0.9), lineWidth: isUltimate ? 4 : 2)
                        HStack(spacing: compact ? 4 : 14) {
                            Image(otomo: avatarName.isEmpty ? "defaultIcon" : avatarName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: compact ? 105 : 135, height: 175)
                                .scaleEffect(isUltimate ? 1.18 : 1.08)
                                .shadow(color: .yellow.opacity(0.8), radius: 12)
                                .offset(x: (1 - progress) * -70)
                            VStack(alignment: .leading, spacing: 6) {
                                Text(isUltimate ? "ULTIMATE ARTS" : "SPECIAL ATTACK")
                                    .font(.system(size: 10, weight: .black, design: .rounded))
                                    .tracking(3)
                                    .foregroundColor(.yellow)
                                Text(isUltimate ? "極限奥義" : "必殺技")
                                    .font(.system(size: 16, weight: .black))
                                Text(impact.style.finisherTitle)
                                    .font(.system(size: compact ? 31 : 38, weight: .black, design: .rounded))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.7)
                                Text("\(impact.comboCount) COMBO")
                                    .font(.system(size: 23, weight: .black, design: .rounded))
                                    .monospacedDigit()
                                    .foregroundColor(.yellow)
                            }
                            .foregroundColor(.white)
                            .shadow(color: .black, radius: 3, y: 2)
                            .offset(x: (1 - progress) * 50)
                        }
                        .frame(maxWidth: 590)
                        .padding(.horizontal, 26)
                    }
                    .frame(width: bannerWidth, height: isUltimate ? 235 : 210)
                    .rotationEffect(.degrees(-6))
                    .offset(x: (1 - progress) * -geometry.size.width)
                }
                .frame(width: geometry.size.width, height: geometry.size.height)
                .clipped()
            }
            .ignoresSafeArea()
        }
    }
}

private struct NativeGuildFinisherBandShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY + 20))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - 20))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

private struct NativeGuildFinisherSpeedLines: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        for index in 0..<18 {
            let y = rect.height * CGFloat(index) / 18
            let start = CGFloat(index % 4) * rect.width * 0.05 - rect.width * 0.1
            path.move(to: CGPoint(x: start, y: y))
            path.addLine(to: CGPoint(x: start + rect.width * (index.isMultiple(of: 3) ? 0.9 : 0.36), y: y - 8))
        }
        return path
    }
}

