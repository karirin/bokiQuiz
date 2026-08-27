//
//  QuizResultView.swift main
//  it
//
//  Created by hashimo ryoya on 2023/09/18.
//

import SwiftUI

struct QuizResult {
    var question: String
    var userAnswer: String
    var correctAnswer: String
    var explanation: String
    var isCorrect: Bool  // 正解か不正解かを示すプロパティ
    var showExplanation: Bool = false
}

struct QuizTotal {
    var totalAnswers: Int
}

struct QuizResultView: View {
//    var results: [QuizResult]
    let quizLevel: QuizLevel
    @State private var showModal = false
    @State private var selectedTab = 0
    @State private var adFlag = false
    @State private var showLevelUpModal = false
    @State private var showTittleModal = false
    @State private var showMemoView = false
    @State private var currentMemo = ""
    @State private var selectedQuestion = ""
    @ObservedObject var authManager: AuthManager
    @ObservedObject var audioManager = AudioManager.shared
    // QuizResultView.swift
    @State private var playerExperience: Int
    @State private var playerMoney: Int
    @State private var isContentView: Bool = false
    var elapsedTime: TimeInterval
    @State var results: [QuizResult]
    let quizBossLevel: QuizBossLevel
    @State private var isShow: Bool = true
    @State private var flag: Bool = false
    @State private var preFlag: Bool = false
    @State private var showSubFlag: Bool = false
    @State private var level3flag: Bool = false
    @State private var level5flag: Bool = false
    @State private var level10flag: Bool = false
    @State private var answer30flag: Bool = false
    @State private var answer50flag: Bool = false
    @State private var answer100flag: Bool = false
    @State private var goburinflag: Bool = false
    @State private var kaijyuflag: Bool = false
    @State private var shinjyuflag: Bool = false
    @ObservedObject var appState = AppState.shared
    @Binding var isPresenting: Bool
    @Binding var navigateToQuizResultView: Bool
    @State private var isHidden = false
    private let interstitial = Interstitial()
    @Environment(\.presentationMode) var presentationMode
    private let adViewControllerRepresentable = AdViewControllerRepresentable()
    @State private var restart = false

    // QuizResultView.swift
    init(results: [QuizResult], authManager: AuthManager, isPresenting: Binding<Bool>, navigateToQuizResultView: Binding<Bool>, playerExperience: Int, playerMoney: Int, elapsedTime: TimeInterval, quizBossLevel: QuizBossLevel, quizLevel: QuizLevel) {
        _results = State(initialValue: results)
        self.authManager = authManager
        _isPresenting = isPresenting
        _navigateToQuizResultView = navigateToQuizResultView
        _playerExperience = State(initialValue: playerExperience)
        _playerMoney = State(initialValue: playerMoney)
        self.elapsedTime = elapsedTime
        self.quizBossLevel = quizBossLevel
        self.quizLevel = quizLevel
    }
    
    // MARK: - Computed Properties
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
            LinearGradient(
                gradient: Gradient(colors: [Color(.systemBackground), Color(.systemGray6)]),
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            NavigationView {
                VStack(spacing: 0) {
                    if shouldShowAds {
                        HStack {
                            Spacer()
                            Button(action: { showSubFlag = true; audioManager.playSound() }) {
                                Image("プレミアムプランボタン")
                                    .resizable()
                                    .frame(width: 240, height: 70)
                            }
                            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                            .fullScreenCover(isPresented: $showSubFlag) {
                                PreView(audioManager: audioManager)
                            }
                            Spacer()
                        }
                        .padding(.top, 10)
                    }
                    ScrollView {
                        resultSummaryCard
                            .padding(.horizontal).padding(.top, 5)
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
            .gesture(DragGesture().onEnded { value in
                if value.translation.width > 80 { isPresenting = false }
            })
            .background {
                if shouldShowAds {
                    adViewControllerRepresentable.frame(width: .zero, height: .zero)
                }
            }

            modalOverlays
        }
        .fullScreenCover(isPresented: $preFlag) {
            PreView(audioManager: audioManager)
        }
        .onChange(of: authManager.didLevelUp) { newValue in
            if newValue {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    showLevelUpModal = true
                    audioManager.playLevelUpSound()
                }
            }
        }
        .onAppear {
            setupOnAppear()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                showModal = true
            }
        }
    }

    // MARK: - Result Summary Card
    private var resultSummaryCard: some View {
        VStack(spacing: 16) {
            if elapsedTime != 0 {
                // Time Attack
                VStack(spacing: 12) {
                    HStack {
                        Image(systemName: "stopwatch.fill").font(.title2).foregroundColor(.orange)
                        Text("タイムアタック結果").font(.title2).fontWeight(.semibold)
                    }
                    Text(formatDuration(elapsedTime))
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                    HStack(spacing: 20) {
                        resultActionButton(title: "解説を見る", systemImage: "book.fill") {
                            generateHapticFeedback()
                            withAnimation(.spring()) { isHidden.toggle() }
                        }
                        resultActionButton(title: "ランキング", systemImage: "chart.bar.fill") {
                            generateHapticFeedback()
                        }
                    }
                }
            } else {
                // Regular
                HStack(spacing: 30) {
                    ZStack {
                        Circle().stroke(Color(.systemGray5), lineWidth: 8).frame(width: 50, height: 50)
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
                            .font(.caption).fontWeight(.semibold)
                    }
                    .padding(.top, 8)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("正解率").font(.subheadline).foregroundColor(.secondary)
                        Text("\(String(format: "%.1f", accuracyPercentage))%")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                    }
                }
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

    // MARK: - Tab Selector
    private var tabSelector: some View {
        HStack(spacing: 0) {
            tabButton(title: "結果詳細", index: 0, systemImage: "list.bullet")
            tabButton(title: "統計", index: 1, systemImage: "chart.pie")
        }
        .padding(.horizontal)
        .padding(.top, 16)
    }

    private func tabButton(title: String, index: Int, systemImage: String) -> some View {
        Button(action: {
            generateHapticFeedback()
            withAnimation(.spring()) { selectedTab = index }
        }) {
            HStack {
                Image(systemName: systemImage).font(.system(size: 16, weight: .medium))
                Text(title).font(.system(size: 16, weight: .medium))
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

    // MARK: - Results Content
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
                Text("問題 \(index + 1)").font(.headline)
                Spacer()
                Text(result.isCorrect ? "正解" : "不正解")
                    .font(.caption).fontWeight(.semibold)
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(RoundedRectangle(cornerRadius: 8)
                        .fill(result.isCorrect ? Color.green.opacity(0.2) : Color.red.opacity(0.2)))
                    .foregroundColor(result.isCorrect ? .green : .red)
            }
            Text(result.question).font(.body).lineLimit(nil)
            VStack(alignment: .leading, spacing: 8) {
                answerRow(title: "あなたの回答", answer: result.userAnswer,
                          isCorrect: result.isCorrect, isUserAnswer: true)
                answerRow(title: "正解", answer: result.correctAnswer,
                          isCorrect: true, isUserAnswer: false)
            }
            if !result.explanation.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "lightbulb.fill").font(.caption).foregroundColor(.orange)
                        Text("解説").font(.caption).fontWeight(.semibold).foregroundColor(.secondary)
                        Spacer()
                    }
                    Text(result.explanation).font(.body).foregroundColor(.secondary).lineLimit(nil)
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

    private func answerRow(title: String, answer: String, isCorrect: Bool, isUserAnswer: Bool) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title).font(.caption).foregroundColor(.secondary).frame(width: 80, alignment: .leading)
            Text(answer).font(.body)
                .foregroundColor(isUserAnswer ? (isCorrect ? .green : .red) : .primary)
                .fontWeight(isUserAnswer ? .medium : .regular).lineLimit(nil)
            Spacer()
        }
    }

    // MARK: - Statistics Content
    private var statisticsContent: some View {
        VStack(spacing: 20) {
            HStack(spacing: 12) {
                statisticCard(title: "正解数", value: "\(correctAnswersCount)",
                              icon: "checkmark.circle.fill", color: .green)
                statisticCard(title: "不正解数", value: "\(results.count - correctAnswersCount)",
                              icon: "xmark.circle.fill", color: .red)
            }
            HStack(spacing: 12) {
                statisticCard(title: "正解率", value: "\(String(format: "%.1f", accuracyPercentage))%",
                              icon: "percent", color: .blue)
                statisticCard(title: "総問題数", value: "\(results.count)",
                              icon: "questionmark.circle.fill", color: .orange)
            }
            VStack(alignment: .leading, spacing: 16) {
                Text("詳細統計").font(.headline)
                VStack(spacing: 12) {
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
        .padding(.horizontal)
        .padding(.top, 16)
    }

    private func statisticCard(title: String, value: String, icon: String, color: Color) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon).font(.title2).foregroundColor(color)
            Text(value).font(.title).fontWeight(.bold)
            Text(title).font(.caption).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity).padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        )
    }

    private func statisticRow(title: String, value: String) -> some View {
        HStack {
            Text(title).font(.body).foregroundColor(.secondary)
            Spacer()
            Text(value).font(.body).fontWeight(.medium)
        }
    }

    private func resultActionButton(title: String, systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: systemImage).font(.system(size: 14, weight: .medium))
                Text(title).font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(.white).padding(.vertical, 10).padding(.horizontal, 16)
            .background(RoundedRectangle(cornerRadius: 20).fill(Color.accentColor))
        }
    }

    private var backButton: some View {
        Button(action: {
            generateHapticFeedback()
            isPresenting = false
            audioManager.playCancelSound()
        }) {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left").font(.system(size: 16, weight: .medium))
                Text("戻る").font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(.accentColor)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var modalOverlays: some View {
        if showModal {
            ExperienceModalView(showModal: $showModal, addedExperience: playerExperience,
                                addedMoney: playerMoney, authManager: authManager)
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
        if goburinflag {
            ModalTittleView(showLevelUpModal: $goburinflag, authManager: authManager, tittleNumber: .constant(44))
        }
        if kaijyuflag {
            ModalTittleView(showLevelUpModal: $kaijyuflag, authManager: authManager, tittleNumber: .constant(55))
        }
        if shinjyuflag {
            ModalTittleView(showLevelUpModal: $shinjyuflag, authManager: authManager, tittleNumber: .constant(66))
        }
        NavigationLink("", destination: ContentView().navigationBarBackButtonHidden(true), isActive: $isContentView)
    }

    private func maxConsecutiveCorrect() -> Int {
        var maxStreak = 0; var currentStreak = 0
        for result in results {
            if result.isCorrect { currentStreak += 1; maxStreak = max(maxStreak, currentStreak) }
            else { currentStreak = 0 }
        }
        return maxStreak
    }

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
        if playerExperience != 5 {
            if quizBossLevel == .goburin {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "ゴブリン") { exists in
                    if !exists { goburinflag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "ゴブリン") }
                }
            }
            if quizBossLevel == .kaijyu {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "ガルーラ") { exists in
                    if !exists { kaijyuflag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "ガルーラ") }
                }
            }
            if quizBossLevel == .shinjyu {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "ルーン") { exists in
                    if !exists { shinjyuflag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "ルーン") }
                }
            }
        }
        authManager.fetchUserExperienceAndLevel()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            if authManager.level > 2 {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "レベル３") { exists in
                    if !exists { level3flag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "レベル３") }
                }
            }
            if authManager.level > 4 {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "レベル５") { exists in
                    if !exists { level5flag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "レベル５") }
                }
            }
            if authManager.level > 9 {
                authManager.checkTitles(userId: authManager.currentUserId!, title: "レベル１０") { exists in
                    if !exists { level10flag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "レベル１０") }
                }
            }
            authManager.fetchTotalAnswersData(userId: authManager.currentUserId!) { (_, totalAnswers) in
                if totalAnswers > 30 {
                    authManager.checkTitles(userId: authManager.currentUserId!, title: "回答数３０") { exists in
                        if !exists { answer30flag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "回答数３０") }
                    }
                }
                if totalAnswers > 50 {
                    authManager.checkTitles(userId: authManager.currentUserId!, title: "回答数５０") { exists in
                        if !exists { answer50flag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "回答数５０") }
                    }
                }
                if totalAnswers > 100 {
                    authManager.checkTitles(userId: authManager.currentUserId!, title: "回答数１００") { exists in
                        if !exists { answer100flag = true; authManager.saveTitleForUser(userId: authManager.currentUserId!, title: "回答数１００") }
                    }
                }
            }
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

    
    func formatDuration(_ duration: TimeInterval) -> String {
        let formatter = DateComponentsFormatter()
        formatter.unitsStyle = .positional
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.zeroFormattingBehavior = .pad
        return formatter.string(from: duration) ?? ""
    }
    
    func executeProcessEveryFortyTimes() {
        // UserDefaultsからカウンターを取得
        let count = UserDefaults.standard.integer(forKey: "launchPreCount") + 1
        
        // カウンターを更新
        UserDefaults.standard.set(count, forKey: "launchPreCount")
        
        // 3回に1回の割合で処理を実行
        if count % 3 == 0 {
            preFlag = true
        }
    }
}

struct ExperienceModalView: View {
    @Binding var showModal: Bool
    var addedExperience: Int
    var addedMoney: Int
    @State private var currentExperience: Double = 0
    @State private var currentMoney: Double = 0
    @State private var showContent = false
    let maxExperience: Double = 100
    @ObservedObject var authManager: AuthManager
    @ObservedObject var audioManager = AudioManager.shared

    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture { dismissModal() }

            VStack(spacing: 24) {
                // アニメーション付きアイコン
                ZStack {
                    Circle()
                        .fill(currentExperience != 5 ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
                        .frame(width: 100, height: 100)
                        .scaleEffect(showContent ? 1.0 : 0.8)
                        .animation(.spring(response: 0.6, dampingFraction: 0.6), value: showContent)

                    Image(systemName: currentExperience != 5 ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(currentExperience != 5 ? .green : .red)
                        .scaleEffect(showContent ? 1.0 : 0.5)
                        .animation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.2), value: showContent)
                }

                Text(currentExperience != 5 ? "クリア！" : "ゲームオーバー")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                    .opacity(showContent ? 1 : 0)
                    .animation(.easeInOut(duration: 0.5).delay(0.4), value: showContent)

                // 獲得リワード
                VStack(spacing: 16) {
                    rewardRow(icon: "経験値", title: "経験値", value: "+\(Int(currentExperience))")
                    rewardRow(icon: "コイン", title: "コイン", value: "+\(Int(currentMoney))")
                }
                .opacity(showContent ? 1 : 0)
                .animation(.easeInOut(duration: 0.5).delay(0.6), value: showContent)

                // プログレスバー
                VStack(spacing: 12) {
                    Text("\(authManager.experience) / \(authManager.level * 100) 経験値")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.secondary)
                    ProgressBar1(value: Double(authManager.experience), maxValue: Double(authManager.level * 100))
                        .frame(height: 12)
                }
                .opacity(showContent ? 1 : 0)
                .animation(.easeInOut(duration: 0.5).delay(0.8), value: showContent)

                // 閉じるボタン
                Button(action: dismissModal) {
                    Text("続ける")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(RoundedRectangle(cornerRadius: 12).fill(Color.accentColor))
                }
                .opacity(showContent ? 1 : 0)
                .animation(.easeInOut(duration: 0.5).delay(1.0), value: showContent)
            }
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: 10)
            )
            .padding(.horizontal, 32)
            .scaleEffect(showContent ? 1.0 : 0.8)
            .animation(.spring(response: 0.6, dampingFraction: 0.8), value: showContent)
        }
        .onAppear {
            authManager.fetchUserFlag()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                showContent = true
                withAnimation(.easeInOut(duration: 1.0).delay(0.5)) {
                    currentExperience = Double(addedExperience) * Double(authManager.rewardFlag)
                    currentMoney = Double(addedMoney) * Double(authManager.rewardFlag)
                }
            }
            if addedExperience != 5 {
                audioManager.playGameClearSound()
            } else {
                audioManager.playGameOverSound()
            }
            DispatchQueue.global(qos: .background).async {
                authManager.fetchUserExperienceAndLevel()
            }
        }
    }

    private func rewardRow(icon: String, title: String, value: String) -> some View {
        HStack(spacing: 12) {
            Image(icon).resizable().frame(width: 24, height: 24)
            Text(title).font(.body)
            Spacer()
            Text(value).font(.headline).foregroundColor(.green).fontWeight(.semibold)
        }
        .padding(.horizontal, 16).padding(.vertical, 12)
        .background(RoundedRectangle(cornerRadius: 12).fill(Color(.systemGray6)))
    }

    private func dismissModal() {
        generateHapticFeedback()
        withAnimation(.spring()) { showContent = false }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { showModal = false }
        audioManager.playCancelSound()
    }
}

struct LevelUpModalView: View {
    @Binding var showLevelUpModal: Bool
    @ObservedObject var authManager: AuthManager
    @ObservedObject var audioManager = AudioManager.shared

    var body: some View {
        ZStack {
            // 半透明の背景
            Color.black.opacity(0.4)
                .edgesIgnoringSafeArea(.all)
                .onTapGesture {
                    showLevelUpModal = false
                }

            VStack(spacing: 0) {
                ZStack{
                    Image("レベルアップ")
                        .resizable()
                        .frame(width:250,height:250)
                    Text("\(authManager.level)")
                        .font(.system(size: 100))
                        .fontWeight(.medium)
                        .padding(.bottom,80)
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(20)
            .shadow(radius: 10)
            .padding()
        }
        .overlay(
            // 「×」ボタンを右上に配置
            Button(action: {
                showLevelUpModal = false
                audioManager.playCancelSound()
            }) {
                Image(systemName: "xmark.circle.fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.black)
                    .background(.white)
                    .cornerRadius(50)
                    .padding()
            }
            .offset(x: 130, y: -140)
        )
        .onAppear{
            authManager.fetchUserExperienceAndLevel()
        }
    }
}

struct ProgressBar1: View {
    var value: Double
    var maxValue: Double

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .opacity(0.3)
                    .foregroundColor(Color.blue)

                Rectangle()
                    .frame(width: CGFloat(self.value / self.maxValue) * geometry.size.width)
                    .foregroundColor(Color.blue)
                    .animation(.linear(duration: 1.0))
            }
        }
        .frame(height: 20)
        .cornerRadius(10)
    }
}


struct QuizResultView_Previews: PreviewProvider {
    // プレビュー用の状態変数
    @State static var isPresenting = false
    @State static var navigateToQuizResultView = false

    static var previews: some View {
        // プレビューで使用するためのダミーの依存オブジェクト
        let dummyResults = [QuizResult]() // 適切なダミーデータで置き換えてください
        let authManager = AuthManager() // 適切なダミーまたはモックオブジェクトで置き換えてください

        // プレビュー用にビューを初期化
        QuizResultView(results: dummyResults, authManager: authManager, isPresenting: $isPresenting, navigateToQuizResultView: $navigateToQuizResultView, playerExperience: 10, playerMoney: 10, elapsedTime: 0, quizBossLevel: .none, quizLevel: .beginner)
    }
}
