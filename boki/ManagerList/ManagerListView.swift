//
//  ManagerListView.swift
//  boki
//
//  Created by Apple on 2024/03/09.
//  Redesigned with modern UI/UX
//

import SwiftUI
import AVFoundation
import Firebase

// ManagerListView専用のPreferenceKey
struct ManagerListPositionKey: PreferenceKey {
    static var defaultValue: CGRect = .zero
    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        value = nextValue()
    }
}

private enum BookkeepingReviewDestination: String, Identifiable {
    case review, topics
    var id: String { rawValue }
}

struct ManagerListView: View {
    // MARK: - Properties

    @ObservedObject private var appState = AppState.shared
    @ObservedObject private var learningTour = InitialLearningTour.shared
    @ObservedObject var authManager = AuthManager.shared
    @ObservedObject var audioManager = AudioManager.shared
    @Environment(\.presentationMode) var presentationMode
    let showsBackButton: Bool
    
    @State private var selection: BookkeepingLearningCourse = .grade3
    @AppStorage("learning.bookkeeping.course") private var savedCourse = BookkeepingLearningCourse.grade3.rawValue
    @State private var reviewDestination: BookkeepingReviewDestination?
    @State private var tutorialNum = 0
    @State private var buttonRect: CGRect = .zero
    @State private var showAlert = false

    // Reward
    @StateObject var reward = Reward()

    // Guerrilla
    @StateObject private var guerrillaManager = GuerrillaManager()
    @State private var isPresentingGuerrilla = false
    @State private var showGuerrillaButton: Bool = false
    private let guerrillaClickedKey = "guerrillaButtonClickedExpiresAt"
    
    // Animation
    @State private var rewardAnimating: Bool = false
    @EnvironmentObject private var connectivity: ConnectivityMonitor
    
    // MARK: - Init
    init(isPresenting _: Binding<Bool>, showsBackButton: Bool = true) {
        self.showsBackButton = showsBackButton
    }
    
    // MARK: - Body
    var body: some View {
        ZStack {
            // Background
            backgroundView

            VStack(spacing: 0) {
                navigationBar
                if !connectivity.isConnected { OfflineStatusBanner() }
                courseTabs
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                coursePages
            }

            if connectivity.isConnected && !AppState.isScreenshotMode {
                floatingRewardButton
            }

            if connectivity.isConnected && showGuerrillaButton {
                guerrillaBossButton
            }

            if tutorialNum == 2 && !learningTour.isActive && !buttonRect.isEmpty {
                tutorialOverlay
            }

            guerrillaNavigationLink
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if connectivity.isConnected && appState.shouldShowAds { BannerAdView() }
        }
        .interactiveSwipeBackEnabled(showsBackButton && !learningTour.isActive && tutorialNum == 0, onBack: { presentationMode.wrappedValue.dismiss() })
        .onAppear(perform: setupView)
        .onAppear(perform: restoreCourse)
        .onChange(of: connectivity.isConnected) { _ in setupView() }
        .onChange(of: savedCourse) { _ in restoreCourse() }
        .onChange(of: tutorialNum) { _ in selectGuidedCourseIfNeeded() }
        .onChange(of: learningTour.step) { _ in selectGuidedCourseIfNeeded() }
        .onChange(of: guerrillaManager.status) { _ in
            updateGuerrillaButtonVisibility()
        }
        .fullScreenCover(item: $reviewDestination) { destination in
            QuizIncorrectAnswerListView(
                isPresenting: Binding(get: { reviewDestination != nil }, set: { if !$0 { reviewDestination = nil } }),
                initialRoute: destination == .topics ? .topics : nil
            )
        }

        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("報酬獲得！"),
                message: Text("1時間だけ獲得した経験値とコインが2倍になります"),
                dismissButton: .default(Text("OK")) {
                    showAlert = false
                    reward.rewardEarned = false
                }
            )
        }
        .toolbar(.hidden, for: .navigationBar)
        .learningTourOverlay(step: .qualification, target: .qualification)
    }
    
    // MARK: - Background View
    private var backgroundView: some View {
        LearningModeGlassBackground()
    }
    
    private var navigationBar: some View {
        HStack {
            if showsBackButton {
                Button(action: {
                    generateHapticFeedback()
                    audioManager.playCancelSound()
                    presentationMode.wrappedValue.dismiss()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                        Text("戻る")
                            .font(.system(size: 16, weight: .medium))
                    }
                    .foregroundColor(Color(hex: "11998e"))
                }
                .buttonStyle(PlainButtonStyle())
            } else {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    Text("戻る")
                }
                .opacity(0)
            }
            
            Spacer()
            
            Text(selection.title)
                .font(.system(size: 17, weight: .bold))
                .multilineTextAlignment(.center)
                .accessibilityIdentifier("learning.course.title")
                .foregroundColor(.primary)
            
            Spacer()
            
            // バランス用
            HStack(spacing: 6) {
                Image(systemName: "chevron.left")
                Text("戻る")
            }
            .opacity(0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
    }
    
    private var courseTabs: some View {
        BookkeepingCourseTabs(selection: selection, onSelect: selectCourse)
            .onPreferenceChange(ManagerListPositionKey.self) { buttonRect = $0 }
    }

    private var coursePages: some View {
        TabView(selection: Binding(
            get: { selection },
            set: { if $0 != selection { selectCourse($0) } }
        )) {
            ForEach(pageCourses) { course in
                BookkeepingLearningView(
                    course: course,
                    onOpenReview: { openReview(topics: false) },
                    onOpenWeakness: { openReview(topics: true) },
                    tutorialStep: $tutorialNum,
                    isActive: selection == course && reviewDestination == nil
                )
                .tag(course)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
    }

    private var pageCourses: [BookkeepingLearningCourse] {
        learningTour.isActive || tutorialNum == 2 || tutorialNum == 3
            ? [.grade3] : BookkeepingLearningCourse.allCases
    }

    private func selectCourse(_ course: BookkeepingLearningCourse) {
        guard !learningTour.isActive && tutorialNum != 2 && tutorialNum != 3 || course == .grade3 else { return }
        generateHapticFeedback()
        audioManager.playSound()
        selection = course
        if !learningTour.isActive && tutorialNum == 0 { savedCourse = course.rawValue }
        if course == .grade3 { learningTour.advance(from: .qualification) }
    }

    private func selectGuidedCourseIfNeeded() {
        if learningTour.isActive || tutorialNum == 2 || tutorialNum == 3 { selection = .grade3 }
    }

    private func restoreCourse() {
        selection = learningTour.isActive || tutorialNum == 2 || tutorialNum == 3
            ? .grade3 : BookkeepingLearningCourse(rawValue: savedCourse) ?? .grade3
    }

    private func openReview(topics: Bool) {
        generateHapticFeedback()
        audioManager.playSound()
        reviewDestination = topics ? .topics : .review
    }

    // MARK: - Floating Reward Button
    private var floatingRewardButton: some View {
        VStack {
            Spacer()
            HStack {
                rewardButton
                    .padding(.leading, 20)
                    .padding(.bottom, 30)
                Spacer()
            }
        }
    }
    
    private var rewardButton: some View {
        Button(action: {
            generateHapticFeedback()
            reward.ExAndMoReward()
        }) {
            ZStack {
                // Outer glow
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color(hex: "ffd700").opacity(0.4),
                                Color(hex: "ffd700").opacity(0)
                            ],
                            center: .center,
                            startRadius: 30,
                            endRadius: 60
                        )
                    )
                    .frame(width: 120, height: 120)
                    .scaleEffect(rewardAnimating ? 1.2 : 1.0)
                    .opacity(reward.rewardLoaded ? 1 : 0)
                
                // Main button
                ZStack {
                    Circle()
                        .fill(
                            reward.rewardLoaded ?
                            LinearGradient(
                                colors: [Color(hex: "ffd700"), Color(hex: "ff8c00")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ) :
                            LinearGradient(
                                colors: [Color.gray.opacity(0.5), Color.gray.opacity(0.3)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 90, height: 90)
                        .shadow(color: reward.rewardLoaded ? Color(hex: "ffd700").opacity(0.5) : .clear, radius: 10)
                    
                    VStack(spacing: 2) {
                        Text("動画視聴で")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text("経験値とコインが")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white.opacity(0.9))
                        Text("2倍に")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
            }
        }
        .frame(height: 90)
        .buttonStyle(PlainButtonStyle())
        .disabled(!reward.rewardLoaded)
        .onChange(of: reward.rewardEarned) { earned in
            showAlert = earned
        }
        .onAppear {
            if reward.rewardLoaded {
                withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                    rewardAnimating = true
                }
            }
        }
        .onChange(of: reward.rewardLoaded) { loaded in
            if loaded {
                withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                    rewardAnimating = true
                }
            }
        }
    }
    
    // MARK: - Guerrilla Boss Button
    private var guerrillaBossButton: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button(action: {
                    generateHapticFeedback()
                    audioManager.playSound()
                    UserDefaults.standard.set(guerrillaManager.expiresAt, forKey: guerrillaClickedKey)
                    isPresentingGuerrilla = true
                }) {
                    Image("ゲリラボスボタン")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 160)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: .orange.opacity(0.6), radius: 10, y: 4)
                }
                .padding(.trailing, 20)
                .padding(.bottom, 30)
            }
        }
    }

    // MARK: - Tutorial Overlay
    @State private var tutorialPulse: Bool = false

    private var tutorialOverlay: some View {
        TutorialSpotlight(
            spotlight: buttonRect,
            cornerRadius: 24,
            step: 2,
            icon: "hand.tap.fill",
            title: "「日商簿記3級」をタップ",
            message: "まずは仕訳・帳簿・決算の基礎を学びましょう",
            accent: [Color(hex: "11998e"), Color(hex: "38ef7d")],
            placement: .below,
            onSkip: {
                generateHapticFeedback()
                tutorialNum = 0
                authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 0) { _ in }
            },
            onAdvance: {
                audioManager.playSound()
                tutorialNum = 3
                authManager.updateTutorialNum(userId: authManager.currentUserId ?? "", tutorialNum: 3) { _ in
                    DispatchQueue.main.async { selection = .grade3 }
                }
            }
        )
    }
    
    private var guerrillaNavigationLink: some View {
        NavigationLink(
            destination: GuerrillaLobbyView(authManager: authManager, audioManager: audioManager, isPresenting: $isPresentingGuerrilla).navigationBarBackButtonHidden(true),
            isActive: $isPresentingGuerrilla
        ) { EmptyView() }
        .hidden()
        .frame(width: 0, height: 0)
    }

    // MARK: - Guerrilla Button Visibility
    private func updateGuerrillaButtonVisibility() {
        guard guerrillaManager.status == "active" else {
            showGuerrillaButton = false
            UserDefaults.standard.removeObject(forKey: guerrillaClickedKey)
            return
        }

        let clickedExpiresAt = UserDefaults.standard.double(forKey: guerrillaClickedKey)
        if clickedExpiresAt > 0 && clickedExpiresAt == guerrillaManager.expiresAt {
            showGuerrillaButton = true
            return
        }

        // 30% random chance
        showGuerrillaButton = Int.random(in: 1...10) <= 3
    }

    // MARK: - Setup
    private func setupView() {
        guard connectivity.isConnected else {
            showGuerrillaButton = false
            return
        }

        reward.LoadReward()
        guerrillaManager.observeActiveGuerrilla()

        authManager.fetchUserInfo { _, _, _, _, _, tutorial in
            if let tutorial = tutorial {
                tutorialNum = tutorial
            }
        }
        
    }
}


final class LearningModeAccuracyStore: ObservableObject {
    @Published private var data: [String: QuizData] = [:]
    @Published private var loadedUserID: String?
    @Published private var isLoading = true
    @Published private var loadFailed = false

    func count(for level: QuizLevel, userID: String?) -> LearningCount {
        guard loadedUserID == userID, let record = data[level.description] else {
            return LearningCount()
        }
        return LearningCount(answers: record.answer, correct: record.correct)
    }

    func status(userID: String?, isConnected: Bool) -> String? {
        guard loadedUserID != nil, loadedUserID == userID else {
            if !isConnected { return "オフライン" }
            if userID == nil { return "記録を準備中" }
            if loadFailed { return "取得できませんでした" }
            return isLoading ? "読み込み中" : nil
        }
        return nil
    }

    func showsPreviousAccuracy(userID: String?, isConnected: Bool) -> Bool {
        loadedUserID != nil && loadedUserID == userID && (!isConnected || loadFailed)
    }

    @MainActor
    func refresh(userID: String?, isConnected: Bool, isShowingQuiz: Bool) async {
        if loadedUserID != userID {
            data = [:]
            loadedUserID = nil
            loadFailed = false
        }
        guard !isShowingQuiz, isConnected, let userID, !userID.isEmpty else {
            isLoading = false
            return
        }
        isLoading = true
        loadFailed = false
        defer { if !Task.isCancelled { isLoading = false } }
        do {
            let records = try await RateManager.shared.fetchAccuracyData(userId: userID)
            guard !Task.isCancelled else { return }
            data = records
            loadedUserID = userID
        } catch {
            guard !Task.isCancelled else { return }
            loadFailed = true
        }
    }
}

struct LearningModeGlassBackground: View {
    var body: some View {
        ZStack {
            Color(uiColor: .systemGroupedBackground)
            LinearGradient(
                colors: [Color(hex: "b9e9e1").opacity(0.4), Color(hex: "d4d9fa").opacity(0.3), Color(hex: "f5d8e7").opacity(0.35)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            GeometryReader { geometry in
                Circle()
                    .fill(Color(hex: "38c9ae").opacity(0.2))
                    .frame(width: 300, height: 300)
                    .blur(radius: 40)
                    .offset(x: -100, y: -50)
                Circle()
                    .fill(Color(hex: "667eea").opacity(0.22))
                    .frame(width: 250, height: 250)
                    .blur(radius: 40)
                    .offset(x: geometry.size.width - 100, y: geometry.size.height - 200)
            }
        }
        .ignoresSafeArea()
    }
}

/// Shared card material used by the learning list and analysis dashboard.
private struct LearningModeGlassSurface: ViewModifier {
    let gradient: LinearGradient
    let cornerRadius: CGFloat
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(reduceTransparency
                          ? AnyShapeStyle(Color(uiColor: .secondarySystemGroupedBackground))
                          : AnyShapeStyle(Material.ultraThin))
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(gradient.opacity(colorScheme == .dark ? 0.1 : 0.12))
                    }
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [.white.opacity(colorScheme == .dark ? 0.4 : 0.9), .white.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            }
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(color: .black.opacity(0.07), radius: 12, x: 0, y: 6)
    }
}

extension View {
    func learningModeGlassSurface(gradient: LinearGradient, cornerRadius: CGFloat = 22) -> some View {
        modifier(LearningModeGlassSurface(gradient: gradient, cornerRadius: cornerRadius))
    }
}

struct LearningModeGlassCard: View {
    let title: String
    let subtitle: String
    let count: LearningCount
    var status: String? = nil
    var accuracyTitle = "正答率"
    var showsPreviousAccuracy = false
    var icon: String? = nil
    var badge: String? = nil
    var isCompact = false
    let gradient: LinearGradient

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme

    private var accuracyText: String {
        if let status { return status }
        guard let rate = count.rate else { return "未回答" }
        return String(format: "%.0f%%", rate * 100)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: isCompact ? 8 : 16) {
            HStack(spacing: isCompact ? 10 : 12) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: isCompact ? 17 : 20, weight: .semibold))
                        .foregroundStyle(.primary)
                        .frame(width: isCompact ? 34 : 44, height: isCompact ? 34 : 44)
                        .background(gradient.opacity(0.14), in: Circle())
                }
                VStack(alignment: .leading, spacing: isCompact ? 3 : 5) {
                    Text(title)
                        .font(.system(size: isCompact ? 17 : 18, weight: .bold))
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(subtitle)
                        .font(.system(size: isCompact ? 11 : 12, weight: .medium))
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
                if isCompact {
                    HStack(spacing: 6) {
                        cardBadge
                        cardChevron
                    }
                } else {
                    VStack(alignment: .trailing, spacing: 6) {
                        cardBadge
                        cardChevron
                    }
                }
            }

            if isCompact {
                HStack(spacing: 8) {
                    accuracyLabel.fixedSize()
                    accuracyGauge
                    accuracyValue.fixedSize()
                }
            } else {
                VStack(spacing: 7) {
                    HStack(alignment: .firstTextBaseline) {
                        accuracyLabel
                        Spacer(minLength: 8)
                        accuracyValue
                    }
                    accuracyGauge
                }
            }
        }
        .padding(.horizontal, isCompact ? 16 : 20)
        .padding(.vertical, isCompact ? 12 : 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .learningModeGlassSurface(gradient: gradient)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title)、\(subtitle)" + (badge.map { "、\($0)" } ?? ""))
        .accessibilityValue("\(accuracyTitle)\(showsPreviousAccuracy ? "（前回）" : "")、\(accuracyText)" + (status == nil && count.answers > 0 ? "、\(count.answers)問回答、\(count.correct)問正解" : ""))
    }

    @ViewBuilder
    private var cardBadge: some View {
        if let badge {
            Text(badge)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.primary)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(gradient.opacity(0.14), in: Capsule())
        }
    }

    private var cardChevron: some View {
        Image(systemName: "chevron.right")
            .font(.system(size: 12, weight: .bold))
            .foregroundStyle(.secondary)
            .frame(width: isCompact ? 26 : 30, height: isCompact ? 26 : 30)
            .background(.white.opacity(colorScheme == .dark ? 0.08 : 0.5), in: Circle())
    }

    private var accuracyLabel: some View {
        Text(accuracyTitle + (showsPreviousAccuracy ? "（前回）" : ""))
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(.secondary)
    }

    private var accuracyValue: some View {
        Text(accuracyText)
            .font(.system(size: isCompact ? 13 : 14, weight: .bold, design: .rounded))
            .monospacedDigit()
            .foregroundStyle(.primary)
    }

    private var accuracyGauge: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule().fill(.primary.opacity(0.08))
                Capsule()
                    .fill(gradient)
                    .frame(width: geometry.size.width * CGFloat(status == nil ? count.rate ?? 0 : 0))
            }
            .clipShape(Capsule())
        }
        .frame(height: isCompact ? 5 : 7)
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.35), value: count.rate)
    }
}

// MARK: - Preview
#Preview {
    NavigationView {
        ManagerListView(isPresenting: .constant(false))
    }
    .environmentObject(ConnectivityMonitor.shared)
}

#Preview("学習モード・正答率ゲージ") {
    ScrollView {
        VStack(spacing: 16) {
            LearningModeGlassCard(title: "日商簿記3級", subtitle: "仕訳・帳簿・決算の基礎", count: LearningCount(answers: 100, correct: 72), gradient: QuizColors.itPassport)
            LearningModeGlassCard(title: "日商簿記2級", subtitle: "商業簿記と工業簿記・原価計算", count: LearningCount(answers: 10, correct: 0), gradient: QuizColors.basicInfo)
            LearningModeGlassCard(title: "目的別トレーニング", subtitle: "仕訳・帳簿・決算・原価計算を集中演習", count: LearningCount(), gradient: QuizColors.appliedInfo)
        }
        .padding(20)
    }
    .background(QuizColors.background)
}
