import SwiftUI
import StoreKit
import Combine
import FirebaseAnalytics

enum PremiumPaywallSource: Equatable {
    case analysis
    case review(incorrectCount: Int)
    case ad
    case result
    case settings
    case quiz
    case general

    var analyticsValue: String {
        switch self {
        case .analysis: return "analysis"
        case .review: return "review"
        case .ad: return "ad"
        case .result: return "result"
        case .settings: return "settings"
        case .quiz: return "quiz"
        case .general: return "general"
        }
    }

    var headline: String {
        switch self {
        case .analysis:
            return "苦手分野をグラフで発見"
        case .review(let incorrectCount):
            return incorrectCount > 0
                ? "間違えた\(incorrectCount)問をまとめて復習"
                : "間違えた問題をまとめて復習"
        case .ad:
            return "広告に中断されず学習を続ける"
        case .result:
            return "今日の学習結果を記録・分析"
        case .settings:
            return "広告なしで学習に集中"
        case .quiz:
            return "学習を止めずにプレミアム機能を利用"
        case .general:
            return "学習効率をもっとアップ"
        }
    }

    var detail: String {
        switch self {
        case .analysis:
            return "毎日の回答数と正答率を確認し、次に学ぶ分野がすぐ分かります"
        case .review:
            return "苦手な問題だけを解き直して、知識を効率よく定着できます"
        case .ad, .settings:
            return "ホーム画面やクイズ後の広告を非表示にして、集中を途切れさせません"
        case .result:
            return "学習の積み重ねをグラフで確認し、間違えた問題をすぐ復習できます"
        case .quiz:
            return "広告非表示・学習分析・復習機能をすべて利用できます"
        case .general:
            return "広告非表示・学習分析・復習機能で、資格学習を効率化できます"
        }
    }
}

enum PremiumAnalytics {
    static func logPaywallView(source: PremiumPaywallSource) {
        Analytics.logEvent("paywall_view", parameters: [
            "source": source.analyticsValue
        ])
    }

    static func logPlanSelect(product: Product, source: PremiumPaywallSource, method: String) {
        Analytics.logEvent("plan_select", parameters: productParameters(
            product: product,
            source: source,
            additional: ["selection_method": method]
        ))
    }

    static func logPurchaseStart(product: Product, source: PremiumPaywallSource) {
        Analytics.logEvent("purchase_start", parameters: productParameters(
            product: product,
            source: source
        ))
    }

    static func logPurchaseSuccess(product: Product, source: PremiumPaywallSource) {
        Analytics.logEvent("purchase_success", parameters: productParameters(
            product: product,
            source: source
        ))
    }

    static func logPurchaseCancel(product: Product, source: PremiumPaywallSource) {
        Analytics.logEvent("purchase_cancel", parameters: productParameters(
            product: product,
            source: source
        ))
    }

    static func logPurchaseError(product: Product, source: PremiumPaywallSource, error: Error) {
        Analytics.logEvent("purchase_error", parameters: productParameters(
            product: product,
            source: source,
            additional: ["error_type": String(describing: error)]
        ))
    }

    private static func productParameters(
        product: Product,
        source: PremiumPaywallSource,
        additional: [String: Any] = [:]
    ) -> [String: Any] {
        var parameters: [String: Any] = [
            "source": source.analyticsValue,
            "product_id": product.id,
            "price": NSDecimalNumber(decimal: product.price)
        ]
        additional.forEach { parameters[$0.key] = $0.value }
        return parameters
    }
}

// MARK: - Premium Hero Image
// この画像をAssets.xcassetsに「PremiumHeroBanner」という名前で追加してください
// 添付の「学習効率アップ プレミアムプラン」の画像を使用

// MARK: - Free vs Premium Comparison
struct PremiumComparisonRow: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let free: String
    let premium: String
    let premiumIsCheck: Bool
}

let premiumComparisonRows: [PremiumComparisonRow] = [
    PremiumComparisonRow(icon: "rectangle.badge.xmark", title: "広告", free: "表示あり", premium: "非表示", premiumIsCheck: false),
    PremiumComparisonRow(icon: "chart.bar.fill", title: "学習グラフ分析", free: "－", premium: "", premiumIsCheck: true),
    PremiumComparisonRow(icon: "arrow.counterclockwise.circle.fill", title: "間違えた問題の復習", free: "－", premium: "", premiumIsCheck: true),
    PremiumComparisonRow(icon: "person.2.fill", title: "フレンド登録", free: "10人まで", premium: "30人まで", premiumIsCheck: false)
]

struct PremiumComparisonTable: View {
    private let freeColumnWidth: CGFloat = 58
    private let premiumColumnWidth: CGFloat = 76

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Spacer(minLength: 4)
                Text("無料")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.white.opacity(0.5))
                    .frame(width: freeColumnWidth)
                HStack(spacing: 3) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 10))
                    Text("プレミアム")
                        .font(.system(size: 11, weight: .bold))
                }
                .foregroundStyle(
                    LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                )
                .frame(width: premiumColumnWidth)
            }
            .padding(.vertical, 8)

            ForEach(premiumComparisonRows) { row in
                Divider().overlay(Color.white.opacity(0.1))
                HStack(spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: row.icon)
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.7))
                            .frame(width: 20)
                        Text(row.title)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                    }
                    Spacer(minLength: 4)
                    Text(row.free)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.45))
                        .frame(width: freeColumnWidth)
                    Group {
                        if row.premiumIsCheck {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 16))
                                .foregroundStyle(
                                    LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                                )
                        } else {
                            Text(row.premium)
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hex: "FFD700"))
                        }
                    }
                    .frame(width: premiumColumnWidth)
                }
                .padding(.vertical, 10)
            }
        }
        .padding(.horizontal, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                )
        )
        .overlay(alignment: .trailing) {
            RoundedRectangle(cornerRadius: 10)
                .fill(
                    LinearGradient(
                        colors: [Color.yellow.opacity(0.12), Color.orange.opacity(0.08)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.yellow.opacity(0.25), lineWidth: 1)
                )
                .frame(width: premiumColumnWidth + 8)
                .padding(.vertical, 4)
                .padding(.trailing, 8)
                .allowsHitTesting(false)
        }
    }
}

// MARK: - Plan Selection Card
struct PlanSelectionCard: View {
    let product: Product
    let isSelected: Bool
    let onSelect: () -> Void
    
    private var periodUnit: Product.SubscriptionPeriod.Unit? {
        product.subscription?.subscriptionPeriod.unit
    }
    
    private var labelInfo: (text: String, colors: [Color], icon: String)? {
        guard let unit = periodUnit else { return nil }
        switch unit {
        case .week:
            return ("お試し", [Color.teal, Color.green], "leaf.fill")
        case .month:
            return ("人気", [Color.blue, Color.purple], "heart.fill")
        case .year:
            return ("最もお得", [Color.orange, Color.red], "star.fill")
        default:
            return ("お試し", [Color.teal, Color.green], "leaf.fill")
        }
    }
    
    var body: some View {
        Button(action: {
            generateHapticFeedback()
            onSelect()
        }) {
            HStack(spacing: 14) {
                // Selection indicator
                ZStack {
                    Circle()
                        .stroke(
                            isSelected ?
                            LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom) :
                            LinearGradient(colors: [.white.opacity(0.3), .white.opacity(0.2)], startPoint: .top, endPoint: .bottom),
                            lineWidth: isSelected ? 3 : 2
                        )
                        .frame(width: 26, height: 26)
                    
                    if isSelected {
                        Circle()
                            .fill(
                                LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                            )
                            .frame(width: 16, height: 16)
                    }
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(planLabel)
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                        
                        if let label = labelInfo {
                            HStack(spacing: 3) {
                                Image(systemName: label.icon)
                                    .font(.system(size: 9))
                                Text(label.text)
                                    .font(.system(size: 10, weight: .bold))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(
                                Capsule()
                                    .fill(LinearGradient(colors: label.colors, startPoint: .leading, endPoint: .trailing))
                            )
                        }
                    }
                    
                    Text(savingsText)
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                // Price
                VStack(alignment: .trailing, spacing: 0) {
                    HStack(alignment: .firstTextBaseline, spacing: 2) {
                        Text(formattedPrice)
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                        Text("円")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.white.opacity(0.9))
                    }
                    Text(periodText)
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.6))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        isSelected ?
                        LinearGradient(
                            colors: [Color(hex: "4A3728").opacity(0.9), Color(hex: "2D1F14").opacity(0.95)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ) :
                        LinearGradient(
                            colors: [Color.black.opacity(0.5), Color.black.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(
                        isSelected ?
                        LinearGradient(colors: [.yellow, .orange, .yellow.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing) :
                        LinearGradient(colors: [.white.opacity(0.2), .white.opacity(0.1)], startPoint: .top, endPoint: .bottom),
                        lineWidth: isSelected ? 2.5 : 1
                    )
            )
            .shadow(color: isSelected ? .orange.opacity(0.3) : .clear, radius: 8, x: 0, y: 4)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var planLabel: String {
        guard let unit = periodUnit else { return "プラン" }
        switch unit {
        case .week: return "週間プラン"
        case .month: return "月額プラン"
        case .year: return "年額プラン"
        default: return "週間プラン"
        }
    }
    
    private var periodText: String {
        guard let unit = periodUnit else { return "" }
        switch unit {
        case .week: return "/週"
        case .month: return "/月"
        case .year: return "/年"
        default: return "/週"
        }
    }
    
    private var savingsText: String {
        let price = NSDecimalNumber(decimal: product.price).doubleValue
        guard let unit = periodUnit, price > 0 else { return "" }
        switch unit {
        case .week:
            return "まずは1週間だけ試したい方に"
        case .month:
            let perDay = Int((price / 30).rounded())
            return "1日あたり約\(perDay)円で使い放題"
        case .year:
            let perMonth = Int((price / 12).rounded())
            return "月あたり約\(perMonth)円・2ヶ月分お得"
        default:
            return ""
        }
    }

    private var formattedPrice: String {
        let value = NSDecimalNumber(decimal: product.price).intValue
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: value)) ?? "\(value)"
    }
}

// MARK: - Main PreView
struct PreView: View {
    let source: PremiumPaywallSource
    @State private var selectedProduct: Product? = nil
    @StateObject private var viewModel = SubscriptionViewModel()
    @EnvironmentObject var appState: AppState
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var audioManager: AudioManager
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var animateGlow = false
    @State private var isPurchasing = false
    @State private var didLogPaywallView = false

    init(
        audioManager: AudioManager,
        source: PremiumPaywallSource = .general
    ) {
        self.audioManager = audioManager
        self.source = source
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient matching the hero image
                LinearGradient(
                    colors: [
                        Color(hex: "87CEEB"), // Sky blue
                        Color(hex: "98D982"), // Light green
                        Color(hex: "7CB342")  // Green field
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                VStack(spacing: 0){
                    HStack{
                        
                        // Back button overlay
                        Button(action: {
                            generateHapticFeedback()
                            presentationMode.wrappedValue.dismiss()
                            audioManager.playCancelSound()
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 14, weight: .bold))
                                Text("戻る")
                                    .font(.system(size: 14, weight: .bold))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(Color.black.opacity(0.5))
                                    .background(
                                        Capsule()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                    )
                            )
                        }
                        .padding(.leading, 16)
                        .buttonStyle(PlainButtonStyle())
                        Spacer()
                    }
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 0) {
                            // Hero Image - 添付画像を使用
                            // Assets.xcassetsに「PremiumHeroBanner」として追加してください
                            Image("PremiumHeroBanner")
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                            
                            // MARK: - Main Content Card
                            VStack(spacing: 16) {
                                VStack(spacing: 6) {
                                    Text(source.headline)
                                        .font(.system(size: 22, weight: .bold))
                                        .foregroundColor(.white)
                                        .multilineTextAlignment(.center)

                                    Text(source.detail)
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundColor(.white.opacity(0.75))
                                        .multilineTextAlignment(.center)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.top, 16)

                                // Premium Features Section - 無料版との比較表
                                VStack(alignment: .leading, spacing: 10) {
                                    HStack {
                                        Image(systemName: "crown.fill")
                                            .foregroundStyle(
                                                LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                                            )
                                            .font(.system(size: 16))

                                        Text("プレミアム特典")
                                            .font(.system(size: 16, weight: .bold))
                                            .foregroundColor(.white)
                                    }
                                    .padding(.horizontal, 4)

                                    PremiumComparisonTable()
                                }
                                .padding(.top, 16)
                                
                                // Divider
                                Rectangle()
                                    .fill(
                                        LinearGradient(
                                            colors: [.clear, .white.opacity(0.3), .clear],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(height: 1)
                                    .padding(.vertical, 4)
                                
                                // MARK: - Plan Selection
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("プランを選択")
                                        .font(.system(size: 16, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 4)
                                    
                                    if viewModel.products.isEmpty {
                                        // Loading state
                                        HStack {
                                            Spacer()
                                            ProgressView()
                                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                            Text("読み込み中...")
                                                .foregroundColor(.white.opacity(0.7))
                                            Spacer()
                                        }
                                        .padding(.vertical, 30)
                                    } else {
                                        ForEach(sortedProducts(), id: \.id) { product in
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
                                
                                // MARK: - Footer Links
                                VStack(spacing: 10) {
                                    HStack(spacing: 4) {
                                        Text("購入復元は")
                                            .foregroundColor(.white.opacity(0.7))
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
                                            .foregroundColor(.white.opacity(0.7))
                                        NavigationLink(destination: WebView(urlString: "https://support.apple.com/ja-jp/HT202039").appNavigationBackButton()) {
                                            Text("こちら")
                                                .foregroundColor(.cyan)
                                        }
                                    }
                                    .font(.system(size: 13))
                                    
                                    HStack(spacing: 16) {
                                        NavigationLink(destination: TermsOfServiceView()) {
                                            Text("利用規約")
                                                .foregroundColor(.white.opacity(0.6))
                                        }
                                        
                                        Text("・")
                                            .foregroundColor(.white.opacity(0.4))
                                        
                                        NavigationLink(destination: PrivacyView()) {
                                            Text("プライバシーポリシー")
                                                .foregroundColor(.white.opacity(0.6))
                                        }
                                    }
                                    .font(.system(size: 12))
                                }
                                .padding(.top, 12)
                                .padding(.bottom, 30)
                            }
                            .padding(.horizontal, 20)
                            .background(
                                RoundedRectangle(cornerRadius: 24)
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color(hex: "1A1A2E").opacity(0.95),
                                                Color(hex: "16213E").opacity(0.98)
                                            ],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: -10)
                            )
                            .offset(y: -20)
                        }
                    }
                    .ignoresSafeArea(edges: .top)
                }
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                purchaseBar
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text(alertTitle),
                message: Text(alertMessage),
                dismissButton: .default(Text("OK"))
            )
        }
        .onAppear {
            if !didLogPaywallView {
                PremiumAnalytics.logPaywallView(source: source)
                didLogPaywallView = true
            }

            // Glow animation
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                animateGlow = true
            }
            
            // Load products
            Task {
                await viewModel.loadProducts()
                await MainActor.run {
                    // 「人気」バッジ付きの月額プランをデフォルト選択にして、
                    // バッジと選択状態のメッセージを一致させる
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
    }

    private var purchaseBar: some View {
        VStack(spacing: 8) {
            Button(action: purchaseSelectedProduct) {
                HStack(spacing: 10) {
                    if isPurchasing {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: Color(hex: "2D1F14")))
                    } else {
                        Image(systemName: "crown.fill")
                            .font(.system(size: 18))
                    }

                    VStack(spacing: 2) {
                        Text(purchaseButtonTitle)
                            .font(.system(size: 17, weight: .bold))
                        Text("自動更新・いつでも解約できます")
                            .font(.system(size: 11))
                            .opacity(0.8)
                    }
                }
                .foregroundColor(Color(hex: "2D1F14"))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: "FFD700"), Color(hex: "FFA500")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: .orange.opacity(0.5), radius: animateGlow ? 12 : 6, x: 0, y: 4)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.5), lineWidth: 1)
                )
            }
            .buttonStyle(PlainButtonStyle())
            .disabled(selectedProduct == nil || isPurchasing)
            .opacity(selectedProduct == nil ? 0.6 : 1)
            .accessibilityLabel(purchaseButtonTitle)
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .padding(.bottom, 8)
        .background(Color(hex: "16213E").opacity(0.98))
        .overlay(alignment: .top) {
            Divider().overlay(Color.white.opacity(0.2))
        }
    }

    private var purchaseButtonTitle: String {
        guard let product = selectedProduct else {
            return "プランを選択してください"
        }
        return "\(periodLabel(for: product))\(product.displayPrice)で始める"
    }

    private func periodLabel(for product: Product) -> String {
        switch product.subscription?.subscriptionPeriod.unit {
        case .week: return "週額"
        case .month: return "月額"
        case .year: return "年額"
        default: return ""
        }
    }

    private func purchaseSelectedProduct() {
        guard let product = selectedProduct, !isPurchasing else { return }
        generateHapticFeedback()
        isPurchasing = true
        PremiumAnalytics.logPurchaseStart(product: product, source: source)

        Task {
            do {
                try await viewModel.purchaseProduct(product)
                PremiumAnalytics.logPurchaseSuccess(product: product, source: source)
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
    
    // MARK: - Helper Functions
    private func isSmallDevice() -> Bool {
        return UIScreen.main.bounds.width < 390
    }
    
    private func sortedProducts() -> [Product] {
        sortProductsByPeriod(viewModel.products)
    }
}

func sortProductsByPeriod(_ products: [Product]) -> [Product] {
    let order: [Product.SubscriptionPeriod.Unit: Int] = [
        .week: 0,
        .month: 1,
        .year: 2
    ]
    return products.sorted { product1, product2 in
        let priority1 = order[product1.subscription?.subscriptionPeriod.unit ?? .day] ?? 0
        let priority2 = order[product2.subscription?.subscriptionPeriod.unit ?? .day] ?? 0
        return priority1 < priority2
    }
}

// MARK: - Preview
struct PreView_Previews: PreviewProvider {
    static var previews: some View {
        PreView(audioManager: AudioManager())
    }
}
