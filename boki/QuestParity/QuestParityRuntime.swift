import SwiftUI
import StoreKit
import UIKit

struct QuestParityRestoreFailure {
    enum Category: String { case cancelled, network, authentication, store, unknown }
    let category: Category
    let domain: String
    let code: Int

    init(_ error: Error) {
        if error is CancellationError {
            category = .cancelled; domain = "Task"; code = 0; return
        }
        if let storeError = error as? StoreKitError {
            switch storeError {
            case .userCancelled:
                category = .cancelled; domain = "StoreKitError"; code = 0; return
            case .networkError(let underlying):
                self = Self(underlying); return
            case .systemError(let underlying):
                self = Self(underlying); return
            default: break
            }
        }
        let ns = error as NSError
        code = ns.code
        if ns.domain == NSURLErrorDomain {
            domain = NSURLErrorDomain
            switch ns.code {
            case URLError.cancelled.rawValue, URLError.userCancelledAuthentication.rawValue:
                category = .cancelled
            case URLError.userAuthenticationRequired.rawValue:
                category = .authentication
            default: category = .network
            }
        } else if ns.domain == SKErrorDomain {
            domain = SKErrorDomain
            category = ns.code == SKError.paymentCancelled.rawValue ? .cancelled : .store
        } else {
            // Avoid sending arbitrary error descriptions/domains with account information.
            domain = "other"; category = .unknown
        }
    }
}

struct QuestParityRestoreFeedback: Identifiable {
    let id = UUID()
    let title: String
    let message: String
}


@MainActor
final class QuestParityRestoreController: ObservableObject {
    @Published private(set) var isRestoring = false
    @Published var feedback: QuestParityRestoreFeedback?
    private static var inFlight = false

    func restore(resolve: @escaping @MainActor () async -> Bool) async {
        guard !Self.inFlight else { return }
        Self.inFlight = true
        isRestoring = true
        feedback = nil
        defer { Self.inFlight = false; isRestoring = false }
        do {
            try await AppStore.sync()
            let restored = await resolve()
            feedback = Self.result(restored: restored)
        } catch {
            feedback = Self.failure(error)
        }
    }

    static func result(restored: Bool) -> QuestParityRestoreFeedback {
        QuestParityRestoreFeedback(
            title: restored ? "購入を復元しました" : "有効な購入が見つかりませんでした",
            message: restored ? "プレミアム機能を利用できます。" : "購入に使ったApple IDでサインインしているか、サブスクリプションの有効期限をご確認ください。"
        )
    }

    static func failure(_ error: Error) -> QuestParityRestoreFeedback {
        let failure = QuestParityRestoreFailure(error)
        let message: String
        switch failure.category {
        case .cancelled: message = "購入の復元をキャンセルしました。必要なときにもう一度お試しください。"
        case .network: message = "通信状態を確認して、もう一度「購入を復元」をお試しください。"
        case .authentication: message = "購入に使ったApple IDでApp Storeにサインインして、もう一度お試しください。"
        case .store, .unknown: message = "App Storeの購入情報を確認できませんでした。時間をおいてもう一度お試しください。"
        }
        return QuestParityRestoreFeedback(title: failure.category == .cancelled ? "復元をキャンセルしました" : "購入を復元できませんでした", message: message)
    }
}

private struct QuestParityDismissGesture: UIViewControllerRepresentable {
    let action: () -> Void
    func makeUIViewController(context: Context) -> Controller { Controller(action: action) }
    func updateUIViewController(_ controller: Controller, context: Context) { controller.action = action }
    final class Controller: UIViewController, UIGestureRecognizerDelegate {
        var action: () -> Void
        init(action: @escaping () -> Void) { self.action = action; super.init(nibName: nil, bundle: nil) }
        required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
        private weak var edge: UIScreenEdgePanGestureRecognizer?
        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            guard edge == nil, let host = parent?.view else { return }
            let gesture = UIScreenEdgePanGestureRecognizer(target: self, action: #selector(back(_:)))
            gesture.edges = .left
            gesture.delegate = self
            host.addGestureRecognizer(gesture)
            edge = gesture
        }
        override func viewDidDisappear(_ animated: Bool) {
            super.viewDidDisappear(animated)
            if let edge { edge.view?.removeGestureRecognizer(edge) }; edge = nil
        }
        func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
            guard let pan = gestureRecognizer as? UIPanGestureRecognizer else { return false }
            let velocity = pan.velocity(in: pan.view)
            return velocity.x > 0 && velocity.x > abs(velocity.y)
        }
        @objc private func back(_ gesture: UIScreenEdgePanGestureRecognizer) {
            let delta = gesture.translation(in: gesture.view), velocity = gesture.velocity(in: gesture.view)
            guard gesture.state == .ended, delta.x > abs(delta.y), delta.x >= 80 || (delta.x >= 24 && velocity.x >= 600) else { return }
            action()
        }
    }
}

extension View {
    func questParityDismiss(action: @escaping () -> Void) -> some View {
        background { QuestParityDismissGesture(action: action).frame(width: 0, height: 0) }
    }
}
