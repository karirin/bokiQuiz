import SwiftUI

struct BokiTutorialSpotlightOverlay: View {
    let highlightRect: CGRect
    let stepNumber: Int
    let message: String
    let subtitle: String
    let onSkip: () -> Void

    private let spotlightCornerRadius: CGFloat = 18
    private let spotlightHorizontalPadding: CGFloat = 0
    private let spotlightVerticalPadding: CGFloat = 2
    private let spotlightYOffset: CGFloat = 0

    private var isSmallDevice: Bool {
        UIScreen.main.bounds.width < 390
    }

    var body: some View {
        ZStack {
            // Dark overlay with cutout
            GeometryReader { geometry in
                let origin = geometry.frame(in: .global).origin
                let localX = highlightRect.midX - origin.x
                let localY = highlightRect.midY - origin.y + spotlightYOffset
                let cutoutWidth = max(highlightRect.width + spotlightHorizontalPadding, 0)
                let cutoutHeight = max(highlightRect.height + spotlightVerticalPadding, 0)

                Color.black.opacity(0.6)
                    .overlay(
                        RoundedRectangle(cornerRadius: spotlightCornerRadius, style: .continuous)
                            .frame(width: cutoutWidth, height: cutoutHeight)
                            .position(x: localX, y: localY)
                            .blendMode(.destinationOut)
                    )
                    .compositingGroup()
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)

            // Message card below the highlighted element
            VStack(alignment: .leading, spacing: 0) {
                Spacer()
                    .frame(height: max(highlightRect.maxY + 16, 200))

                VStack(spacing: 10) {
                    // STEP badge
                    HStack {
                        Text("STEP \(stepNumber)")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(
                                LinearGradient(
                                    colors: [Color(hex: "11998e"), Color(hex: "38ef7d")],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(Capsule())
                        Spacer()
                    }

                    // Hand tap icon
                    HStack {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "11998e"), Color(hex: "38ef7d")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 44, height: 44)
                            Image(systemName: "hand.tap.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        }
                        Spacer()
                    }

                    // Main message
                    Text(message)
                        .font(.system(size: isSmallDevice ? 16 : 17, weight: .bold))
                        .foregroundColor(Color("fontGray"))
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // Subtitle
                    Text(subtitle)
                        .font(.system(size: isSmallDevice ? 12 : 13))
                        .foregroundColor(Color("fontGray").opacity(0.7))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(isSmallDevice ? 18 : 22)
                .background(Color("Color2"))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(color: .black.opacity(0.18), radius: 14, y: 6)
                .padding(.horizontal, 20)

                Spacer()
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)

            // Skip button (bottom left, modern capsule)
            VStack {
                Spacer()
                HStack {
                    Button(action: onSkip) {
                        HStack(spacing: 6) {
                            Image(systemName: "forward.fill")
                                .font(.system(size: 13))
                            Text("スキップ")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(Color.white.opacity(0.2))
                        .clipShape(Capsule())
                    }
                    .padding(.leading, 20)
                    .padding(.bottom, 40)

                    Spacer()
                }
            }
            .ignoresSafeArea()
        }
    }
}
