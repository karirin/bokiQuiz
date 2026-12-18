import SwiftUI

/// ホームのダンジョン、学習、動画とショートカット。
/// 画像の入口はすべて同じ絵のボタン（HomeModeTile）を使う。
struct HomeActionRow: View {
    let missionBadgeCount: Int
    let openDungeon: () -> Void
    let openLearningMode: () -> Void
    let openGacha: () -> Void
    let openMission: () -> Void
    let openMenu: () -> Void
    var openLearningVideos: (() -> Void)? = nil

    private static let spacing: CGFloat = 8
    private static let smallButtonAspectRatio: CGFloat = 1.9

    var body: some View {
        VStack(spacing: Self.spacing) {
            HStack(spacing: Self.spacing) {
                HomeModeTile(
                    title: "ダンジョン",
                    artworkName: "HomeDungeonButtonLandscapeV2",
                    artworkContentBounds: CGRect(x: 11.0 / 1728, y: 31.0 / 910,
                                                 width: 1706.0 / 1728, height: 838.0 / 910),
                    stretchesArtworkToFrame: true,
                    action: openDungeon
                )

                HomeModeTile(
                    title: "学習モード",
                    artworkName: "HomeTrainingButtonLandscapeV2",
                    artworkContentBounds: CGRect(x: 8.0 / 1728, y: 6.0 / 910,
                                                 width: 1712.0 / 1728, height: 881.0 / 910),
                    stretchesArtworkToFrame: true,
                    action: openLearningMode
                )
                .learningTourTarget(.home)
                .accessibilityIdentifier("learningTour.openLearningMode")
            }

            if let openLearningVideos {
                HomeModeTile(
                    title: "動画で見る",
                    artworkName: "HomeLearningVideoButton",
                    aspectRatio: 6,
                    artworkVerticalPadding: 2,
                    artworkContentBounds: CGRect(x: 0, y: 156.0 / 724, width: 1, height: 416.0 / 724),
                    stretchesArtworkToFrame: true,
                    action: openLearningVideos
                )
                .frame(maxWidth: 480)
                .videoFeatureNoticeTarget()
                .accessibilityIdentifier("home.h1.videos")
            }

            HStack(spacing: Self.spacing) {
                artworkButton(title: "ガチャ", artworkName: "HomeGachaButtonIllustrated",
                              badge: 0, action: openGacha)
                    .accessibilityIdentifier("home.h1.gacha")
                artworkButton(title: "ミッション", artworkName: "HomeMissionButtonIllustrated",
                              badge: missionBadgeCount, action: openMission)
                    .accessibilityIdentifier("home.h1.mission")

                menuButton
            }
        }
    }

    /// 文字を含む専用の絵を使い、学習モードと同じファンタジー調にそろえる。
    private func artworkButton(title: String, artworkName: String,
                               badge: Int, action: @escaping () -> Void) -> some View {
        HomeModeTile(
            title: title,
            artworkName: artworkName,
            aspectRatio: Self.smallButtonAspectRatio,
            artworkVerticalPadding: 2,
            artworkContentBounds: CGRect(x: 8.0 / 1728, y: 6.0 / 910,
                                         width: 1712.0 / 1728, height: 881.0 / 910),
            action: action
        )
        .overlay(alignment: .topTrailing) {
            HomeH1Badge(count: badge)
                .offset(x: 4, y: -6)
        }
        .accessibilityLabel(title)
        .accessibilityValue(badge > 0 ? "通知\(badge)件" : "")
    }

    private var menuButton: some View {
        Button(action: openMenu) {
            HStack(spacing: 6) {
                Image(systemName: "square.grid.2x2.fill")
                    .font(.system(size: 18, weight: .bold))
                Text("メニュー")
                    .font(.system(size: 13, weight: .heavy))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 6)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .aspectRatio(Self.smallButtonAspectRatio, contentMode: .fit)
            .background(HomeH1Palette.ink, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .buttonStyle(PressedEffectStyle())
        .accessibilityLabel("メニュー")
        .accessibilityIdentifier("home.h1.menu")
    }
}

#Preview("通常ボタン") {
    HomeActionRow(missionBadgeCount: 2, openDungeon: {}, openLearningMode: {},
                  openGacha: {}, openMission: {}, openMenu: {}, openLearningVideos: {})
        .padding(12)
        .background(Color(hex: "BFE6FF"))
}
