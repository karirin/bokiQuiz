//
//  ContentView.swift
//  boki
//

import SwiftUI
import AVFoundation

// MARK: - Preference Key
struct ViewPositionKey: PreferenceKey {
    static var defaultValue: [CGRect] = []
    static func reduce(value: inout [CGRect], nextValue: () -> [CGRect]) {
        value.append(contentsOf: nextValue())
    }
}

// MARK: - Modern UI Components

struct ModernUserNameBar: View {
    let userName: String
    let streakCount: Int

    var body: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color.blue.opacity(0.6), Color.purple.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 32, height: 32)
                .overlay(
                    Image(systemName: "person.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 14, weight: .semibold))
                )

            Text(userName.isEmpty ? "ゲスト" : userName)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(Color("fontGray"))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .frame(maxWidth: 220, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        )
    }
}

struct ModernCoinBar: View {
    let coins: Int
    @State private var isAnimating = false

    var body: some View {
        HStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.yellow, Color.orange],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 24, height: 24)
                    .shadow(color: .orange.opacity(0.5), radius: 3, x: 0, y: 2)
                Text("¢")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
            }
            .scaleEffect(isAnimating ? 1.1 : 1.0)

            Text("\(coins)")
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundColor(Color("fontGray"))
                .contentTransition(.numericText())
                .lineLimit(1)
                .minimumScaleFactor(0.75)
                .monospacedDigit()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(.ultraThinMaterial)
                .overlay(
                    Capsule()
                        .strokeBorder(
                            LinearGradient(
                                colors: [Color.yellow.opacity(0.5), Color.orange.opacity(0.3)],
                                startPoint: .top,
                                endPoint: .bottom
                            ),
                            lineWidth: 1.5
                        )
                )
                .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 2)
        )
        .onChange(of: coins) { _ in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { isAnimating = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { isAnimating = false }
        }
    }
}

struct ModernLevelBar: View {
    let level: Int
    let experience: Int
    let maxExperience: Int

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.purple, Color.blue],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 40, height: 40)
                    .shadow(color: .purple.opacity(0.4), radius: 4, x: 0, y: 2)
                VStack(spacing: -2) {
                    Text("Lv")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.white.opacity(0.8))
                    Text("\(level)")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
            }
            ProgressExpBar(level: level, experience: experience)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
        )
    }
}

struct ModernStatusCard: View {
    let avatarName: String
    let baseHp: Int
    let bonusHp: Int
    let baseAttack: Int
    let bonusAttack: Int

    func isSmallDevice() -> Bool {
        return UIScreen.main.bounds.width < 390
    }

    var body: some View {
        HStack(spacing: isSmallDevice() ? 0 : -20) {
            ZStack {
                Image(avatarName.isEmpty ? "defaultIcon" : avatarName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: isSmallDevice() ? 150 : 200)
                    .shadow(color: Color.black.opacity(0.3), radius: 5, x: 5, y: 5)
            }
            .padding(.trailing, 20)

            VStack {
                VStack(spacing: 0) {
                    ZStack {
                        Image("ハートバー")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 40)
                        Text("\(baseHp)")
                            .font(.system(size: 20))
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .padding(.leading, 45)
                            .padding(.top, 10)
                    }
                    HStack(spacing: 3) {
                        ZStack {
                            Image("上昇バー１")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 30)
                            HStack(spacing: 0) {
                                Text("＋\(bonusHp)")
                                    .padding(.top, 3)
                                    .font(.system(size: 18))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.7)
                                    .fixedSize(horizontal: true, vertical: false)
                                Image(avatarName.isEmpty ? "defaultIcon" : avatarName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: isSmallDevice() ? 30 : 40)
                                    .padding(.top, 8)
                            }
                            .padding(.leading, 40)
                            .frame(minWidth: isSmallDevice() ? 92 : 108, alignment: .leading)
                        }
                        .padding(.leading, 40)
                    }
                }
                VStack(spacing: 0) {
                    ZStack {
                        Image("攻撃バー")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 40)
                        Text("\(baseAttack)")
                            .font(.system(size: 20))
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .padding(.leading, 45)
                            .padding(.top, 8)
                    }
                    HStack(spacing: 3) {
                        ZStack {
                            Image("上昇バー２")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 30)
                            HStack(spacing: 0) {
                                Text("＋\(bonusAttack)")
                                    .padding(.top, 3)
                                    .font(.system(size: 18))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.7)
                                    .fixedSize(horizontal: true, vertical: false)
                                Image(avatarName.isEmpty ? "defaultIcon" : avatarName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: isSmallDevice() ? 30 : 40)
                                    .padding(.top, 8)
                            }
                            .padding(.leading, 40)
                            .frame(minWidth: isSmallDevice() ? 92 : 108, alignment: .leading)
                        }
                        .padding(.leading, 40)
                    }
                }
            }
            .padding(.top, isSmallDevice() ? 10 : 0)
        }
    }
}

struct PressedEffectStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(configuration.isPressed ? 0.7 : 1.0)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - Menu Buttons
struct ContentMenuButtons: View {
    let audioManager: AudioManager
    @Binding var tutorialNum: Int
    @Binding var isPresentingTraining: Bool
    @Binding var isPresentingQuizList: Bool
    @Binding var isPresentingGachaView: Bool
    @Binding var isPresentingRankingView: Bool
    @Binding var isPresentingIllustratedView: Bool
    @Binding var isPresentingTittleView: Bool

    var isSmallDevice: Bool { UIScreen.main.bounds.width < 390 }

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Spacer()
                Button(action: {
                    generateHapticFeedback()
                    isPresentingTraining = true
                    audioManager.playSound()
                }) {
                    Image("ダンジョンボタン").resizable().scaledToFit().frame(width: 150)
                }
                .buttonStyle(PressedEffectStyle()).shadow(radius: 3)
                Spacer()
                Button(action: {
                    generateHapticFeedback()

                    if tutorialNum == 1 {
                        tutorialNum = 2

                        if let userId = AuthManager.shared.currentUserId, !userId.isEmpty {
                            AuthManager.shared.updateTutorialNum(userId: userId, tutorialNum: 2) { _ in
                            }
                        }
                    }

                    isPresentingQuizList = true
                    audioManager.playSound()
                }) {
                    Image("トレーニングボタン")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150)
                        .background(GeometryReader { geometry in
                            Color.clear.preference(key: ViewPositionKey.self, value: [geometry.frame(in: .global)])
                        })
                }
                .buttonStyle(PressedEffectStyle()).shadow(radius: 3)
                Spacer()
            }

            HStack {
                Spacer()
                Button(action: {
                    generateHapticFeedback()
                    isPresentingGachaView = true
                    audioManager.playSound()
                }) {
                    Image("ガチャボタン").resizable().scaledToFit().frame(height: 60)
                }
                .buttonStyle(PressedEffectStyle()).shadow(radius: 3)
                Spacer()
                Button(action: {
                    generateHapticFeedback()
                    isPresentingRankingView = true
                    audioManager.playSound()
                }) {
                    Image("ランキングボタン").resizable().scaledToFit().frame(height: 60)
                }
                .buttonStyle(PressedEffectStyle()).shadow(radius: 3)
                Spacer()
            }

            HStack {
                Spacer()
                Button(action: {
                    generateHapticFeedback()
                    isPresentingIllustratedView = true
                    audioManager.playSound()
                }) {
                    Image("おとも図鑑ボタン").resizable().scaledToFit().frame(height: 65)
                }
                .buttonStyle(PressedEffectStyle()).shadow(radius: 3)
                Spacer()
                Button(action: {
                    generateHapticFeedback()
                    isPresentingTittleView = true
                    audioManager.playSound()
                }) {
                    Image("称号ボタン").resizable().scaledToFit().frame(height: 65)
                }
                .buttonStyle(PressedEffectStyle()).shadow(radius: 3)
                Spacer()
            }
        }
        .shadow(radius: 3)
    }
}

// MARK: - Navigation Links
struct ContentNavigationLinks: View {
    let tutorialNum: Int
    @Binding var isPresentingQuizList: Bool
    @Binding var isPresentingTraining: Bool
    @Binding var isPresentingGachaView: Bool
    @Binding var isPresentingIllustratedView: Bool
    @Binding var isPresentingRankingView: Bool
    @Binding var isPresentingTittleView: Bool
    let audioManager: AudioManager

    var body: some View {
        VStack {
            Group {
                NavigationLink(
                    "",
                    destination: ManagerListView(
                        isPresenting: $isPresentingQuizList,
                        initialTutorialNum: tutorialNum == 1 ? 2 : tutorialNum
                    )
                    .navigationBarBackButtonHidden(true),
                    isActive: $isPresentingQuizList
                )
                NavigationLink("", destination: StoryView(isReturnActive: .constant(true), isPresented: $isPresentingTraining).navigationBarBackButtonHidden(true), isActive: $isPresentingTraining)
                NavigationLink("", destination: GachaView().navigationBarBackButtonHidden(true), isActive: $isPresentingGachaView)
                NavigationLink("", destination: IllustratedView(isPresenting: .constant(false)).navigationBarBackButtonHidden(true), isActive: $isPresentingIllustratedView)
            }
            NavigationLink("", destination: RankingView(audioManager: audioManager).navigationBarBackButtonHidden(true), isActive: $isPresentingRankingView)
            NavigationLink("", destination: TitleListView().navigationBarBackButtonHidden(true), isActive: $isPresentingTittleView)
        }
    }
}

// MARK: - Main ContentView
struct ContentView: View {
    @ObservedObject var authManager = AuthManager.shared
    @State private var userName: String = ""
    @State private var avatar: [[String: Any]] = []
    @State private var userMoney: Int = 0
    @State private var userHp: Int = 100
    @State private var userAttack: Int = 20
    @State private var tutorialNum: Int = 0
    @State private var isButtonEnabled: Bool = true
    @State private var lastClickedDate: Date?
    @State private var isPresentingQuizList: Bool = false
    @State private var isPresentingTraining: Bool = false
    @State private var isPresentingGachaView: Bool = false
    @State private var isPresentingAvatarList: Bool = false
    @State private var isPresentingIllustratedView: Bool = false
    @State private var isPresentingRankingView: Bool = false
    @State private var isPresentingTittleView: Bool = false
    @ObservedObject var audioManager = AudioManager.shared
    @State private var buttonRect: CGRect = .zero
    @State private var bubbleHeight: CGFloat = 0.0
    @State private var tutorialPulse: Bool = false
    @State private var isLoading: Bool = true
    @State private var showLoginModal: Bool = false
    @State private var showLoginBonusModern: Bool = false
    @State private var loginCount: Int = 0
    @State private var currentBonus: Int = 0
    @State private var helpFlag: Bool = false
    @State private var startFlag: Bool = false
    @State private var isFlag: Bool = false
    @State private var hasCompletedLaunchSetup: Bool = false
    @ObservedObject var interstitial = Interstitial()
    @ObservedObject var appState = AppState.shared

    private var maxExperience: Int { return 100 }

    private var avatarName: String {
        return avatar.first?["name"] as? String ?? ""
    }
    private var avatarBonusHp: Int {
        return avatar.first?["health"] as? Int ?? 0
    }
    private var avatarBonusAttack: Int {
        return avatar.first?["attack"] as? Int ?? 0
    }

    func isSmallDevice() -> Bool {
        return UIScreen.main.bounds.width < 390
    }

    var body: some View {
        NavigationView {
            ZStack {
                if isLoading {
                    VStack {
                        ActivityIndicator()
                    }
                    .background(Color("Color2"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    VStack(spacing: 0) {
                        if appState.shouldShowAds {
                            AdBannerView()
                                .frame(height: 60)
                        }
                        ZStack {
                            Image("背景IT")
                                .resizable()
                                .edgesIgnoringSafeArea(.all)

                            ScrollView(.vertical, showsIndicators: false) {
                                VStack(spacing: 12) {
                                    // MARK: - ヘッダー
                                    VStack(spacing: 10) {
                                        HStack {
                                            ModernUserNameBar(
                                                userName: userName,
                                                streakCount: loginCount
                                            )
                                            Spacer()
                                            ModernCoinBar(coins: userMoney)
                                            HelpView {
                                                helpFlag = true
                                            }
                                            .padding(.leading, 8)
                                        }
                                        .padding(.horizontal)

                                        ModernLevelBar(
                                            level: authManager.level,
                                            experience: authManager.experience,
                                            maxExperience: maxExperience
                                        )
                                        .padding(.horizontal)
                                    }

                                    // MARK: - ステータスエリア
                                    ModernStatusCard(
                                        avatarName: avatarName,
                                        baseHp: userHp,
                                        bonusHp: avatarBonusHp,
                                        baseAttack: userAttack,
                                        bonusAttack: avatarBonusAttack
                                    )
                                    .padding(.horizontal)

                                    // MARK: - メニューボタン
                                    ContentMenuButtons(
                                        audioManager: audioManager,
                                        tutorialNum: $tutorialNum,
                                        isPresentingTraining: $isPresentingTraining,
                                        isPresentingQuizList: $isPresentingQuizList,
                                        isPresentingGachaView: $isPresentingGachaView,
                                        isPresentingRankingView: $isPresentingRankingView,
                                        isPresentingIllustratedView: $isPresentingIllustratedView,
                                        isPresentingTittleView: $isPresentingTittleView
                                    )

                                    // Navigation Links
                                    ContentNavigationLinks(
                                        tutorialNum: tutorialNum,
                                        isPresentingQuizList: $isPresentingQuizList,
                                        isPresentingTraining: $isPresentingTraining,
                                        isPresentingGachaView: $isPresentingGachaView,
                                        isPresentingIllustratedView: $isPresentingIllustratedView,
                                        isPresentingRankingView: $isPresentingRankingView,
                                        isPresentingTittleView: $isPresentingTittleView,
                                        audioManager: audioManager
                                    )
                                }
                            }
                        }
                    }
                    .onPreferenceChange(ViewPositionKey.self) { positions in
                        self.buttonRect = positions.first ?? .zero
                    }
                }

                // MARK: - Overlays
                if showLoginBonusModern {
                    LoginBonusModernView(
                        isPresented: $showLoginBonusModern,
                        loginCount: loginCount,
                        currentBonus: currentBonus,
                        authManager: authManager,
                        onCollected: {
                            authManager.getUserMoney { money in
                                self.userMoney = money
                            }
                        }
                    )
                    .transition(.opacity)
                    .zIndex(100)
                }

                if helpFlag {
                    HelpModalView(audioManager: audioManager, isPresented: $helpFlag)
                }

                if isFlag {
                    ChangeNameView(
                        isPresented: $isFlag,
                        isReturnBtn: .constant(false),
                        tutorialNum: $tutorialNum,
                        authManager: authManager
                    )
                }

                if startFlag {
                    TutorialModalView(isPresented: $startFlag, isFlag: $isFlag, showAlert: $startFlag)
                }

                if tutorialNum == 1 {
                    GeometryReader { geometry in
                        let origin = geometry.frame(in: .global).origin
                        let localX = buttonRect.midX - origin.x
                        let localY = buttonRect.midY - origin.y
                        let cutoutWidth = max(buttonRect.width, 0)
                        let cutoutHeight = max(buttonRect.height, 0)

                        Color.black.opacity(0.6)
                            .overlay(
                                RoundedRectangle(cornerRadius: 30, style: .continuous)
                                    .frame(width: cutoutWidth, height: cutoutHeight)
                                    .position(x: localX, y: localY)
                                    .blendMode(.destinationOut)
                            )
                            .compositingGroup()
                    }
                    .ignoresSafeArea()
                    .allowsHitTesting(false)

                    GeometryReader { geometry in
                        let origin = geometry.frame(in: .global).origin
                        let localX = buttonRect.midX - origin.x
                        let localY = buttonRect.midY - origin.y
                        let cutoutWidth = max(buttonRect.width, 0)
                        let cutoutHeight = max(buttonRect.height, 0)

                        RoundedRectangle(cornerRadius: 30, style: .continuous)
                            .stroke(Color(hex: "667eea"), lineWidth: 3)
                            .frame(width: cutoutWidth, height: cutoutHeight)
                            .position(x: localX, y: localY)
                            .scaleEffect(tutorialPulse ? 1.05 : 1.0)
                            .opacity(tutorialPulse ? 0.6 : 1.0)
                    }
                    .ignoresSafeArea()
                    .allowsHitTesting(false)

                    VStack {
                        Spacer()
                            .frame(height: buttonRect.minY - bubbleHeight)
                        VStack(spacing: 10) {
                            HStack(spacing: 4) {
                                Text("STEP 1")
                                    .font(.system(size: 11, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(
                                        LinearGradient(
                                            colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .clipShape(Capsule())
                            }

                            Image(systemName: "hand.tap.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )

                            Text("「学習モード」をタップ")
                                .font(.system(size: 17, weight: .bold))
                                .foregroundColor(Color("fontGray"))

                            Text("最初の問題に挑戦してみましょう")
                                .font(.system(size: 13))
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 28)
                        .padding(.vertical, 22)
                        .background(Color("Color2"))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(color: .black.opacity(0.2), radius: 15, y: 8)
                        .background(GeometryReader { geometry in
                            Path { _ in
                                DispatchQueue.main.async {
                                    self.bubbleHeight = geometry.size.height + 16
                                }
                            }
                        })
                        Spacer()
                    }
                    .ignoresSafeArea()
                    .allowsHitTesting(false)

                    VStack {
                        HStack {
                            Button(action: {
                                generateHapticFeedback()
                                tutorialNum = 0
                                authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 0) { _ in
                                }
                            }) {
                                HStack(spacing: 6) {
                                    Image(systemName: "forward.fill")
                                        .font(.system(size: 12))
                                    Text("スキップ")
                                        .font(.system(size: 14, weight: .semibold))
                                }
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 12)
                                .background(Color.white.opacity(0.2))
                                .clipShape(Capsule())
                            }
                            .padding(.leading, 20)
                            .padding(.top, 60)
                            Spacer()
                        }
                        Spacer()
                    }
                }
            }
            .fontWeight(.bold)
            .background(Color("Color2"))
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            handleOnAppear()
        }
        .onChange(of: showLoginModal) { _ in
            authManager.getUserMoney { money in self.userMoney = money }
        }
        .onChange(of: isPresentingQuizList) { isPresenting in
            fetchUserInfoIfNeeded(isPresenting: isPresenting)
            authManager.fetchUserExperienceAndLevel()
        }
        .onChange(of: isPresentingTraining) { isPresenting in
            fetchUserInfoIfNeeded(isPresenting: isPresenting)
            authManager.fetchUserExperienceAndLevel()
        }
        .onChange(of: isPresentingAvatarList) { isPresenting in
            fetchUserInfoIfNeeded(isPresenting: isPresenting)
            authManager.fetchUserExperienceAndLevel()
        }
        .background(Color("purple2").opacity(0.6))
        .edgesIgnoringSafeArea(.all)
        .onChange(of: tutorialNum) { num in
            if num == 1 {
                withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                    tutorialPulse = true
                }
            } else {
                tutorialPulse = false
            }
        }
    }

    private func handleOnAppear() {
        if hasCompletedLaunchSetup {
            if let userId = authManager.currentUserId, !userId.isEmpty {
                refreshLastClickedDate(for: userId)
            }
            loadHomeData()
            return
        }

        hasCompletedLaunchSetup = true

        if let userId = authManager.currentUserId, !userId.isEmpty {
            setupLaunchFlow(for: userId)
        } else {
            authManager.anonymousSignIn {
                guard let userId = authManager.currentUserId, !userId.isEmpty else { return }
                setupLaunchFlow(for: userId)
            }
        }
    }

    private func setupLaunchFlow(for userId: String) {
        refreshLastClickedDate(for: userId)

        let userDefaults = UserDefaults.standard
        let isFirstLaunch = !userDefaults.bool(forKey: "hasLaunchedBeforeOnappear")
        let shouldShowStartupTutorial = isFirstLaunch && !userDefaults.bool(forKey: "hasSeenTutorial")

        authManager.checkIfUserIdExists(userId: userId) { exists in
            let finishLaunchSetup = {
                userDefaults.set(true, forKey: "hasLaunchedBeforeOnappear")
                loadHomeData(resetTutorialProgress: !shouldShowStartupTutorial) {
                    presentInitialTutorialIfNeeded(
                        shouldShowStartupTutorial: shouldShowStartupTutorial,
                        userDefaults: userDefaults
                    )
                }
            }

            if isFirstLaunch && !exists {
                authManager.saveUserToDatabase(userName: "") { _ in
                    finishLaunchSetup()
                }
            } else {
                finishLaunchSetup()
            }
        }
    }

    private func refreshLastClickedDate(for userId: String) {
        authManager.fetchLastClickedDate(userId: userId) { lastDate in
            if let lastDate = lastDate {
                let timeInterval = Date().timeIntervalSince(lastDate)
                isButtonEnabled = timeInterval >= 86400
            } else {
                isButtonEnabled = true
            }
        }
    }

    private func presentInitialTutorialIfNeeded(shouldShowStartupTutorial: Bool, userDefaults: UserDefaults) {
        if shouldShowStartupTutorial {
            userDefaults.set(true, forKey: "hasSeenTutorial")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                guard !startFlag else { return }
                startFlag = true
            }
        }
    }

    private func loadHomeData(resetTutorialProgress: Bool = false, completion: (() -> Void)? = nil) {
        authManager.fetchUserInfo { (name, avatar, money, hp, attack, tutorialNum) in
            self.userName = name ?? ""
            self.avatar = avatar ?? [[String: Any]]()
            self.userMoney = money ?? 0
            self.userHp = hp ?? 100
            self.userAttack = attack ?? 20
            let fetchedTutorialNum = tutorialNum ?? 0
            if resetTutorialProgress && fetchedTutorialNum != 0,
               let userId = authManager.currentUserId,
               !userId.isEmpty {
                self.tutorialNum = 0
                authManager.updateTutorialNum(userId: userId, tutorialNum: 0) { _ in
                }
            } else {
                self.tutorialNum = fetchedTutorialNum
            }
            self.isLoading = false
            completion?()
        }
        authManager.fetchAvatars {
            self.avatar = authManager.avatars.map { ["name": $0.name] }
        }
        authManager.fetchUserExperienceAndLevel()
        authManager.fetchCurrentLoginStreak { streakCount in
            self.loginCount = streakCount
        }
        authManager.shouldShowLoginBonus { shouldShow in
            if shouldShow {
                authManager.checkAndGrantLoginBonus500 { success in
                    if success {
                        DispatchQueue.main.async {
                            self.loginCount = authManager.loginCount
                            self.currentBonus = authManager.loginBonus
                            self.showLoginBonusModern = true
                        }
                    }
                }
            }
        }
    }

    private func fetchUserInfoIfNeeded(isPresenting: Bool) {
        if !isPresenting {
            loadHomeData()
            authManager.fetchCurrentLoginStreak { streakCount in
                self.loginCount = streakCount
            }
        }
    }

    func saveLastLoginDate() {
        UserDefaults.standard.set(Date(), forKey: "lastLoginDate")
    }

    func checkForLoginBonus() -> Bool {
        let lastLoginDate = UserDefaults.standard.object(forKey: "lastLoginDate") as? Date ?? Date.distantPast
        let components = Calendar.current.dateComponents([.day], from: lastLoginDate, to: Date())
        return (components.day ?? 0) > 0
    }
}

struct ProgressBar: View {
    var value: Float

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .opacity(0.3)
                    .foregroundColor(Color(UIColor.systemTeal))
                Rectangle()
                    .frame(width: CGFloat(self.value) * geometry.size.width, height: geometry.size.height)
                    .foregroundColor(Color(UIColor.systemTeal))
                    .animation(.linear)
            }
        }
        .cornerRadius(45.0)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
