//
//  SubscriptionView.swift
//  Goal
//
//  Created by hashimo ryoya on 2023/10/22.
//

import SwiftUI
import StoreKit

class AppState: ObservableObject {
    static let shared = AppState()

    @Published var isBannerVisible = false
    @Published var hasResolvedSubscription = false

    var hasPremiumAccess: Bool {
        hasResolvedSubscription && !isBannerVisible
    }

    var shouldShowAds: Bool {
        hasResolvedSubscription && isBannerVisible
    }

    init() {
        Task {
            await refreshSubscriptionState()
        }
    }

    func refreshSubscriptionState() async {
        do {
            let subscribed = try await isSubscribed()
            await MainActor.run {
                self.isBannerVisible = !subscribed
                self.hasResolvedSubscription = true
            }
        } catch {
            print("サブスクリプションの確認中にエラー: \(error)")
            await MainActor.run {
                self.hasResolvedSubscription = true
            }
        }
    }

    func checkCurrentSubscription() async {
        await refreshSubscriptionState()
    }
    
    // サブスクリプションの状態に基づいてAppStateを更新するメソッド
    func updateSubscriptionState(transaction: StoreKit.Transaction) {
        let isActiveSubscription = transaction.productType == .autoRenewable
            && transaction.revocationDate == nil
            && (transaction.expirationDate ?? .distantFuture) > Date()

        isBannerVisible = !isActiveSubscription
        hasResolvedSubscription = true
    }

    @MainActor
    func markPremiumPurchased() {
        isBannerVisible = false
        hasResolvedSubscription = true
    }
    
    func checkSubscription() {
        Task {
            await refreshSubscriptionState()
        }
    }

    func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case let .unverified(_, verificationError):
            throw verificationError
        case let .verified(safe):
            return safe
        }
    }

    func getSubscriptionRenewalState(groupID: String) async throws -> [StoreKit.Product.SubscriptionInfo.RenewalState] {
      var results: [StoreKit.Product.SubscriptionInfo.RenewalState] = []
      let statuses = try await Product.SubscriptionInfo.status(for: groupID)
      for status in statuses {
        guard case .verified(_) = status.renewalInfo,
              case .verified(_) = status.transaction
        else {
          continue
        }
        results.append(status.state)
      }
      return results
    }
      
    func isSubscribed() async throws -> Bool {
        var subscriptionGroupIds: [String] = []
        for await result in Transaction.currentEntitlements {
            let transaction = try self.checkVerified(result)
            guard let groupId = transaction.subscriptionGroupID else { continue }
            subscriptionGroupIds.append(groupId)
        }

        for groupId in subscriptionGroupIds {
            let renewalStates = try await getSubscriptionRenewalState(groupID: groupId)
            for state in renewalStates {
                switch state {
                case .subscribed, .inGracePeriod:
                    return true
                default:
                    break
                }
            }
        }
        
        return false // サブスクリプションがない、または有効でない場合に false を返す
    }
}

enum SubscribeError: LocalizedError {
    case userCancelled // ユーザーによって購入がキャンセルされた
    case pending // クレジットカードが未設定などの理由で購入が保留された
    case productUnavailable // 指定した商品が無効
    case purchaseNotAllowed // OSの支払い機能が無効化されている
    case failedVerification // トランザクションデータの署名が不正
    case otherError // その他のエラー
}

@MainActor
class SubscriptionViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var isPrivilegeEnabled: Bool = false
    @Published var isLoadingProducts = false
    @Published var productLoadErrorMessage: String?
    @ObservedObject var authManager = AuthManager.shared

    let productIdList = [
        "boki_premium_weekly_480",
        "boki_premium_monthly_980",
        "boki_premium_yearly_9800"
    ]

    func loadProducts() async {
        isLoadingProducts = true
        productLoadErrorMessage = nil

        do {
            let fetchedProducts = try await Product.products(for: productIdList)
            let order: [Product.SubscriptionPeriod.Unit: Int] = [
                .week: 0,
                .month: 1,
                .year: 2
            ]

            let sortedProducts = fetchedProducts.sorted { product1, product2 in
                let unit1 = product1.subscription?.subscriptionPeriod.unit
                let unit2 = product2.subscription?.subscriptionPeriod.unit

                let priority1 = order[unit1 ?? .day] ?? Int.max
                let priority2 = order[unit2 ?? .day] ?? Int.max

                return priority1 < priority2
            }

            products = sortedProducts

            if sortedProducts.isEmpty {
                productLoadErrorMessage = productLoadHelpMessage()
            }
        } catch {
            products = []
            productLoadErrorMessage = productLoadHelpMessage(error: error)
            print("Failed to load products: \(error)")
        }

        isLoadingProducts = false
    }
    
    func enablePrivilege(productId: String) {
        isPrivilegeEnabled = true
        print("self.isPrivilegeEnabled")
    }

    func disablePrivilege() {
        isPrivilegeEnabled = false
        print("self.isPrivilegeEnabled")
    }
    
    func purchaseProduct(_ product: Product, showAlert: Binding<Bool>) async throws {
        let transaction = try await purchase(product: product)

        if let userId = authManager.currentUserId {
            authManager.updatePreFlag(userId: userId, userPreFlag: 1) { _ in
            }
        }

        showAlert.wrappedValue = true
        print("購入が完了しました: \(transaction)")
    }

    private func productLoadHelpMessage(error: Error? = nil) -> String {
        #if DEBUG
        let baseMessage = "開発環境で商品を取得できませんでした。Xcode から boki Scheme で起動し、Edit Scheme > Run > Options > StoreKit Configuration に StoreKit.storekit が設定されているか確認してから再読み込みしてください。"
        #else
        let baseMessage = "商品情報を取得できませんでした。時間を置いて再読み込みしてください。"
        #endif

        guard let error else {
            return baseMessage
        }

        #if DEBUG
        let description = error.localizedDescription.trimmingCharacters(in: .whitespacesAndNewlines)
        if description.isEmpty || description == "(null)" {
            return baseMessage
        }

        return "\(baseMessage)\n\(description)"
        #else
        return baseMessage
        #endif
    }
}

private func getErrorMessage(error: Error) -> String {
    switch error {
    case SubscribeError.userCancelled:
        print("ユーザーによって購入がキャンセルされました")
        return "ユーザーによって購入がキャンセルされました"
    case SubscribeError.pending:
        print("購入が保留されています")
        return "購入が保留されています"
    case SubscribeError.productUnavailable:
        print("指定した商品が無効です")
        return "指定した商品が無効です"
    case SubscribeError.purchaseNotAllowed:
        print("OSの支払い機能が無効化されています")
        return "OSの支払い機能が無効化されています"
    case SubscribeError.failedVerification:
        print("トランザクションデータの署名が不正です")
        return "トランザクションデータの署名が不正です"
    default:
        print("不明なエラーが発生しました")
        return "不明なエラーが発生しました"
    }
}


class ProductCell: UITableViewCell {
    @IBOutlet weak var displayNameLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var displayPriceLabel: UILabel!
    @IBOutlet weak var periodLabel: UILabel!

    // このプロパティに取得したProductインスタンスをセットする
    var product: Product? {
        didSet {
            print("ProductCell")
            displayNameLabel.text = product?.displayName
            descriptionLabel.text = product?.description
            displayPriceLabel.text = product?.displayPrice
            periodLabel.text = ""
            if let period = product?.subscription?.subscriptionPeriod {
                periodLabel.text = "\(period.value) \(period.unit)"
            }
        }
    }
}

func updateSubscriptionStatus() async {
    for await verificationResult in Transaction.currentEntitlements {
        if case .verified(let transaction) = verificationResult,
           transaction.productType == .autoRenewable && !transaction.isUpgraded {
            print("有効なサブスクリプション: \(transaction.productID)")
        }
    }
}


func purchase(product: Product) async throws -> StoreKit.Transaction  {
    print("purchase1")
    // Product.PurchaseResultの取得
    let purchaseResult: Product.PurchaseResult
    do {
        print("purchase2")
        purchaseResult = try await product.purchase()
    } catch Product.PurchaseError.productUnavailable {
        print("purchase3")
        throw SubscribeError.productUnavailable
    } catch Product.PurchaseError.purchaseNotAllowed {
        print("purchase4")
        throw SubscribeError.purchaseNotAllowed
    } catch {
        print("purchase5")
        throw SubscribeError.otherError
    }

    // VerificationResultの取得
    let verificationResult: VerificationResult<StoreKit.Transaction>
    switch purchaseResult {
    case .success(let result):
        print("purchaseResult1")
        verificationResult = result
    case .userCancelled:
        print("purchaseResult2")
        throw SubscribeError.userCancelled
    case .pending:
        print("purchaseResult3")
        throw SubscribeError.pending
    @unknown default:
        print("purchaseResult4")
        throw SubscribeError.otherError
    }

    // Transactionの取得
    switch verificationResult {
    case .verified(let transaction):
        print("verificationResult1")
        return transaction
    case .unverified:
        print("verificationResult2")
        throw SubscribeError.failedVerification
    }
}

func observeTransactionUpdates() {
    Task(priority: .background) {
        for await verificationResult in Transaction.updates {
            guard case .verified(let transaction) = verificationResult else {
                continue
            }

            await transaction.finish()
        }
    }
}

struct SubscriptionView: View {
    @ObservedObject var audioManager: AudioManager

    var body: some View {
        PreView(audioManager: audioManager)
    }
}

struct SubscriptionView_Previews: PreviewProvider {
    static var previews: some View {
        SubscriptionView(audioManager: AudioManager())
    }
}
