//
//  ManagerListView.swift
//  it
//
//  Created by Apple on 2024/03/09.
//

import SwiftUI
import AVFoundation
import Firebase

//struct TopTabView: View {
//    let list: [String]
//    @Binding var selectedTab: Int
//
//    var body: some View {
//        
//        HStack(spacing: 0) {
//            ForEach(0 ..< list.count, id: \.self) { row in
//                Button(action: {
//                    withAnimation {
//                        selectedTab = row
//                    }
//                }, label: {
//                    VStack(spacing: 0) {
//                        HStack {
//                            Text(list[row])
//                                .font(Font.system(size: 18, weight: .semibold))
//                                .foregroundColor(Color("fontGray"))
//                        }
//                        .frame(
//                            width: (UIScreen.main.bounds.width / CGFloat(list.count)),
//                            height: 48 - 3
//                        )
//                        Rectangle()
//                            .fill(selectedTab == row ? Color("loading") : Color.clear)
//                            .frame(height: 3)
//                    }
//                    .fixedSize()
//                })
//            }
//        }
//        .frame(height: 48)
//        .background(Color.white)
//        .compositingGroup()
//        .shadow(color: .primary.opacity(0.2), radius: 3, x: 4, y: 4)
//    }
//}


struct ManagerListView: View {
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
    @State private var isPresentingITView: Bool = false
    @State private var isPresentingInfoView: Bool = false
    @State private var isPresentingAppliedView: Bool = false
    @State private var isPresentingESView: Bool = false
    @State private var isPresentingSystemArchitectView: Bool = false
    @State private var isSoundOn: Bool = true
    @ObservedObject var audioManager = AudioManager.shared
    @Environment(\.presentationMode) var presentationMode
    @Binding var isPresenting: Bool
    private let initialTutorialNum: Int
    @State private var tutorialNum: Int = 0
    @State private var buttonRect: CGRect = .zero
    @State private var bubbleHeight: CGFloat = 0.0
    @State private var isIncorrectAnswersEmpty: Bool = true
    @StateObject var reward = Reward()
    @State private var showLoginModal: Bool = false
    @State private var isButtonClickable: Bool = false
    @State private var showAlert: Bool = false
    
    init(isPresenting: Binding<Bool>, initialTutorialNum: Int = 0) {
        _isPresenting = isPresenting
        self.initialTutorialNum = initialTutorialNum
        _tutorialNum = State(initialValue: initialTutorialNum)
        _lastClickedDate = State(initialValue: Date())
    }

    private let courseCards: [BokiStudyCardItem] = [
        BokiStudyCardItem(
            title: "簿記4級",
            subtitle: "仕訳と勘定科目の基礎",
            colors: BokiStudyPalette.mint
        ),
        BokiStudyCardItem(
            title: "簿記3級",
            subtitle: "商品売買・帳簿・決算整理",
            colors: BokiStudyPalette.cyan
        ),
        BokiStudyCardItem(
            title: "簿記2級",
            subtitle: "商業簿記と工業簿記の応用",
            colors: BokiStudyPalette.peach
        ),
        BokiStudyCardItem(
            title: "簿記1級",
            subtitle: "原価計算と高度な会計論点",
            colors: BokiStudyPalette.lavender
        )
    ]

    var body: some View {
        ZStack {
            BokiStudyBackground()

            VStack(spacing: 0) {
                BokiStudyHeader(title: "学習モード") {
                    presentationMode.wrappedValue.dismiss()
                    audioManager.playCancelSound()
                }

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        BokiStudyIntroText(text: "学習する級を選択してください")

                        Button(action: {
                            audioManager.playSound()
                            if tutorialNum == 2 {
                                tutorialNum = 3
                                authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 3) { _ in
                                }
                            }
                            isPresentingITView = true
                        }) {
                            BokiStudyCard(item: courseCards[0], size: .compact)
                        }
                        .buttonStyle(.plain)
                        .background(GeometryReader { geometry in
                            Color.clear.preference(key: ViewPositionKey.self, value: [geometry.frame(in: .global)])
                        })

                        Button(action: {
                            audioManager.playSound()
                            isPresentingInfoView = true
                        }) {
                            BokiStudyCard(item: courseCards[1], size: .compact)
                        }
                        .buttonStyle(.plain)

                        Button(action: {
                            audioManager.playSound()
                            isPresentingAppliedView = true
                        }) {
                            BokiStudyCard(item: courseCards[2], size: .compact)
                        }
                        .buttonStyle(.plain)

                        Button(action: {
                            audioManager.playSound()
                            isPresentingSystemArchitectView = true
                        }) {
                            BokiStudyCard(item: courseCards[3], size: .compact)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 208)
                }
            }
            .onPreferenceChange(ViewPositionKey.self) { positions in
                self.buttonRect = positions.first ?? .zero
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

            Group {
                NavigationLink("", destination: ITManagerListView(isPresenting: $isPresentingITView, initialTutorialNum: tutorialNum == 2 ? 3 : tutorialNum).navigationBarBackButtonHidden(true), isActive: $isPresentingITView)
                NavigationLink("", destination: InfoManagerListView(isPresenting: $isPresentingInfoView).navigationBarBackButtonHidden(true), isActive: $isPresentingInfoView)
                NavigationLink("", destination: AppliedManagerListView(isPresenting: $isPresentingAppliedView).navigationBarBackButtonHidden(true), isActive: $isPresentingAppliedView)
                NavigationLink("", destination: ITStoratagyManagerListView(isPresenting: $isPresentingSystemArchitectView).navigationBarBackButtonHidden(true), isActive: $isPresentingSystemArchitectView)
                NavigationLink("", destination: ESManagerListView(isPresenting: $isPresentingESView).navigationBarBackButtonHidden(true), isActive: $isPresentingESView)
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
                    stepNumber: 2,
                    message: "「簿記4級」をタップ",
                    subtitle: "学習したい級を選択しましょう"
                ) {
                    tutorialNum = 0
                    authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 0) { _ in
                    }
                }
            }
        }
            .frame(maxWidth:.infinity,maxHeight: .infinity)
            .background(Color.clear)
            .onAppear {
                reward.LoadReward()
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { // 1秒後に
                    self.isButtonClickable = true // ボタンをクリック可能に設定
                }
                authManager.fetchUserInfo { (name, avatar, money, hp, attack, tutorialNum) in
                    if let fetchedTutorialNum = tutorialNum {
                        self.tutorialNum = max(fetchedTutorialNum, self.initialTutorialNum)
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
                        } else {
                            print("lastClickedDate is nil")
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
            .navigationBarHidden(true)
        .navigationViewStyle(StackNavigationViewStyle())
        }
    func isIPad() -> Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
    
    func fetchNumberOfIncorrectAnswers(userId: String, completion: @escaping (Int) -> Void) {
    let ref = Database.database().reference().child("IncorrectAnswers").child(userId)
    ref.observeSingleEvent(of: .value) { snapshot in
        
    let count = snapshot.childrenCount // 子ノードの数を取得
    completion(Int(count))
        print("count:\(count)")
        self.isIncorrectAnswersEmpty = (count == 0)
    }
    }
    func isSmallDevice() -> Bool {
        return UIScreen.main.bounds.width < 390
    }
    }

#Preview {
//    ManagerListView(isPresenting: .constant(false))
    TopView()
}
