//
//  StoryQuizResultView.swift
//  it
//
//  Created by Apple on 2024/11/17.
//

import SwiftUI

//struct QuizResult {
//    var question: String
//    var userAnswer: String
//    var correctAnswer: String
//    var explanation: String
//    var isCorrect: Bool  // 正解か不正解かを示すプロパティ
//    var showExplanation: Bool = false
//}
//
//struct QuizTotal {
//    var totalAnswers: Int
//}

struct StoryQuizResultView: View {
//    var results: [QuizResult]
    @State private var showModal = false
    @State private var showLevelUpModal = false
    @State private var showTittleModal = false
    @State private var showMemoView = false
    @State private var currentMemo = ""
    @State private var selectedQuestion = ""
    @ObservedObject var authManager: AuthManager
    @ObservedObject var audioManager = AudioManager.shared
    // QuizResultView.swift
    let quizLevel: QuizLevel
    @State private var playerExperience: Int
    @State private var playerMoney: Int
//    @State private var rankMatchPoint: Int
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
    @State private var preFlag: Bool = false
    @Binding var isPresenting: Bool

    @Binding var navigateToQuizResultView: Bool
//    @Environment(\.rootPresentationMode) private var rootPresentationMode: Binding<RootPresentationMode>
    @State private var isHidden = false
    @State private var selectedTab = 0
    @EnvironmentObject private var appState: AppState
    @StateObject private var interstitial = InterstitialStory()
    @State private var hasRequestedInterstitial = false
    @State private var hasAppliedStoryOutcome = false
    @Environment(\.presentationMode) var presentationMode
    private let adViewControllerRepresentable = AdViewControllerRepresentableStory()
    @Binding var victoryFlag : Bool
    @Binding var isUserStoryFlag : Bool
//    @Binding private var victoryFlag: Bool
    // QuizResultView.swift
    @ObservedObject var viewModel: PositionViewModel
    init(results: [QuizResult], authManager: AuthManager, isPresenting: Binding<Bool>, navigateToQuizResultView: Binding<Bool>, playerExperience: Int, playerMoney: Int, elapsedTime: TimeInterval, quizLevel: QuizLevel, victoryFlag: Binding<Bool>, isUserStoryFlag: Binding<Bool>, viewModel: PositionViewModel) {
        _results = State(initialValue: results)
        self.authManager = authManager
        _isPresenting = isPresenting
        _navigateToQuizResultView = navigateToQuizResultView
        _playerExperience = State(initialValue: playerExperience)
        _playerMoney = State(initialValue: playerMoney)
//        _rankMatchPoint = State(initialValue: rankMatchPoint)
        self.elapsedTime = elapsedTime
        self.quizLevel = quizLevel
        _victoryFlag = victoryFlag
        _isUserStoryFlag = isUserStoryFlag
        self.viewModel = viewModel
//        print("self.elapsedTime init:\(self.elapsedTime)")
    }
    
    private var correctAnswersCount: Int {
        results.filter { $0.isCorrect }.count
    }

    private var accuracyPercentage: Double {
        guard !results.isEmpty else { return 0 }
        return Double(correctAnswersCount) / Double(results.count) * 100
    }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(.systemBackground),
                    Color(.systemGray6)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            NavigationView {
                VStack(spacing: 0) {
                    if appState.shouldShowAds {
                        headerView
                    }

                    ScrollView {
                        resultSummaryCard
                            .padding(.horizontal)
                            .padding(.top, 5)

                        tabSelector

                        if selectedTab == 0 {
                            resultsContent
                        } else {
                            statisticsContent
                        }
                    }
                }
                .navigationBarBackButtonHidden(true)
                .navigationBarItems(leading: backButton)
                .navigationTitle("結果")
                .navigationBarTitleDisplayMode(.inline)
            }
            .gesture(
                DragGesture()
                    .onEnded { value in
                        if value.translation.width > 80 {
                            completeStoryAndDismiss()
                        }
                    }
            )
            .background {
                if appState.shouldShowAds {
                    adViewControllerRepresentable
                        .frame(width: .zero, height: .zero)
                }
            }

            modalOverlays
        }
        .fullScreenCover(isPresented: $showSubFlag) {
            PreView(audioManager: audioManager, source: .result)
        }
        .sheet(isPresented: $preFlag) {
            PreView(audioManager: audioManager, source: .result)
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
                rankUpFlag = true
                audioManager.playLevelUpSound()
            }
        }
        .onChange(of: authManager.rankDown) { newValue in
            if newValue {
                rankDownFlag = true
                audioManager.playLevelUpSound()
            }
        }
        .onAppear {
            setupStoryResult()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                showModal = true
            }
        }
    }

    private var headerView: some View {
        HStack {
            Spacer()

            Button {
                generateHapticFeedback()
                showSubFlag = true
                audioManager.playSound()
            } label: {
                Image("プレミアムプランボタン")
                    .resizable()
                    .frame(width: 240, height: 70)
            }
            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)

            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 10)
    }

    private var resultSummaryCard: some View {
        Group {
            if elapsedTime != 0 {
                timeAttackSummary
            } else {
                regularSummary
            }
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
    }

    private var timeAttackSummary: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "stopwatch.fill")
                    .font(.title2)
                    .foregroundColor(.orange)
                Text("タイムアタック結果")
                    .font(.title2)
                    .fontWeight(.semibold)
            }

            Text(formatDuration(elapsedTime))
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundColor(.primary)

            HStack(spacing: 20) {
                resultActionButton(title: "解説を見る", systemImage: "book.fill") {
                    generateHapticFeedback()
                    withAnimation(.spring()) {
                        isHidden.toggle()
                    }
                }

                resultActionButton(title: "ランキング", systemImage: "chart.bar.fill") {
                    generateHapticFeedback()
                }
            }
        }
    }

    private var regularSummary: some View {
        HStack(spacing: 30) {
            ZStack {
                Circle()
                    .stroke(Color(.systemGray5), lineWidth: 8)
                    .frame(width: 50, height: 50)

                Circle()
                    .trim(from: 0, to: accuracyPercentage / 100)
                    .stroke(
                        accuracyPercentage >= 80 ? Color.green :
                            accuracyPercentage >= 60 ? Color.orange : Color.red,
                        style: StrokeStyle(lineWidth: 8, lineCap: .round)
                    )
                    .frame(width: 50, height: 50)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 1.0), value: accuracyPercentage)

                Text("\(correctAnswersCount)/\(results.count)")
                    .font(.caption)
                    .fontWeight(.semibold)
            }
            .padding(.top, 8)

            VStack(alignment: .leading, spacing: 4) {
                Text("正解率")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("\(String(format: "%.1f", accuracyPercentage))%")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
            }
        }
    }

    private var tabSelector: some View {
        HStack(spacing: 0) {
            tabButton(title: "結果詳細", index: 0, systemImage: "list.bullet")
            tabButton(title: "統計", index: 1, systemImage: "chart.pie")
        }
        .padding(.horizontal)
        .padding(.top, 16)
    }

    private func tabButton(title: String, index: Int, systemImage: String) -> some View {
        Button {
            generateHapticFeedback()
            withAnimation(.spring()) {
                selectedTab = index
            }
        } label: {
            HStack {
                Image(systemName: systemImage)
                    .font(.system(size: 16, weight: .medium))
                Text(title)
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(selectedTab == index ? .white : .primary)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(selectedTab == index ? Color.accentColor : Color.clear)
            )
        }
    }

    private var resultsContent: some View {
        LazyVStack(spacing: 12) {
            ForEach(results.indices, id: \.self) { index in
                resultCard(for: results[index], index: index)
            }
        }
        .padding(.horizontal)
        .padding(.top, 16)
        .opacity(elapsedTime != 0 ? (isHidden ? 1 : 0) : 1)
    }

    private func resultCard(for result: QuizResult, index: Int) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: result.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.title2)
                    .foregroundColor(result.isCorrect ? .green : .red)

                Text("問題 \(index + 1)")
                    .font(.headline)
                    .foregroundColor(.primary)

                Spacer()

                Text(result.isCorrect ? "正解" : "不正解")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(result.isCorrect ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
                    )
                    .foregroundColor(result.isCorrect ? .green : .red)
            }

            Text(result.question)
                .font(.body)
                .foregroundColor(.primary)

            VStack(alignment: .leading, spacing: 8) {
                answerRow(
                    title: "あなたの回答",
                    answer: result.userAnswer,
                    isCorrect: result.isCorrect,
                    isUserAnswer: true
                )
                answerRow(
                    title: "正解",
                    answer: result.correctAnswer,
                    isCorrect: true,
                    isUserAnswer: false
                )
            }

            if !result.explanation.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "lightbulb.fill")
                            .font(.caption)
                            .foregroundColor(.orange)
                        Text("解説")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                        Spacer()
                    }

                    Text(result.explanation)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 4)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        )
    }

    private func answerRow(
        title: String,
        answer: String,
        isCorrect: Bool,
        isUserAnswer: Bool
    ) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 80, alignment: .leading)

            Text(answer)
                .font(.body)
                .foregroundColor(isUserAnswer ? (isCorrect ? .green : .red) : .primary)
                .fontWeight(isUserAnswer ? .medium : .regular)

            Spacer()
        }
    }

    private var statisticsContent: some View {
        VStack(spacing: 20) {
            statisticsCards
            detailedStatistics
        }
        .padding(.horizontal)
        .padding(.top, 16)
    }

    private var statisticsCards: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                statisticCard(
                    title: "正解数",
                    value: "\(correctAnswersCount)",
                    icon: "checkmark.circle.fill",
                    color: .green
                )
                statisticCard(
                    title: "不正解数",
                    value: "\(results.count - correctAnswersCount)",
                    icon: "xmark.circle.fill",
                    color: .red
                )
            }

            HStack(spacing: 12) {
                statisticCard(
                    title: "正解率",
                    value: "\(String(format: "%.1f", accuracyPercentage))%",
                    icon: "percent",
                    color: .blue
                )
                statisticCard(
                    title: "総問題数",
                    value: "\(results.count)",
                    icon: "questionmark.circle.fill",
                    color: .orange
                )
            }
        }
    }

    private func statisticCard(
        title: String,
        value: String,
        icon: String,
        color: Color
    ) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            Text(value)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.primary)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        )
    }

    private var detailedStatistics: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("詳細統計")
                .font(.headline)
                .foregroundColor(.primary)

            VStack(spacing: 12) {
                statisticRow(title: "平均回答時間", value: averageAnswerTime)
                statisticRow(title: "最高連続正解", value: "\(maxConsecutiveCorrect())問")
                statisticRow(title: "レベル", value: "Level \(authManager.level)")
                statisticRow(title: "経験値", value: "\(authManager.experience) XP")
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        )
    }

    private var averageAnswerTime: String {
        guard elapsedTime > 0, !results.isEmpty else { return "未計測" }
        return "\(String(format: "%.1f", elapsedTime / Double(results.count)))秒"
    }

    private func statisticRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(.body)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.primary)
        }
    }

    private func resultActionButton(
        title: String,
        systemImage: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                    .font(.system(size: 14, weight: .medium))
                Text(title)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(.white)
            .padding(.vertical, 10)
            .padding(.horizontal, 16)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.accentColor)
            )
        }
    }

    private var backButton: some View {
        Button {
            generateHapticFeedback()
            completeStoryAndDismiss()
            audioManager.playCancelSound()
        } label: {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .medium))
                Text("戻る")
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(.accentColor)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var modalOverlays: some View {
        if showModal {
            ExperienceModalView(
                showModal: $showModal,
                addedExperience: playerExperience,
                addedMoney: playerMoney,
                authManager: authManager
            )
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
        if showMemoView {
            MemoView(memo: $currentMemo, question: selectedQuestion)
        }
    }

    private func maxConsecutiveCorrect() -> Int {
        var maxStreak = 0
        var currentStreak = 0

        for result in results {
            if result.isCorrect {
                currentStreak += 1
                maxStreak = max(maxStreak, currentStreak)
            } else {
                currentStreak = 0
            }
        }

        return maxStreak
    }

    private func setupStoryResult() {
        authManager.fetchUserStory()
        prepareAdvertisingIfNeeded()
        authManager.fetchUserExperienceAndLevel()
        checkAchievementTitles()
    }

    private func checkAchievementTitles() {
        guard let userId = authManager.currentUserId else { return }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let levelTitles = [
                (threshold: 3, title: "レベル３", flag: $level3flag),
                (threshold: 5, title: "レベル５", flag: $level5flag),
                (threshold: 10, title: "レベル１０", flag: $level10flag)
            ]

            for item in levelTitles where authManager.level >= item.threshold {
                authManager.checkTitles(userId: userId, title: item.title) { exists in
                    guard !exists else { return }
                    item.flag.wrappedValue = true
                    authManager.saveTitleForUser(userId: userId, title: item.title)
                }
            }

            authManager.fetchTotalAnswersData(userId: userId) { _, totalAnswers in
                let answerTitles = [
                    (threshold: 30, title: "回答数３０", flag: $answer30flag),
                    (threshold: 50, title: "回答数５０", flag: $answer50flag),
                    (threshold: 100, title: "回答数１００", flag: $answer100flag)
                ]

                for item in answerTitles where totalAnswers >= item.threshold {
                    authManager.checkTitles(userId: userId, title: item.title) { exists in
                        guard !exists else { return }
                        item.flag.wrappedValue = true
                        authManager.saveTitleForUser(userId: userId, title: item.title)
                    }
                }
            }
        }
    }

    private func prepareAdvertisingIfNeeded() {
        guard !hasRequestedInterstitial else { return }
        hasRequestedInterstitial = true

        Task { @MainActor in
            if !appState.hasResolvedSubscriptionState {
                await appState.refreshSubscriptionState()
            }

            guard appState.shouldShowAds else { return }
            guard !showPremiumUpsellIfNeeded() else { return }

            interstitial.loadInterstitial { isLoaded in
                DispatchQueue.main.async {
                    guard isLoaded, !self.interstitial.wasAdDismissed else { return }
                    self.interstitial.presentInterstitial(from: adViewControllerRepresentable.viewController)
                }
            }
        }
    }

    private func completeStoryAndDismiss() {
        guard !hasAppliedStoryOutcome else { return }
        hasAppliedStoryOutcome = true

        if victoryFlag {
            if isUserStoryFlag {
                viewModel.incrementUserPosition()
            } else {
                viewModel.incrementPosition()
            }
        } else {
            viewModel.decreaseStamina(by: 10)
        }

        isPresenting = false
    }

    private func showPremiumUpsellIfNeeded() -> Bool {
        // UserDefaultsからカウンターを取得
        let count = UserDefaults.standard.integer(forKey: "launchPreCount") + 1
        
        // カウンターを更新
        UserDefaults.standard.set(count, forKey: "launchPreCount")
        
        // 5回に1回だけプレミアム案内を表示する
        if count % 5 == 0 {
            preFlag = true
            return true
        }

        return false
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
    // プレビュー用の状態変数
    @State static var isPresenting = false
    @State static var navigateToQuizResultView = false

    static var previews: some View {
        // プレビューで使用するためのダミーの依存オブジェクト
        let dummyResults = [QuizResult]() // 適切なダミーデータで置き換えてください
        let authManager = AuthManager() // 適切なダミーまたはモックオブジェクトで置き換えてください

        // プレビュー用にビューを初期化
        StoryQuizResultView(results: dummyResults, authManager: authManager, isPresenting: $isPresenting, navigateToQuizResultView: $navigateToQuizResultView, playerExperience: 10, playerMoney: 10, elapsedTime: 0, quizLevel: .beginner, victoryFlag: .constant(true), isUserStoryFlag: .constant(false), viewModel: PositionViewModel.shared)
            .environmentObject(AppState.shared)
    }
}
