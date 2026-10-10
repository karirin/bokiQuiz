//
//  CoinModalView.swift
//  it
//

import SwiftUI
import StoreKit

struct CoinModalView: View {
    @ObservedObject var audioManager: AudioManager
    @ObservedObject private var authManager = AuthManager.shared
    @Binding var isPresented: Bool
    @StateObject private var store = Store(automaticallyLoadsProducts: false)
    @State private var isLoading = true
    @State private var purchasingProductID: String?
    @State private var purchaseError: String?
    @State private var balance: Int?

    var body: some View {
        ZStack {
            GachaTheme.background.ignoresSafeArea()
            GachaDiagonalPattern()
            GachaRadialGlow(opacity: 0.22, radius: 300)
                .offset(y: -100)

            VStack(spacing: 0) {
                header
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        introduction
                        products
                        Text("コインの有効期限はありません")
                            .font(.system(size: 12))
                            .foregroundColor(GachaTheme.textMuted)
                            .padding(.bottom, 24)
                    }
                    .frame(maxWidth: 560)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .task {
            refreshBalance()
            await loadProducts()
        }
        .alert("購入を完了できませんでした", isPresented: Binding(
            get: { purchaseError != nil },
            set: { if !$0 { purchaseError = nil } }
        )) {
            Button("OK", role: .cancel) { purchaseError = nil }
        } message: {
            Text(purchaseError ?? "")
        }
    }

    private var header: some View {
        HStack {
            GachaBackPill {
                audioManager.playCancelSound()
                isPresented = false
            }
            .disabled(purchasingProductID != nil)
            Spacer()
            GachaCoinPill(amount: balance)
        }
        .frame(maxWidth: 560)
        .frame(maxWidth: .infinity)
    }

    private var introduction: some View {
        VStack(spacing: 12) {
            Image(systemName: "sparkles")
                .font(.system(size: 38, weight: .bold))
                .foregroundColor(GachaTheme.goldLight)
                .shadow(color: GachaTheme.glow, radius: 16)
                .accessibilityHidden(true)

            HStack(spacing: 12) {
                GachaGoldRule(width: 24, fadeToTrailing: false)
                Text("コイン購入")
                    .font(GachaFont.display(26, relativeTo: .title))
                    .tracking(GachaFont.tracking(26))
                    .foregroundColor(GachaTheme.goldHighlight)
                    .gachaGoldTextGlow()
                GachaGoldRule(width: 24, fadeToTrailing: true)
            }

            Text("コインを追加して、おともを召喚しよう")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(GachaTheme.textMuted)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal, 12)
        .background(GachaTheme.heroGradient)
        .clipShape(RoundedRectangle(cornerRadius: GachaTheme.cornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: GachaTheme.cornerRadius)
                .stroke(GachaTheme.line, lineWidth: 1)
        }
    }

    @ViewBuilder
    private var products: some View {
        if isLoading {
            VStack(spacing: 12) {
                ProgressView().tint(GachaTheme.goldLight)
                Text("購入プランを読み込み中…")
                    .foregroundColor(GachaTheme.textMuted)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 40)
        } else if store.productList.isEmpty {
            VStack(spacing: 16) {
                Text("購入プランを取得できませんでした")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(GachaTheme.textMuted)
                    .multilineTextAlignment(.center)
                Button("再読み込み") {
                    Task { await loadProducts() }
                }
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(GachaTheme.goldLight)
                .padding(12)
                .buttonStyle(ScaleButtonStyle())
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
        } else {
            VStack(spacing: 12) {
                ForEach(store.productList, id: \.id) { product in
                    CoinStoreProductCard(
                        product: product,
                        isPurchasing: purchasingProductID == product.id
                    ) {
                        purchaseProduct(product)
                    }
                    .disabled(purchasingProductID != nil)
                }
            }
        }
    }

    @MainActor
    private func loadProducts() async {
        isLoading = true
        await store.fetchProducts()
        isLoading = false
    }

    private func refreshBalance() {
        authManager.getUserMoney { balance = $0 }
    }

    private func purchaseProduct(_ product: Product) {
        guard purchasingProductID == nil else { return }
        audioManager.playSound()
        purchasingProductID = product.id
        Task { @MainActor in
            defer { purchasingProductID = nil }
            do {
                try await purchase(product)
                refreshBalance()
            } catch {
                purchaseError = "購入を完了できませんでした。時間をおいてもう一度お試しください。"
            }
        }
    }
}

private struct CoinStoreProductCard: View {
    let product: Product
    let isPurchasing: Bool
    let action: () -> Void

    private var coins: Int { CoinPurchaseCatalog.coinAmount(for: product.id) ?? 0 }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if coins == 15_000 {
                GachaTag(text: "おすすめ", useLabelFont: false)
            }

            HStack(spacing: 12) {
                GachaCoinIcon(size: 34)
                Text("\(coins.formatted())コイン")
                    .font(GachaFont.display(22, relativeTo: .title2))
                    .foregroundColor(GachaTheme.goldHighlight)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                Spacer(minLength: 0)
            }

            Button(action: action) {
                HStack(spacing: 8) {
                    if isPurchasing {
                        ProgressView().tint(GachaTheme.goldButtonText)
                    }
                    Text(isPurchasing ? "購入手続き中…" : "\(product.displayPrice)で購入")
                        .font(.system(size: 17, weight: .bold))
                }
                .foregroundColor(GachaTheme.goldButtonText)
                .frame(maxWidth: .infinity, minHeight: 48)
                .background(GachaGoldButtonBackground(showsShine: !isPurchasing))
                .contentShape(Rectangle())
            }
            .buttonStyle(ScaleButtonStyle())
            .accessibilityLabel("\(coins)コインを\(product.displayPrice)で購入")
        }
        .padding(18)
        .background(GachaTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: GachaTheme.cornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: GachaTheme.cornerRadius)
                .stroke(GachaTheme.gold.opacity(coins == 15_000 ? 0.7 : 0.3), lineWidth: 1)
        }
    }
}

#Preview {
    CoinModalView(audioManager: AudioManager.shared, isPresented: .constant(true))
}
