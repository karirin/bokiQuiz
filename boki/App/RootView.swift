//
//  RootView.swift
//  it
//
//  Created by hashimo ryoya on 2023/09/17.
//

import SwiftUI
import StoreKit
import Network

final class ConnectivityMonitor: ObservableObject {
    static let shared = ConnectivityMonitor()

    @Published private(set) var isConnected = true

    private let monitor = NWPathMonitor()
    private let monitorQueue = DispatchQueue(label: "itquiz.connectivity-monitor")

    private init() {
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-ForceOfflineMode") {
            isConnected = false
            return
        }
#endif

        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                self?.isConnected = path.status == .satisfied
            }
        }
        monitor.start(queue: monitorQueue)
    }

    deinit {
        monitor.cancel()
    }
}

struct OfflineStatusBanner: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "wifi.slash")
                .font(.system(size: 15, weight: .semibold))

            VStack(alignment: .leading, spacing: 2) {
                Text("オフラインモード")
                    .font(.system(size: 14, weight: .bold))
                Text("通常の問題演習を利用できます")
                    .font(.system(size: 11, weight: .medium))
            }

            Spacer()
        }
        .foregroundColor(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.orange)
        .accessibilityElement(children: .combine)
    }
}

struct OfflineUnavailableView: View {
    let featureName: String

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "wifi.slash")
                .font(.system(size: 44, weight: .medium))
                .foregroundColor(.orange)

            Text("\(featureName)は通信が必要です")
                .font(.system(size: 18, weight: .bold))

            Text("インターネットに接続すると自動的に利用できるようになります。")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("Color2"))
    }
}

struct OfflineFeatureNotice: View {
    let featureName: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "wifi.slash")
                .foregroundColor(.orange)
            Text("\(featureName)はインターネット接続が必要です")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.primary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
        .padding(.horizontal, 20)
        .accessibilityElement(children: .combine)
    }
}

private enum SocialFeaturesUpdateAnnouncement {
    static let campaign = "social-features-2026-08-v2"
    static let lastSeenCampaignKey = "lastSeenSocialFeaturesUpdateCampaign"
}

private struct SocialFeaturesUpdateView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            updateHeader

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    hero

                    VStack(alignment: .leading, spacing: 12) {
                        Text("このアップデートでできること")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.primary)

                        featureRow(
                            icon: "trophy.fill",
                            color: Color(hex: "f59e0b"),
                            title: "週間リーグ",
                            message: "仲間と毎週の順位を競い、上位リーグへの昇格を目指そう"
                        )
                        featureRow(
                            icon: "person.2.fill",
                            color: Color(hex: "ec4899"),
                            title: "フレンド",
                            message: "あいさつや応援、助っ人機能で友だちとつながろう"
                        )
                        featureRow(
                            icon: "shield.fill",
                            color: Color(hex: "10b981"),
                            title: "ギルド",
                            message: "仲間とギルドを作り、ミッションやギルドボスに挑戦しよう"
                        )
                    }

                    Label("ホーム画面のボタンから、すぐに始められます", systemImage: "hand.tap.fill")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 22)
            }

            Button {
                dismiss()
            } label: {
                HStack(spacing: 8) {
                    Text("新機能を見てみる")
                    Image(systemName: "arrow.right")
                }
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(
                    LinearGradient(
                        colors: [Color(hex: "6366f1"), Color(hex: "8b5cf6")],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .shadow(color: Color(hex: "6366f1").opacity(0.28), radius: 12, y: 6)
            }
            .buttonStyle(.plain)
            .accessibilityHint("お知らせを閉じてホーム画面を表示します")
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 10)
        }
        .background(
            LinearGradient(
                colors: [Color(hex: "f5f7ff"), Color(.systemGroupedBackground)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }

    private var updateHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("UPDATE")
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                    .tracking(1.6)
                    .foregroundColor(Color(hex: "6366f1"))
                Text("アップデート情報")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.primary)
            }

            Spacer()

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.secondary)
                    .frame(width: 36, height: 36)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("閉じる")
        }
        .padding(.horizontal, 20)
        .padding(.top, 14)
        .padding(.bottom, 8)
    }

    private var hero: some View {
        VStack(spacing: 14) {
            VStack(spacing: 6) {
                HStack(spacing: 6) {
                    Image(systemName: "sparkles")
                    Text("NEW FEATURES")
                }
                .font(.system(size: 11, weight: .heavy, design: .rounded))
                .foregroundColor(Color(hex: "6366f1"))
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color(hex: "6366f1").opacity(0.10))
                .clipShape(Capsule())

                Text("仲間と遊べる機能が\nもっと楽しくなりました")
                    .font(.system(size: 25, weight: .heavy, design: .rounded))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.primary)

                Text("競う・つながる・一緒に挑む")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.secondary)
            }

            ZStack(alignment: .bottom) {
                Image("SocialUpdateHomePreview")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 238)
                    .clipped()

                LinearGradient(
                    colors: [.clear, Color.black.opacity(0.42)],
                    startPoint: .center,
                    endPoint: .bottom
                )

                HStack(spacing: 8) {
                    Image(systemName: "house.fill")
                    Text("新しいホーム画面をチェック")
                }
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.white)
                .padding(.bottom, 14)
            }
            .frame(height: 238)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [Color.white.opacity(0.9), Color(hex: "6366f1").opacity(0.25)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.5
                    )
            }
            .shadow(color: Color(hex: "6366f1").opacity(0.16), radius: 18, y: 8)
        }
        .frame(maxWidth: .infinity)
    }

    private func featureRow(icon: String, color: Color, title: String, message: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(color.gradient)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.primary)
                Text(message)
                    .font(.system(size: 12.5, weight: .medium))
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(color.opacity(0.18), lineWidth: 1)
        }
        .accessibilityElement(children: .combine)
    }
}

struct RootView: View {
    @ObservedObject var authManager: AuthManager
    @State static private var showExperienceModalPreview = false
    @State var isActive = false
    @State private var isUserExists: Bool? = nil
    @State private var isDataReady = false
    @State private var partyPreview: [String] = []
    @Environment(\.requestReview) var requestReview
    @Environment(\.scenePhase) var scenePhase
    let viewModel = PositionViewModel.shared
    @State private var isShowingSocialFeaturesUpdateSheet = false
    @State private var hasScheduledSocialFeaturesUpdateSheet = false
    @State private var isShowingOtherAppsSheet = false
    @State private var hasScheduledOtherAppsSheet = false
    @AppStorage(SocialFeaturesUpdateAnnouncement.lastSeenCampaignKey)
    private var lastSeenSocialFeaturesUpdateCampaign = ""
    @AppStorage(OtherAppsPromotionPreference.isSuppressedKey)
    private var isOtherAppsPromotionSuppressed = false
    @AppStorage("hasCompletedFirstLaunch")
    private var hasCompletedFirstLaunch = false
    @State private var isFirstLaunchSession = false
    @State private var isStartingInitialLoad = false
    @EnvironmentObject private var connectivity: ConnectivityMonitor

    private static let defaultPartyPreview = ["ネッキー", "ピョン吉", "うっさん", "ライム"]
    private static let startupTimeout: TimeInterval = 8

    var body: some View {
        Group {
            if !isActive {
                SplashScreenView(party: partyPreview)
            } else {
                TopView()
            }
        }
        .sheet(isPresented: $isShowingOtherAppsSheet) {
            OtherAppsPromotionView()
                .presentationDetents([.large,
                                      .fraction(isSmallDevice() ? 0.95 : isiPhone12Or13() ? 0.7 : 0.7)
                ])
        }
        .sheet(isPresented: $isShowingSocialFeaturesUpdateSheet) {
            SocialFeaturesUpdateView()
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
        .onAppear {
#if DEBUG
            if ProcessInfo.processInfo.arguments.contains("-ShowSocialFeaturesUpdatePreview") {
                isDataReady = true
                isActive = true
                DispatchQueue.main.async {
                    isShowingSocialFeaturesUpdateSheet = true
                }
                return
            }
#endif
            // チュートリアルの状態に関係なく、アプリ自体の初回起動を判定する。
            // 初回起動中にチュートリアルを完了しても、このセッションでは更新情報を表示しない。
            isFirstLaunchSession = !hasCompletedFirstLaunch
            beginInitialLoad()
        }
        .onChange(of: connectivity.isConnected) { isConnected in
            if !isConnected {
                isShowingOtherAppsSheet = false
                hasScheduledOtherAppsSheet = false
                if !isDataReady {
                    completeInitialLoadWithDefaults()
                }
            } else if !isDataReady {
                beginInitialLoad()
            }
        }
    }

    private func beginInitialLoad() {
        guard !isDataReady, !isStartingInitialLoad else { return }
        guard connectivity.isConnected else {
            completeInitialLoadWithDefaults()
            return
        }

        isStartingInitialLoad = true
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.startupTimeout) {
            guard !isDataReady else { return }
            print("Initial loading timed out. Continuing with cached/default data.")
            completeInitialLoadWithDefaults()
        }

        guard authManager.currentUserId == nil else {
            loadPartyPreviewAndUserStatus()
            return
        }

        authManager.anonymousSignIn {
            DispatchQueue.main.async {
                self.loadPartyPreviewAndUserStatus()
            }
        }
    }

    /// 起動時のアバターおよびユーザー存在チェックをまとめて行い、両方完了したら isDataReady を立てる
    private func loadPartyPreviewAndUserStatus() {
        guard !isDataReady else { return }
        guard connectivity.isConnected, let userId = authManager.currentUserId else {
            completeInitialLoadWithDefaults()
            return
        }

        let group = DispatchGroup()

        group.enter()
        authManager.checkIfUserIdExists(userId: userId) { exists in
            DispatchQueue.main.async {
                self.isUserExists = exists
                group.leave()
            }
        }

        group.enter()
        authManager.fetchAvatars {
            DispatchQueue.main.async {
                self.partyPreview = selectPartyPreview(from: authManager.avatars)
                group.leave()
            }
        }

        group.notify(queue: .main) {
            guard !self.isDataReady else { return }
            self.isStartingInitialLoad = false
            self.isDataReady = true
            scheduleOtherAppsSheetIfEligible()
            tryActivate()
        }
    }

    private func completeInitialLoadWithDefaults() {
        guard !isDataReady else { return }
        isStartingInitialLoad = false
        isUserExists = false
        if partyPreview.isEmpty {
            partyPreview = Self.defaultPartyPreview
        }
        isDataReady = true
        tryActivate()
    }

    /// 所持おともから任意に最大5体を選ぶ（起動ごとに顔ぶれが変わる）。
    /// 演出が成立するよう、所持数が少ない場合は既定のおともで4体まで補完する
    private func selectPartyPreview(from avatars: [Avatar]) -> [String] {
        var seenNames = Set<String>()
        var picked = avatars
            .filter { seenNames.insert($0.name).inserted }
            .shuffled()
            .prefix(5)
            .map { $0.name }

        for fallbackName in Self.defaultPartyPreview.shuffled() where picked.count < 4 {
            guard seenNames.insert(fallbackName).inserted else { continue }
            picked.append(fallbackName)
        }

        return picked
    }

    /// 起動時データの読み込みが完了したら、待ち時間を設けずスプラッシュを終了する
    private func tryActivate() {
        guard isDataReady, !isActive else { return }
        withAnimation {
            self.isActive = true
        }
        if !hasCompletedFirstLaunch {
            hasCompletedFirstLaunch = true
        }
        if !scheduleSocialFeaturesUpdateSheetIfEligible() {
            scheduleOtherAppsSheetIfEligible()
        }
    }

    /// 初回起動では表示せず、チュートリアル完了済みユーザーにキャンペーンごとに1回だけ表示する。
    @discardableResult
    private func scheduleSocialFeaturesUpdateSheetIfEligible() -> Bool {
        guard isActive,
              connectivity.isConnected,
              isUserExists == true,
              !isFirstLaunchSession,
              UserDefaults.standard.bool(forKey: "hasSeenTutorial"),
              lastSeenSocialFeaturesUpdateCampaign != SocialFeaturesUpdateAnnouncement.campaign,
              !hasScheduledSocialFeaturesUpdateSheet else { return false }

        hasScheduledSocialFeaturesUpdateSheet = true
        authManager.shouldShowLoginBonus { shouldShow in
            let delay = shouldShow ? 10.0 : 1.0
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                guard !isFirstLaunchSession,
                      connectivity.isConnected,
                      isUserExists == true,
                      !isShowingOtherAppsSheet else { return }

                lastSeenSocialFeaturesUpdateCampaign = SocialFeaturesUpdateAnnouncement.campaign
                isShowingSocialFeaturesUpdateSheet = true
            }
        }
        return true
    }

    private func scheduleOtherAppsSheetIfEligible() {
        guard isActive,
              connectivity.isConnected,
              isUserExists == true,
              !isFirstLaunchSession,
              UserDefaults.standard.bool(forKey: "hasSeenTutorial"),
              !isOtherAppsPromotionSuppressed,
              !hasScheduledOtherAppsSheet else { return }

        hasScheduledOtherAppsSheet = true
        checkLoginBonusThenShowOtherApps()
    }
    
    /// ログインボーナスが必要か確認し、不要ならOtherAppsを表示
    /// 必要ならログインボーナス終了後に表示されるよう遅延させる
    private func checkLoginBonusThenShowOtherApps() {
        authManager.shouldShowLoginBonus { shouldShow in
            if shouldShow {
                // ログインボーナスが表示される → 3秒後に表示（ボーナス画面が閉じる頃）
                DispatchQueue.main.asyncAfter(deadline: .now() + 10.0) {
                    if connectivity.isConnected, isUserExists == true {
                        isShowingOtherAppsSheet = true
                    }
                }
            } else {
                // ログインボーナスなし → すぐ表示
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    if connectivity.isConnected, isUserExists == true {
                        isShowingOtherAppsSheet = true
                    }
                }
            }
        }
    }
    
    func isiPhone12Or13() -> Bool {
        let screenSize = UIScreen.main.bounds.size
        let width = min(screenSize.width, screenSize.height)
        let height = max(screenSize.width, screenSize.height)
        return abs(width - 390) < 1 && abs(height - 844) < 1
    }
}

struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        RootView(authManager: AuthManager())
            .environmentObject(ConnectivityMonitor.shared)
    }
}
