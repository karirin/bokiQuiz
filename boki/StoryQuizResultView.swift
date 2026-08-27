//
//  StoryQuizResultView.swift
//  boki

import SwiftUI

struct StoryQuizResultView: View {
    @State private var showModal = false
    @State private var showLevelUpModal = false
    @State private var showTittleModal = false
    @State private var showMemoView = false
    @State private var currentMemo = ""
    @State private var selectedQuestion = ""
    @ObservedObject var authManager: AuthManager
    @ObservedObject var audioManager = AudioManager.shared
    let quizLevel: QuizLevel
    @State private var playerExperience: Int
    @State private var playerMoney: Int
    @State private var isContentView: Bool = false
    var elapsedTime: TimeInterval
    @State var results: [QuizResult]
    @State private var isShow: Bool = true
    @State private var flag: Bool = false
    @State private var showSubFlag: Bool = false
    @State private var level3flag: Bool = false
    @State private var level5flag: Bool = false
    @State private var level10flag: Bool = false
    @State private var answer30flag: Bool = false
    @State private var answer50flag: Bool = false
    @State private var answer100flag: Bool = false
    @State private var rankUpFlag: Bool = false
    @State private var rankDownFlag: Bool = false
    @ObservedObject var appState = AppState.shared
    @State private var preFlag: Bool = false
    @Binding var isPresenting: Bool
    @Binding var navigateToQuizResultView: Bool
    @State private var isHidden = false
    private let interstitial = InterstitialStory()
    @Environment(\.presentationMode) var presentationMode
    private let adViewControllerRepresentable = AdViewControllerRepresentableStory()
    @Binding var victoryFlag: Bool
    @Binding var isUserStoryFlag: Bool
    @ObservedObject var viewModel: PositionViewModel
    @State private var selectedTab = 0
    @State private var expandedResults: Set<String> = []

    init(results: [QuizResult], authManager: AuthManager, isPresenting: Binding<Bool>, navigateToQuizResultView: Binding<Bool>, playerExperience: Int, playerMoney: Int, elapsedTime: TimeInterval, quizLevel: QuizLevel, victoryFlag: Binding<Bool>, isUserStoryFlag: Binding<Bool>, viewModel: PositionViewModel) {
        _results = State(initialValue: results)
        self.authManager = authManager
        _isPresenting = isPresenting
        _navigateToQuizResultView = navigateToQuizResultView
        _playerExperience = State(initialValue: playerExperience)
        _playerMoney = State(initialValue: playerMoney)
        self.elapsedTime = elapsedTime
        self.quizLevel = quizLevel
        _victoryFlag = victoryFlag
        _isUserStoryFlag = isUserStoryFlag
        self.viewModel = viewModel
    }

    var correctAnswersCount: Int {
        results.filter { $0.isCorrect }.count
    }

    var accuracyPercentage: Double {
        guard !results.isEmpty else { return 0 }
        return Double(correctAnswersCount) / Double(results.count) * 100
    }

    private var shouldShowAds: Bool {
        appState.shouldShowAds
    }

    var body: some View {
        ZStack {
            // 背景
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(UIColor.systemBackground),
                    Color(UIColor.systemGray6)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // ヘッダー
                HStack {
                    Button(action: {
                        audioManager.playCancelSound()
                        isPresenting = false
                    }) {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                            Text("戻る")
                                .font(.system(size: 16, weight: .medium))
                        }
                        .foregroundColor(.accentColor)
                    }
                    Spacer()
                    Text("クイズ結果")
                        .font(.system(size: 17, weight: .semibold))
                    Spacer()
                    // バランス用
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text("戻る")
                    }
                    .opacity(0)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // サマリーカード
                        resultSummaryCard

                        // タブ切り替え
                        tabSelector

                        // コンテンツ
                        if selectedTab == 0 {
                            resultsContent
                        } else {
                            statisticsContent
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 32)
                }
            }

            // モーダルオーバーレイ
            modalOverlays
        }
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $preFlag) {
            PreView(audioManager: audioManager)
        }
        .fullScreenCover(isPresented: $showSubFlag) {
            SubscriptionView(audioManager: audioManager)
        }
        .background {
            if shouldShowAds {
                adViewControllerRepresentable
                    .frame(width: .zero, height: .zero)
            }
        }
        .onAppear {
            setupOnAppear()
        }
        .onDisappear {
            if victoryFlag {
                if isUserStoryFlag {
                    viewModel.incrementUserPosition()
                } else {
                    viewModel.incrementPosition()
                }
            } else {
                viewModel.decreaseStamina(by: 10)
            }
        }
        .onChange(of: authManager.didLevelUp) { newValue in
            if newValue {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    showLevelUpModal = true
                    audioManager.playLevelUpSound()
                }
            }
        }
        .onChange(of: authManager.rankUp) { newValue in
            if newValue {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    rankUpFlag = true
                    audioManager.playLevelUpSound()
                }
            }
        }
        .onChange(of: authManager.rankDown) { newValue in
            if newValue {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    rankDownFlag = true
                    audioManager.playLevelUpSound()
                }
            }
        }
    }

    // MARK: - Summary Card
    private var resultSummaryCard: some View {
        VStack(spacing: 16) {
            if elapsedTime != 0 {
                HStack(spacing: 8) {
                    Image(systemName: "stopwatch")
                        .font(.system(size: 16))
                        .foregroundColor(.red)
                    Text("タイムアタックの結果")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(UIColor.secondaryLabel))
                }
                Text(formatDuration(elapsedTime))
                    .font(.system(size: 56, weight: .bold, design: .rounded))
                    .foregroundColor(Color(UIColor.label))
            } else {
                ZStack {
                    Circle()
                        .stroke(Color(UIColor.systemGray5), lineWidth: 12)
                        .frame(width: 120, height: 120)
                    Circle()
                        .trim(from: 0, to: CGFloat(accuracyPercentage / 100))
                        .stroke(
                            accuracyPercentage >= 70 ? Color.green : accuracyPercentage >= 40 ? Color.orange : Color.red,
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .frame(width: 120, height: 120)
                        .rotationEffect(.degrees(-90))
                        .animation(.easeInOut(duration: 0.8), value: accuracyPercentage)
                    VStack(spacing: 2) {
                        Text(String(format: "%.0f%%", accuracyPercentage))
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(Color(UIColor.label))
                        Text("正答率")
                            .font(.system(size: 12))
                            .foregroundColor(Color(UIColor.secondaryLabel))
                    }
                }

                HStack(spacing: 32) {
                    VStack(spacing: 4) {
                        Text("\(correctAnswersCount)")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.green)
                        Text("正解")
                            .font(.system(size: 12))
                            .foregroundColor(Color(UIColor.secondaryLabel))
                    }
                    VStack(spacing: 4) {
                        Text("\(results.count - correctAnswersCount)")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.red)
                        Text("不正解")
                            .font(.system(size: 12))
                            .foregroundColor(Color(UIColor.secondaryLabel))
                    }
                    VStack(spacing: 4) {
                        Text("\(results.count)")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(Color(UIColor.label))
                        Text("合計")
                            .font(.system(size: 12))
                            .foregroundColor(Color(UIColor.secondaryLabel))
                    }
                }
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 4)
    }

    // MARK: - Tab Selector
    private var tabSelector: some View {
        HStack(spacing: 0) {
            ForEach(["結果詳細", "統計"], id: \.self) { tab in
                let idx = tab == "結果詳細" ? 0 : 1
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) { selectedTab = idx }
                }) {
                    Text(tab)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(selectedTab == idx ? .white : Color(UIColor.secondaryLabel))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            selectedTab == idx
                                ? Color.accentColor
                                : Color.clear
                        )
                        .cornerRadius(10)
                }
            }
        }
        .padding(4)
        .background(Color(UIColor.systemGray5))
        .cornerRadius(14)
    }

    // MARK: - Results Content
    private var resultsContent: some View {
        LazyVStack(spacing: 12) {
            ForEach(results, id: \.question) { result in
                resultCard(result: result)
            }
        }
    }

    private func resultCard(result: QuizResult) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(result.isCorrect ? Color.green.opacity(0.15) : Color.red.opacity(0.15))
                        .frame(width: 36, height: 36)
                    Image(systemName: result.isCorrect ? "checkmark" : "xmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(result.isCorrect ? .green : .red)
                }
                Text(result.question)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(UIColor.label))
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)

            Divider().padding(.horizontal, 16)

            VStack(alignment: .leading, spacing: 8) {
                answerRow(label: "あなたの回答", value: result.userAnswer, isCorrect: result.isCorrect)
                answerRow(label: "正解", value: result.correctAnswer, isCorrect: true)
                if !result.explanation.isEmpty {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("解説")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(Color(UIColor.secondaryLabel))
                        Text(result.explanation)
                            .font(.system(size: 13))
                            .foregroundColor(Color(UIColor.label))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(16)
        }
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }

    private func answerRow(label: String, value: String, isCorrect: Bool) -> some View {
        HStack(spacing: 8) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
                .frame(width: 80, alignment: .leading)
            Text(value)
                .font(.system(size: 13))
                .foregroundColor(isCorrect ? .green : .red)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Statistics Content
    private var statisticsContent: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                statCard(title: "正解数", value: "\(correctAnswersCount)", color: .green, icon: "checkmark.circle.fill")
                statCard(title: "不正解数", value: "\(results.count - correctAnswersCount)", color: .red, icon: "xmark.circle.fill")
            }
            HStack(spacing: 12) {
                statCard(title: "合計問題数", value: "\(results.count)", color: .blue, icon: "list.bullet.circle.fill")
                statCard(title: "正答率", value: String(format: "%.0f%%", accuracyPercentage), color: .orange, icon: "chart.pie.fill")
            }

            VStack(spacing: 0) {
                detailStatRow(label: "獲得経験値", value: "\(playerExperience) EXP", icon: "star.fill", color: .yellow)
                Divider().padding(.horizontal, 16)
                detailStatRow(label: "獲得コイン", value: "\(playerMoney) G", icon: "dollarsign.circle.fill", color: .orange)
            }
            .background(Color(UIColor.secondarySystemBackground))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
    }

    private func statCard(title: String, value: String, color: Color, icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(Color(UIColor.label))
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(Color(UIColor.secondaryLabel))
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }

    private func detailStatRow(label: String, value: String, icon: String, color: Color) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            Text(label)
                .font(.system(size: 15))
                .foregroundColor(Color(UIColor.label))
            Spacer()
            Text(value)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(Color(UIColor.label))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }

    // MARK: - Modal Overlays
    @ViewBuilder
    private var modalOverlays: some View {
        if showModal {
            ExperienceModalView(showModal: $showModal, addedExperience: playerExperience, addedMoney: playerMoney, authManager: authManager)
        }
        if showLevelUpModal {
            LevelUpModalView(showLevelUpModal: $showLevelUpModal, authManager: authManager)
        }
        if answer30flag {
            ModalTittleView(showLevelUpModal: $answer30flag, authManager: authManager, tittleNumber: .constant(30))
        }
        if answer50flag {
            ModalTittleView(showLevelUpModal: $answer50flag, authManager: authManager, tittleNumber: .constant(50))
        }
        if answer100flag {
            ModalTittleView(showLevelUpModal: $answer100flag, authManager: authManager, tittleNumber: .constant(100))
        }
        if level3flag {
            ModalTittleView(showLevelUpModal: $level3flag, authManager: authManager, tittleNumber: .constant(3))
        }
        if level5flag {
            ModalTittleView(showLevelUpModal: $level5flag, authManager: authManager, tittleNumber: .constant(5))
        }
        if level10flag {
            ModalTittleView(showLevelUpModal: $level10flag, authManager: authManager, tittleNumber: .constant(10))
        }
    }

    // MARK: - onAppear Logic
    private func setupOnAppear() {
        authManager.fetchUserStory()
        Task {
            await appState.refreshSubscriptionState()
            await MainActor.run {
                if shouldShowAds {
                    executeProcessEveryFortyTimes()
                    presentInterstitialIfNeeded()
                }
            }
        }
        authManager.fetchUserExperienceAndLevel()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            checkTitleAchievements()
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            showModal = true
        }
    }

    @MainActor
    private func presentInterstitialIfNeeded() {
        guard shouldShowAds else { return }

        if !interstitial.interstitialAdLoaded && interstitial.wasAdDismissed == false {
            interstitial.loadInterstitial(completion: { isLoaded in
                if isLoaded {
                    self.interstitial.presentInterstitial(from: adViewControllerRepresentable.viewController)
                }
            })
        } else if !interstitial.wasAdDismissed {
            interstitial.presentInterstitial(from: adViewControllerRepresentable.viewController)
        }
    }

    private func checkTitleAchievements() {
        if authManager.level > 2 {
            authManager.checkTitles(userId: authManager.currentUserId!, title: "レベル３") { exists in
                if !exists {
                    level3flag = true
                    authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "レベル３")
                }
            }
        }
        if authManager.level > 4 {
            authManager.checkTitles(userId: authManager.currentUserId!, title: "レベル５") { exists in
                if !exists {
                    level5flag = true
                    authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "レベル５")
                }
            }
        }
        if authManager.level > 9 {
            authManager.checkTitles(userId: authManager.currentUserId!, title: "レベル１０") { exists in
                if !exists {
                    level10flag = true
                    authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "レベル１０")
                }
            }
        }
        authManager.fetchTotalAnswersData(userId: authManager.currentUserId!) { (totalData, totalAnswers) in
            if totalAnswers > 30 {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "回答数３０") { exists in
                    if !exists {
                        answer30flag = true
                        authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "回答数３０")
                    }
                }
            }
            if totalAnswers > 50 {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "回答数５０") { exists in
                    if !exists {
                        answer50flag = true
                        authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "回答数５０")
                    }
                }
            }
            if totalAnswers > 100 {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "回答数１００") { exists in
                    if !exists {
                        answer100flag = true
                        authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "回答数１００")
                    }
                }
            }
        }
    }

    func executeProcessEveryFortyTimes() {
        let count = UserDefaults.standard.integer(forKey: "launchPreCount") + 1
        UserDefaults.standard.set(count, forKey: "launchPreCount")
        if count % 3 == 0 {
            preFlag = true
        }
    }

    func formatDuration(_ duration: TimeInterval) -> String {
        let formatter = DateComponentsFormatter()
        formatter.unitsStyle = .positional
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.zeroFormattingBehavior = .pad
        return formatter.string(from: duration) ?? ""
    }
}

struct StoyrQuizResultView_Previews: PreviewProvider {
    @State static var isPresenting = false
    @State static var navigateToQuizResultView = false

    static var previews: some View {
        let dummyResults = [QuizResult]()
        let authManager = AuthManager()
        StoryQuizResultView(results: dummyResults, authManager: authManager, isPresenting: $isPresenting, navigateToQuizResultView: $navigateToQuizResultView, playerExperience: 10, playerMoney: 10, elapsedTime: 0, quizLevel: .beginner, victoryFlag: .constant(true), isUserStoryFlag: .constant(false), viewModel: PositionViewModel.shared)
    }
}
