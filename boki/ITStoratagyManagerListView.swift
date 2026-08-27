//
//  ITStoratagyManagerListView.swift
//  it
//
//  Created by Apple on 2024/03/09.
//

import SwiftUI
import AVFoundation
import Firebase

struct ITStoratagyManagerListView: View {
    @State private var isIntermediateQuizActive: Bool = false
    @State private var isPresentingQuizBeginnerList: Bool = false
    @ObservedObject var authManager = AuthManager.shared
    @State private var isButtonEnabled: Bool = true
    @State private var lastClickedDate: Date = Date()
    @State private var audioPlayerKettei: AVAudioPlayer?
    @State private var isPresentingQuizBeginner: Bool = false
    @State private var isPresentingQuizIntermediate: Bool = false
    @State private var isPresentingQuizAdvanced: Bool = false
    @State private var isPresentingQuizNetwork: Bool = false
    @State private var isPresentingQuizSecurity: Bool = false
    @State private var isPresentingQuizDatabase: Bool = false
    @State private var isPresentingQuizGod: Bool = false
    @State private var isPresentingQuizIncorrectAnswer: Bool = false
    @State private var isSoundOn: Bool = true
    @ObservedObject var audioManager = AudioManager.shared
    @Environment(\.presentationMode) var presentationMode
    @Binding var isPresenting: Bool
    @State private var tutorialNum: Int = 0
    @State private var buttonRect: CGRect = .zero
    @State private var bubbleHeight: CGFloat = 0.0
    @State private var isIncorrectAnswersEmpty: Bool = true
    @StateObject var reward = Reward()
    @State private var showLoginModal: Bool = false
    @State private var isButtonClickable: Bool = false
    @State private var showAlert: Bool = false
    @State private var preFlag: Bool = false
    @ObservedObject var appState = AppState.shared
    @State private var isLoading: Bool = true

    private let lessonCards: [BokiStudyCardItem] = [
        BokiStudyCardItem(
            title: "会計理論",
            subtitle: "資産・負債・収益・純利益の理解",
            colors: BokiStudyPalette.mint
        ),
        BokiStudyCardItem(
            title: "帳簿管理",
            subtitle: "内部取引帳・在庫台帳・買掛金元帳",
            colors: BokiStudyPalette.cyan
        ),
        BokiStudyCardItem(
            title: "財務会計",
            subtitle: "固定負債・流動資産・決算整理",
            colors: BokiStudyPalette.lavender
        ),
        BokiStudyCardItem(
            title: "原価計算",
            subtitle: "直接原価計算・部門別原価・予算管理",
            colors: BokiStudyPalette.peach
        ),
        BokiStudyCardItem(
            title: "法人税務",
            subtitle: "租税公課・設立費用・貸倒引当金",
            colors: BokiStudyPalette.blush
        )
    ]

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _lastClickedDate = State(initialValue: Date())
    }

    private var hasPremiumAccess: Bool {
        appState.hasPremiumAccess
    }

    var body: some View {
        ZStack {
            BokiStudyBackground()

            VStack(spacing: 0) {
                BokiStudyHeader(title: "簿記1級") {
                    presentationMode.wrappedValue.dismiss()
                    audioManager.playCancelSound()
                }

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        BokiStudySectionHeader(
                            icon: "arrow.counterclockwise.circle.fill",
                            title: "不正解した問題を復習",
                            accent: Color(red: 0.93, green: 0.52, blue: 0.98)
                        )

                        Button(action: {
                            audioManager.playKetteiSound()
                            if !hasPremiumAccess {
                                preFlag = true
                            } else if !isIncorrectAnswersEmpty {
                                isPresentingQuizIncorrectAnswer = true
                            }
                        }) {
                            BokiStudyReviewCard(
                                title: "復習問題",
                                isLoading: isLoading,
                                isPremiumLocked: !hasPremiumAccess,
                                isAvailable: !isIncorrectAnswersEmpty,
                                size: .compact
                            )
                        }
                        .buttonStyle(.plain)
                        .fullScreenCover(isPresented: $isPresentingQuizIncorrectAnswer) {
                            QuizITStrategyIncorrectAnswerListView(isPresenting: $isPresentingQuizIncorrectAnswer)
                        }

                        BokiStudySectionHeader(
                            icon: "folder.fill",
                            title: "問題カテゴリを選択",
                            accent: Color(red: 0.15, green: 0.82, blue: 0.56)
                        )

                        Button(action: {
                            audioManager.playKetteiSound()
                            isPresentingQuizDatabase = true
                        }) {
                            BokiStudyCard(item: lessonCards[0], size: .compact)
                        }
                        .buttonStyle(.plain)
                        .background(GeometryReader { geometry in
                            Color.clear.preference(key: ViewPositionKey.self, value: [geometry.frame(in: .global)])
                        })
                        .fullScreenCover(isPresented: $isPresentingQuizDatabase) {
                            QuizSystemKikakuListView(isPresenting: $isPresentingQuizDatabase)
                        }

                        Button(action: {
                            audioManager.playKetteiSound()
                            isPresentingQuizAdvanced = true
                        }) {
                            BokiStudyCard(item: lessonCards[1], size: .compact)
                        }
                        .buttonStyle(.plain)
                        .fullScreenCover(isPresented: $isPresentingQuizAdvanced) {
                            QuizSystemKaihatuListView(isPresenting: $isPresentingQuizAdvanced)
                        }

                        Button(action: {
                            audioManager.playKetteiSound()
                            isPresentingQuizIntermediate = true
                        }) {
                            BokiStudyCard(item: lessonCards[2], size: .compact)
                        }
                        .buttonStyle(.plain)
                        .fullScreenCover(isPresented: $isPresentingQuizIntermediate) {
                            QuizSystemSekkeiListView(isPresenting: $isPresentingQuizIntermediate)
                        }

                        Button(action: {
                            audioManager.playKetteiSound()
                            isPresentingQuizGod = true
                        }) {
                            BokiStudyCard(item: lessonCards[3], size: .compact)
                        }
                        .buttonStyle(.plain)
                        .fullScreenCover(isPresented: $isPresentingQuizGod) {
                            QuizSystemUnyouHoshuListView(isPresenting: $isPresentingQuizGod)
                        }

                        Button(action: {
                            audioManager.playKetteiSound()
                            isPresentingQuizSecurity = true
                        }) {
                            BokiStudyCard(item: lessonCards[4], size: .compact)
                        }
                        .buttonStyle(.plain)
                        .fullScreenCover(isPresented: $isPresentingQuizSecurity) {
                            QuizSystemZeimuListView(isPresenting: $isPresentingQuizSecurity)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 208)
                }
            }
            .onPreferenceChange(ViewPositionKey.self) { positions in
                buttonRect = positions.first ?? .zero
            }

            VStack {
                Spacer()
                HStack {
                    BokiStudyBoostButton(isEnabled: reward.rewardLoaded) {
                        reward.ExAndMoReward()
                    }
                    .padding(.leading, 24)
                    .padding(.bottom, 28)

                    Spacer()
                }
            }
            .onChange(of: reward.rewardEarned) { rewardEarned in
                showAlert = rewardEarned
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("報酬獲得！"),
                    message: Text("1時間だけ獲得した経験値とコインが2倍"),
                    dismissButton: .default(Text("OK"), action: {
                        showAlert = false
                        reward.rewardEarned = false
                    })
                )
            }

            if showLoginModal {
                ZStack {
                    Color.black.opacity(0.7)
                        .edgesIgnoringSafeArea(.all)
                    RewardTimesModal(audioManager: audioManager, isPresented: $showLoginModal)
                }
            }

            if tutorialNum == 2 {
                BokiTutorialSpotlightOverlay(
                    highlightRect: buttonRect,
                    stepNumber: 3,
                    message: "問題カテゴリをタップ",
                    subtitle: "学習する問題カテゴリを選択しましょう"
                ) {
                    tutorialNum = 0
                    authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 0) { _ in
                    }
                }
            }
        }
        .onChange(of: isPresentingQuizBeginner) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizIncorrectAnswer) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizIntermediate) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizAdvanced) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizGod) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizNetwork) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizSecurity) { _ in
            refreshIncorrectAnswers()
        }
        .onChange(of: isPresentingQuizDatabase) { _ in
            refreshIncorrectAnswers()
        }
        .onTapGesture {
            if tutorialNum == 2 {
                audioManager.playSound()
                tutorialNum = 0
                authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 3) { _ in
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
        .onAppear {
            reward.LoadReward()
            refreshIncorrectAnswers()
            Task {
                await appState.refreshSubscriptionState()
                await MainActor.run {
                    isLoading = false
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                isButtonClickable = true
            }
            authManager.fetchUserInfo { (_, _, _, _, _, tutorialNum) in
                if let fetchedTutorialNum = tutorialNum {
                    self.tutorialNum = fetchedTutorialNum
                }
            }
            if let userId = authManager.currentUserId {
                authManager.fetchLastClickedDate(userId: userId) { date in
                    if let unwrappedDate = date {
                        lastClickedDate = unwrappedDate
                        let calendar = Calendar.current
                        if calendar.isDateInToday(unwrappedDate) {
                            isButtonEnabled = false
                        }
                    }
                }
            }
            isIntermediateQuizActive = authManager.level >= 10
            if let soundURL = Bundle.main.url(forResource: "soundKettei", withExtension: "mp3") {
                do {
                    audioPlayerKettei = try AVAudioPlayer(contentsOf: soundURL)
                } catch {
                    print("Failed to initialize audio player: \(error)")
                }
            }
            if audioManager.isMuted {
                audioPlayerKettei?.volume = 0
            } else {
                audioPlayerKettei?.volume = 1.0
            }
        }
        .fullScreenCover(isPresented: $preFlag) {
            PreView(audioManager: audioManager)
        }
        .navigationBarHidden(true)
        .navigationViewStyle(StackNavigationViewStyle())
    }

    func isIPad() -> Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    func refreshIncorrectAnswers() {
        guard let userId = authManager.currentUserId else { return }
        fetchNumberOfIncorrectAnswers(userId: userId) { _ in
        }
    }

    func fetchNumberOfIncorrectAnswers(userId: String, completion: @escaping (Int) -> Void) {
        let ref = Database.database().reference().child("IncorrectITStrategyAnswers").child(userId)
        ref.observeSingleEvent(of: .value) { snapshot in
            let count = snapshot.childrenCount
            completion(Int(count))
            self.isIncorrectAnswersEmpty = (count == 0)
        }
    }

    func isSmallDevice() -> Bool {
        UIScreen.main.bounds.width < 390
    }
}

#Preview {
    ITStoratagyManagerListView(isPresenting: .constant(false))
}
