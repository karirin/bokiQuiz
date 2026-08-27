//
//  Interstitial.swift
//  it
//
//  Created by hashimo ryoya on 2023/11/28.
//

import SwiftUI
import GoogleMobileAds

class Interstitial: NSObject, FullScreenContentDelegate, ObservableObject {
    @Published var interstitialAdLoaded: Bool = false
    @Published var flag: Bool = false
    @Published var wasAdDismissed = false
    
    private var interstitialAd: InterstitialAd?
    @Published private(set) var isLoading = false
    @Published private(set) var isPresenting = false
    private var loadedAt: Date?
    private var pendingCompletions: [(Bool) -> Void] = []
    private let maxCacheAge: TimeInterval = 55 * 60

    private var hasValidInterstitial: Bool {
        guard !isPresenting,
              interstitialAd != nil,
              let loadedAt else {
            return false
        }

        return Date().timeIntervalSince(loadedAt) < maxCacheAge
    }
    
    func loadInterstitial(completion: ((Bool) -> Void)? = nil) {
        preloadIfNeeded(completion: completion)
    }

    func preloadIfNeeded(completion: ((Bool) -> Void)? = nil) {
        guard AdvertisingPrivacyCoordinator.shared.isReady else {
            AdvertisingPrivacyCoordinator.shared.performWhenReady { [weak self] in
                self?.preloadIfNeeded(completion: completion)
            }
            return
        }

        if hasValidInterstitial {
            interstitialAdLoaded = true
            completion?(true)
            return
        }

        guard !isPresenting else {
            completion?(false)
            return
        }

        if let completion {
            pendingCompletions.append(completion)
        }

        guard !isLoading else { return }

        isLoading = true
        interstitialAdLoaded = false
        interstitialAd = nil
        loadedAt = nil

//      GADInterstitialAd.load(withAdUnitID: "ca-app-pub-3940256099942544/4411468910", request: GADRequest()) { (ad, error) in //テスト
        InterstitialAd.load(with: "ca-app-pub-4898800212808837/3001013957", request: Request()) { [weak self] ad, error in
            guard let self else { return }

            self.isLoading = false

            if let error {
                print("loadInterstitial 😭: 読み込みに失敗しました")
                print("loadInterstitial 広告の読み込みに失敗しました: \(error.localizedDescription)")
                self.interstitialAdLoaded = false
                self.finishPendingCompletions(success: false)
                return
            }

            print("loadInterstitial 😍: 読み込みに成功しましたああ")
            self.interstitialAdLoaded = true
            self.interstitialAd = ad
            self.loadedAt = Date()
            self.wasAdDismissed = false
            self.interstitialAd?.fullScreenContentDelegate = self
            self.finishPendingCompletions(success: true)
        }
    }

    private func finishPendingCompletions(success: Bool) {
        let completions = pendingCompletions
        pendingCompletions.removeAll()
        completions.forEach { $0(success) }
    }
    
    func presentInterstitial(from viewController: UIViewController) {
        guard !isPresenting, hasValidInterstitial, let fullScreenAd = interstitialAd else {
            print("Ad wasn't ready")
            preloadIfNeeded()
            return
        }

        isPresenting = true
        interstitialAdLoaded = false
        fullScreenAd.present(from: viewController)
    }
    
    func adDidRecordImpression(_ ad: FullScreenPresentingAd) {
      print("\(#function) called")
    }

    func adDidRecordClick(_ ad: FullScreenPresentingAd) {
      print("\(#function) called")
    }
    
    // 失敗通知
    func ad(_ ad: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("インタースティシャル広告の表示に失敗しました")
        self.isPresenting = false
        self.interstitialAdLoaded = false
        self.interstitialAd = nil
        self.loadedAt = nil
        self.preloadIfNeeded()
    }

    // 表示通知
    func adWillPresentFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("インタースティシャル広告を表示しました")
//        self.interstitialAdLoaded = false // 広告表示時に false に設定
    }

    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("インタースティシャル広告を閉じました")
        self.isPresenting = false
        self.interstitialAdLoaded = false // 広告閉じた時に false に設定
        self.wasAdDismissed = true
        self.interstitialAd = nil
        self.loadedAt = nil
    //        loadInterstitial()  // 新しい広告をロード
    }
}

struct AdViewControllerRepresentable: UIViewControllerRepresentable {
  let viewController = UIViewController()

  func makeUIViewController(context: Context) -> some UIViewController {
    return viewController
  }

  func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
    // No implementation needed. Nothing to update.
  }
}

struct Interstitial1: View {
    private let adViewControllerRepresentable = AdViewControllerRepresentable()
        @ObservedObject var interstitial = Interstitial()
    var body: some View {
        VStack{
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
                .background {
                        // Add the adViewControllerRepresentable to the background so it
                        // doesn't influence the placement of other views in the view hierarchy.
                        adViewControllerRepresentable
                          .frame(width: .zero, height: .zero)
                      }
        }
        .onAppear {
            interstitial.loadInterstitial()
            interstitial.presentInterstitial(from: adViewControllerRepresentable.viewController)
        }
    }
}

#Preview {
    Interstitial1()
}
