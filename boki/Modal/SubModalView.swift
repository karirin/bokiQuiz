//
//  SubModalView.swift
//  it
//
//  Created by Apple on 2024/02/26.
//

import SwiftUI
import StoreKit

struct SubModalView: View {
    @Binding var isSoundOn: Bool
    @Binding var isPresented: Bool
    @Binding var isPresenting: Bool
    @ObservedObject var audioManager:AudioManager
    @ObservedObject var authManager = AuthManager.shared
    @Binding var showHomeModal: Bool
    @State private var isContentView: Bool = false
    @State private var isDaily: Bool = false
    var pauseTimer: () -> Void
    var resumeTimer: () -> Void
    @Binding var userFlag: Int
    @StateObject private var viewModel = SubscriptionViewModel()
    @EnvironmentObject var appState: AppState
    @Environment(\.presentationMode) var presentationMode
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var didLogPaywallView = false
    @State private var selectedProduct: Product? = nil
    @State private var isPurchasing = false
    @State private var didPurchase = false
    @State private var showTerms = false
    @State private var showPrivacy = false

    private let source: PremiumPaywallSource = .quiz

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        // Header
                        VStack(spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: 18))
                                    .foregroundStyle(
                                        LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                                    )
                                Text("プレミアムプラン")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)
                            }

                            Text(source.headline)
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white.opacity(0.9))
                                .multilineTextAlignment(.center)

                            Text(source.detail)
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.7))
                                .multilineTextAlignment(.center)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.top, 20)

                        PremiumComparisonTable()

                        // Plan Selection
                        if viewModel.products.isEmpty {
                            HStack {
                                Spacer()
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                Text("読み込み中...")
                                    .foregroundColor(.white.opacity(0.7))
                                Spacer()
                            }
                            .padding(.vertical, 20)
                        } else {
                            VStack(spacing: 10) {
                                ForEach(sortProductsByPeriod(viewModel.products), id: \.id) { product in
                                    PlanSelectionCard(
                                        product: product,
                                        isSelected: selectedProduct?.id == product.id
                                    ) {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                            selectedProduct = product
                                        }
                                        PremiumAnalytics.logPlanSelect(
                                            product: product,
                                            source: source,
                                            method: "manual"
                                        )
                                    }
                                }
                            }
                        }

                        // Footer links
                        VStack(spacing: 8) {
                            HStack(spacing: 4) {
                                Text("購入復元は")
                                    .foregroundColor(.white.opacity(0.6))
                                Button("こちら") {
                                    Task {
                                        do {
                                            try await AppStore.sync()
                                            await appState.refreshSubscriptionState()
                                        } catch {
                                            print("購入処理中にエラーが発生しました: \(error)")
                                        }
                                    }
                                }
                                .foregroundColor(.cyan)
                                Text("・解約は")
                                    .foregroundColor(.white.opacity(0.6))
                                if let cancelURL = URL(string: "https://support.apple.com/ja-jp/HT202039") {
                                    Link("こちら", destination: cancelURL)
                                        .foregroundColor(.cyan)
                                }
                            }
                            .font(.system(size: 12))

                            HStack(spacing: 12) {
                                Button("利用規約") {
                                    showTerms = true
                                }
                                Text("・")
                                    .foregroundColor(.white.opacity(0.4))
                                Button("プライバシーポリシー") {
                                    showPrivacy = true
                                }
                            }
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.6))
                        }
                        .padding(.bottom, 8)
                    }
                    .padding(.horizontal, 16)
                }

                // Purchase CTA
                VStack(spacing: 0) {
                    Divider().overlay(Color.white.opacity(0.2))
                    Button(action: purchaseSelectedProduct) {
                        HStack(spacing: 10) {
                            if isPurchasing {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: Color(hex: "2D1F14")))
                            } else {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: 16))
                            }

                            VStack(spacing: 2) {
                                Text(purchaseButtonTitle)
                                    .font(.system(size: 16, weight: .bold))
                                Text("自動更新・いつでも解約できます")
                                    .font(.system(size: 10))
                                    .opacity(0.8)
                            }
                        }
                        .foregroundColor(Color(hex: "2D1F14"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "FFD700"), Color(hex: "FFA500")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .shadow(color: .orange.opacity(0.4), radius: 8, x: 0, y: 3)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.white.opacity(0.5), lineWidth: 1)
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                    .disabled(selectedProduct == nil || isPurchasing)
                    .opacity(selectedProduct == nil ? 0.6 : 1)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            }
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "1A1A2E"),
                                Color(hex: "16213E")
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            )
            .frame(maxHeight: min(UIScreen.main.bounds.height * 0.82, 640))
            .padding()
            .shadow(radius: 10)
            .overlay(
                // 「×」ボタンを右上に配置
                Button(action: {
                        generateHapticFeedback()
                    isPresented = false
                        resumeTimer()
                    audioManager.playCancelSound()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .frame(width: 50, height: 50)
                        .foregroundColor(.gray)
                        .background(.white)
                        .cornerRadius(30)
                        .padding()
                }
                .offset(x: 10, y: -15),
                alignment: .topTrailing
            )
        }
        .onAppear {
            pauseTimer() // モーダルが表示されたときにタイマーを一時停止
            if !didLogPaywallView {
                PremiumAnalytics.logPaywallView(source: source)
                didLogPaywallView = true
            }
            if userFlag == 0 {
                isSoundOn = true
            } else {
                isSoundOn = false
            }
            Task {
                await viewModel.loadProducts()
                await MainActor.run {
                    let defaultProduct = viewModel.products.first(where: {
                        $0.subscription?.subscriptionPeriod.unit == .month
                    }) ?? viewModel.products.first

                    if let product = defaultProduct {
                        selectedProduct = product
                        PremiumAnalytics.logPlanSelect(
                            product: product,
                            source: source,
                            method: "default"
                        )
                    }
                }
            }
        }
        .sheet(isPresented: $showTerms) {
            TermsOfServiceView()
        }
        .sheet(isPresented: $showPrivacy) {
            PrivacyView()
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text(alertTitle),
                message: Text(alertMessage),
                dismissButton: .default(Text("OK")) {
                    if didPurchase {
                        isPresented = false
                        resumeTimer()
                    }
                }
            )
        }
    }

    private var purchaseButtonTitle: String {
        guard let product = selectedProduct else {
            return "プランを選択してください"
        }
        let periodLabel: String
        switch product.subscription?.subscriptionPeriod.unit {
        case .week: periodLabel = "週額"
        case .month: periodLabel = "月額"
        case .year: periodLabel = "年額"
        default: periodLabel = ""
        }
        return "\(periodLabel)\(product.displayPrice)で始める"
    }

    private func purchaseSelectedProduct() {
        guard let product = selectedProduct, !isPurchasing else { return }
        generateHapticFeedback()
        isPurchasing = true
        PremiumAnalytics.logPlanSelect(product: product, source: source, method: "purchase_button")
        PremiumAnalytics.logPurchaseStart(product: product, source: source)
        Task {
            do {
                try await viewModel.purchaseProduct(product)
                PremiumAnalytics.logPurchaseSuccess(product: product, source: source)
                didPurchase = true
                alertTitle = "プレミアムプラン登録ありがとうございます！"
                alertMessage = "プレミアム機能が利用できるようになりました"
                showAlert = true
            } catch SubscribeError.userCancelled {
                PremiumAnalytics.logPurchaseCancel(product: product, source: source)
            } catch {
                PremiumAnalytics.logPurchaseError(product: product, source: source, error: error)
                alertTitle = "購入できませんでした"
                alertMessage = (error as? LocalizedError)?.errorDescription
                    ?? "購入処理中にエラーが発生しました。もう一度お試しください"
                showAlert = true
            }
            isPurchasing = false
        }
    }
}
//
//struct ModalView1_Previews: PreviewProvider {
//    @State static private var isPresenting = true
//    static var previews: some View {
//        SubModalView(isSoundOn: .constant(true), isPresented: .constant(true), isPresenting: $isPresenting, audioManager: AudioManager(), showHomeModal: .constant(true), userFlag: .constant(1))
////ModalView()
//    }
//}
