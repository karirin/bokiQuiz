//
//  Banner.swift
//  it
//
//  Created by hashimo ryoya on 2023/11/30.
//

import GoogleMobileAds
import SwiftUI

struct AdBannerView: UIViewControllerRepresentable {
    func makeUIViewController(context _: Context) -> UIViewController {
        let viewController = GADBannerViewController()
        return viewController
    }

    func updateUIViewController(_: UIViewController, context _: Context) {}
}

struct AdBannerStoryView: UIViewControllerRepresentable {
    func makeUIViewController(context _: Context) -> UIViewController {
        let viewController = GADBannerStoryViewController()
        return viewController
    }

    func updateUIViewController(_: UIViewController, context _: Context) {}
}

class GADBannerViewController: UIViewController, BannerViewDelegate {
    var bannerView: GoogleMobileAds.BannerView!
    let adUnitID = "ca-app-pub-4898800212808837/5710038003"

    override func viewDidLoad() {
        super.viewDidLoad()
        configureBannerView()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        loadBanner(for: view.frame.size.width)
    }

    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        coordinator.animate(alongsideTransition: nil) { [weak self] _ in
            guard let self else { return }
            self.loadBanner(for: size.width)
        }
    }

    private func configureBannerView() {
        bannerView = GoogleMobileAds.BannerView()
        bannerView.adUnitID = adUnitID
        bannerView.delegate = self
        bannerView.rootViewController = self
        setAdView(bannerView)
    }

    private func loadBanner(for bannerWidth: CGFloat) {
        guard bannerWidth > 0 else { return }
        bannerView.adSize = currentOrientationAnchoredAdaptiveBanner(width: bannerWidth)

        let request = Request()
        request.scene = view.window?.windowScene
        bannerView.load(request)
    }

    func setAdView(_ view: GoogleMobileAds.BannerView) {
        bannerView = view
        guard bannerView.superview == nil else { return }

        self.view.addSubview(bannerView)
        bannerView.translatesAutoresizingMaskIntoConstraints = false

        let viewDictionary = ["_bannerView": bannerView!]
        self.view.addConstraints(
            NSLayoutConstraint.constraints(
                withVisualFormat: "H:|[_bannerView]|",
                options: NSLayoutConstraint.FormatOptions(rawValue: 0),
                metrics: nil,
                views: viewDictionary
            )
        )
        self.view.addConstraints(
            NSLayoutConstraint.constraints(
                withVisualFormat: "V:|[_bannerView]|",
                options: NSLayoutConstraint.FormatOptions(rawValue: 0),
                metrics: nil,
                views: viewDictionary
            )
        )
    }
}

class GADBannerStoryViewController: UIViewController, BannerViewDelegate {
    var bannerView: GoogleMobileAds.BannerView!
    let adUnitID = "ca-app-pub-4898800212808837/1483884358"

    override func viewDidLoad() {
        super.viewDidLoad()
        configureBannerView()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        loadBanner(for: view.frame.size.width)
    }

    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        coordinator.animate(alongsideTransition: nil) { [weak self] _ in
            guard let self else { return }
            self.loadBanner(for: size.width)
        }
    }

    private func configureBannerView() {
        bannerView = GoogleMobileAds.BannerView()
        bannerView.adUnitID = adUnitID
        bannerView.delegate = self
        bannerView.rootViewController = self
        setAdView(bannerView)
    }

    private func loadBanner(for bannerWidth: CGFloat) {
        guard bannerWidth > 0 else { return }
        bannerView.adSize = currentOrientationAnchoredAdaptiveBanner(width: bannerWidth)

        let request = Request()
        request.scene = view.window?.windowScene
        bannerView.load(request)
    }

    func setAdView(_ view: GoogleMobileAds.BannerView) {
        bannerView = view
        guard bannerView.superview == nil else { return }

        self.view.addSubview(bannerView)
        bannerView.translatesAutoresizingMaskIntoConstraints = false

        let viewDictionary = ["_bannerView": bannerView!]
        self.view.addConstraints(
            NSLayoutConstraint.constraints(
                withVisualFormat: "H:|[_bannerView]|",
                options: NSLayoutConstraint.FormatOptions(rawValue: 0),
                metrics: nil,
                views: viewDictionary
            )
        )
        self.view.addConstraints(
            NSLayoutConstraint.constraints(
                withVisualFormat: "V:|[_bannerView]|",
                options: NSLayoutConstraint.FormatOptions(rawValue: 0),
                metrics: nil,
                views: viewDictionary
            )
        )
    }
}
