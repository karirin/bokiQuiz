import SwiftUI

struct BokiStudyCardItem {
    let title: String
    let subtitle: String
    let colors: [Color]
}

enum BokiStudyCardSize {
    case compact
    case regular
}

enum BokiStudyPalette {
    static let mint = [
        Color(red: 0.22, green: 0.67, blue: 0.64),
        Color(red: 0.41, green: 0.89, blue: 0.50)
    ]
    static let cyan = [
        Color(red: 0.39, green: 0.66, blue: 0.96),
        Color(red: 0.35, green: 0.84, blue: 0.92)
    ]
    static let peach = [
        Color(red: 0.92, green: 0.47, blue: 0.63),
        Color(red: 0.99, green: 0.89, blue: 0.41)
    ]
    static let lavender = [
        Color(red: 0.60, green: 0.53, blue: 0.84),
        Color(red: 0.92, green: 0.72, blue: 0.86)
    ]
    static let blush = [
        Color(red: 0.96, green: 0.60, blue: 0.62),
        Color(red: 0.95, green: 0.77, blue: 0.87)
    ]
    static let review = [
        Color(red: 0.73, green: 0.45, blue: 0.81),
        Color(red: 0.86, green: 0.29, blue: 0.40)
    ]
    static let inactive = [
        Color(red: 0.78, green: 0.79, blue: 0.84),
        Color(red: 0.69, green: 0.71, blue: 0.77)
    ]
}

struct BokiStudyBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.97, blue: 1.00),
                    Color(red: 0.99, green: 0.99, blue: 1.00)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(Color(red: 0.69, green: 0.72, blue: 0.93).opacity(0.13))
                .frame(width: 420, height: 420)
                .offset(x: -210, y: -130)

            Circle()
                .fill(Color(red: 0.77, green: 0.74, blue: 0.95).opacity(0.12))
                .frame(width: 340, height: 340)
                .offset(x: 210, y: 520)
        }
        .ignoresSafeArea()
    }
}

struct BokiStudyHeader: View {
    let title: String
    let onBack: () -> Void

    var body: some View {
        ZStack {
            Text(title)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(.black)

            HStack {
                Button(action: onBack) {
                    HStack(spacing: 8) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                        Text("戻る")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    .foregroundColor(Color(red: 0.10, green: 0.67, blue: 0.64))
                }
                .buttonStyle(.plain)

                Spacer()
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 10)
        .padding(.bottom, 18)
        .background(Color.white.opacity(0.84))
    }
}

struct BokiStudyIntroText: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 18, weight: .semibold))
            .foregroundColor(Color.gray.opacity(0.85))
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.top, 18)
            .padding(.bottom, 8)
    }
}

struct BokiStudySectionHeader: View {
    let icon: String
    let title: String
    let accent: Color

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 4, style: .continuous)
                .fill(accent)
                .frame(width: 8, height: 48)

            Image(systemName: icon)
                .font(.system(size: 28, weight: .semibold))
                .foregroundColor(accent)

            Text(title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(Color.gray.opacity(0.85))

            Spacer()
        }
        .padding(.horizontal, 8)
    }
}

struct BokiStudyCard: View {
    let item: BokiStudyCardItem
    var size: BokiStudyCardSize = .regular

    private var titleFontSize: CGFloat {
        size == .compact ? 20 : 22
    }

    private var subtitleFontSize: CGFloat {
        size == .compact ? 13 : 14
    }

    private var arrowFontSize: CGFloat {
        size == .compact ? 17 : 19
    }

    private var horizontalPadding: CGFloat {
        size == .compact ? 18 : 22
    }

    private var cardHeight: CGFloat {
        size == .compact ? 70 : 104
    }

    private var cornerRadius: CGFloat {
        size == .compact ? 18 : 26
    }

    private var shadowRadius: CGFloat {
        size == .compact ? 10 : 14
    }

    private var shadowOffsetY: CGFloat {
        size == .compact ? 6 : 8
    }

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.system(size: titleFontSize, weight: .bold))
                    .foregroundColor(.white)

                Text(item.subtitle)
                    .font(.system(size: subtitleFontSize, weight: .semibold))
                    .foregroundColor(.white.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: arrowFontSize, weight: .bold))
                .foregroundColor(.white.opacity(0.72))
        }
        .padding(.horizontal, horizontalPadding)
        .frame(maxWidth: .infinity, minHeight: cardHeight, maxHeight: cardHeight, alignment: .leading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: item.colors,
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .shadow(color: item.colors.last?.opacity(0.16) ?? .clear, radius: shadowRadius, x: 0, y: shadowOffsetY)
    }
}

struct BokiStudyReviewCard: View {
    let title: String
    let isLoading: Bool
    let isPremiumLocked: Bool
    let isAvailable: Bool
    var size: BokiStudyCardSize = .regular

    private var cardColors: [Color] {
        if isAvailable || isPremiumLocked {
            return BokiStudyPalette.review
        }
        return BokiStudyPalette.inactive
    }

    private var contentSpacing: CGFloat {
        size == .compact ? 12 : 14
    }

    private var iconCircleSize: CGFloat {
        size == .compact ? 40 : 56
    }

    private var iconFontSize: CGFloat {
        size == .compact ? 18 : 22
    }

    private var titleFontSize: CGFloat {
        size == .compact ? 17 : 20
    }

    private var premiumSpacing: CGFloat {
        size == .compact ? 3 : 6
    }

    private var premiumFontSize: CGFloat {
        size == .compact ? 12 : 14
    }

    private var horizontalPadding: CGFloat {
        size == .compact ? 18 : 22
    }

    private var cardHeight: CGFloat {
        size == .compact ? 70 : 96
    }

    private var cornerRadius: CGFloat {
        size == .compact ? 18 : 26
    }

    private var shadowRadius: CGFloat {
        size == .compact ? 10 : 14
    }

    private var shadowOffsetY: CGFloat {
        size == .compact ? 6 : 8
    }

    var body: some View {
        HStack(spacing: contentSpacing) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.16))
                    .frame(width: iconCircleSize, height: iconCircleSize)

                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(1.0)
                } else {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: iconFontSize, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))
                }
            }

            Text(title)
                .font(.system(size: titleFontSize, weight: .bold))
                .foregroundColor(.white)

            Spacer()

            if isPremiumLocked {
                VStack(spacing: premiumSpacing) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: iconFontSize, weight: .bold))
                    Text("Premium")
                        .font(.system(size: premiumFontSize, weight: .bold))
                }
                .foregroundColor(Color(red: 1.0, green: 0.84, blue: 0.20))
            } else {
                Image(systemName: "chevron.right")
                    .font(.system(size: iconFontSize, weight: .bold))
                    .foregroundColor(.white.opacity(0.72))
            }
        }
        .padding(.horizontal, horizontalPadding)
        .frame(maxWidth: .infinity, minHeight: cardHeight, maxHeight: cardHeight, alignment: .leading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: cardColors,
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .opacity(isAvailable || isPremiumLocked ? 1.0 : 0.82)
        .shadow(color: cardColors.last?.opacity(0.16) ?? .clear, radius: shadowRadius, x: 0, y: shadowOffsetY)
    }
}

struct BokiStudyBoostButton: View {
    let isEnabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: isEnabled ? [
                                Color(red: 1.00, green: 0.84, blue: 0.25),
                                Color(red: 1.00, green: 0.66, blue: 0.20)
                            ] : [
                                Color(red: 0.83, green: 0.84, blue: 0.88),
                                Color(red: 0.74, green: 0.76, blue: 0.81)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 132, height: 132)

                VStack(spacing: 3) {
                    Text("動画視聴で")
                    Text("経験値とコインが")
                    Text("2倍に")
                        .font(.system(size: 22, weight: .bold))
                }
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.white.opacity(isEnabled ? 0.98 : 0.78))
                .multilineTextAlignment(.center)
            }
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
        .shadow(color: isEnabled ? Color.yellow.opacity(0.55) : Color.clear, radius: 24, x: 0, y: 10)
    }
}
