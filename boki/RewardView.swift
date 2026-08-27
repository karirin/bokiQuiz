//
//  RewardView.swift
//  it
//
//  Created by hashimo ryoya on 2023/10/30.
//

import SwiftUI
import GoogleMobileAds

class Reward: NSObject, FullScreenContentDelegate, ObservableObject {
    private enum RewardPlacement {
        case standard
        case story

        var adUnitID: String {
            switch self {
            case .standard:
                return "ca-app-pub-4898800212808837/5668603570"
            case .story:
                return "ca-app-pub-4898800212808837/9992897941"
            }
        }
    }

    @Published var rewardLoaded: Bool = false
    @Published var rewardEarned: Bool = false // この行を追加
    var rewardedAd: RewardedAd?
    @ObservedObject var authManager = AuthManager.shared
    private var currentPlacement: RewardPlacement = .standard
//    @ObservedObject var viewModel: PositionViewModel = PositionViewModel.shared

    override init() {
        super.init()
//        LoadReward() // 初期化時に広告をロード
    }

    // リワード広告の読み込み
    func LoadReward() {
        loadReward(for: .standard)
    }
    
    func LoadStoryReward() {
        loadReward(for: .story)
    }

    private func loadReward(for placement: RewardPlacement) {
        currentPlacement = placement
        RewardedAd.load(with: placement.adUnitID, request: Request()) { (ad, error) in
//        GADRewardedAd.load(withAdUnitID: "ca-app-pub-3940256099942544/1712485313", request: GADRequest()) { (ad, error) in //テスト
            if let _ = error {
                print("😭: 読み込みに失敗しました")
                self.rewardLoaded = false
                return
            }
            print("😍: 読み込みに成功しました LoadReward")
            self.rewardLoaded = true
            self.rewardedAd = ad
            self.rewardedAd?.fullScreenContentDelegate = self
        }
    }

    // リワード広告の表示
    func ShowReward() {
        presentReward {
            print("😍: 報酬を獲得しました")
            self.authManager.addMoney(amount: 300)
            self.rewardEarned = true
        }
    }
    
    func ShowSutaminaReward() {
        presentReward {
            print("😍: 報酬を獲得しました")
//            viewModel.recoverStamina(by: 30)
            self.rewardEarned = true
        }
    }
    
    // リワード広告の表示
    func ExAndMoReward() {
        currentPlacement = .standard
        presentReward {
            print("ExAndMoReward 😍: 報酬を獲得しました")
            self.authManager.updateRewardFlag(userId: self.authManager.currentUserId!, userFlag: 2)
            let now = Date()
            UserDefaults.standard.set(now, forKey: "rewardAcquiredDate")
            self.rewardEarned = true
            print("::::::\(self.rewardEarned)")
            self.resetupdateRewardFlag()
        }
    }

    private func presentReward(onReward: @escaping () -> Void) {
        if let root = UIApplication.shared.windows.first?.rootViewController {
            if let ad = rewardedAd {
                ad.present(from: root, userDidEarnRewardHandler: {
                    onReward()
                })
            } else {
                print("😭: 広告の準備ができていませんでした")
                reloadCurrentReward()
            }
        }
    }

    private func reloadCurrentReward() {
        loadReward(for: currentPlacement)
    }
    
    func checkRewardReset() {
        print("checkRewardReset")
        if let rewardDate = UserDefaults.standard.object(forKey: "rewardAcquiredDate") as? Date {
            if Date().timeIntervalSince(rewardDate) >= 3600 { // 1時間経過しているかチェック
                self.authManager.updateRewardFlag(userId: self.authManager.currentUserId!, userFlag: 1)
            }
        }
    }
    
    func resetupdateRewardFlag() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3600) { // 3600秒（1時間）後
            self.authManager.updateRewardFlag(userId: self.authManager.currentUserId!, userFlag: 1)
            print("💰: Moneyが0にリセットされました")
        }
    }
    
    // 広告が閉じられたときに呼ばれるデリゲートメソッド
    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("広告が閉じられました。新しい広告をロードします。")
        self.rewardLoaded = false // 必要に応じて、UIの更新をトリガする
        reloadCurrentReward()
    }

}

struct RewardView: View {
    @ObservedObject var reward = Reward()
    var body: some View {
        Button(action: {
            reward.ShowReward()
        }) {
            Text(reward.rewardLoaded ? "リワード広告表示" : "読み込み中...")
        }
        .onAppear() {
            reward.LoadReward()
        }
        .disabled(!reward.rewardLoaded)
    }
}

struct RewardView_Previews: PreviewProvider {
    static var previews: some View {
        RewardView()
    }
}
