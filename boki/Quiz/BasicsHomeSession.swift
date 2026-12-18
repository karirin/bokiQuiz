#if DEBUG || BASICS_COURSE
import SwiftUI
import WebKit

// IT版 App/HomeH1/HomeLessonStage.swift のうち、コースとホームをつなぐ状態だけを移植したもの。
// 簿記版の第1段階ではホームにコースを埋め込む表示（HomeLessonStage）は使わず、メニューから開く。
/// Read-only projection of the course. The page owns admission, saves and retries.
struct HomeLesson: Decodable {
    let area, title, stamina, state: String
    let number, done, count: Int
    let staminaCount, staminaCapacity: Int?
    let next: String?
    let returning: Bool?
    var action: String {
        switch state {
        case "resume": return "続きから"
        case "done": return "復習する"
        case "preview": return "エリアを選ぶ"
        default: return "挑戦する"
        }
    }
    var invitation: String {
        switch state {
        case "resume": return "続きからやってみる？"
        case "done": return "もう一度やってみる？"
        case "preview": return "ほかのエリアも見てみる？"
        default: return "いっしょに挑戦してみる？"
        }
    }
}

@MainActor
final class BasicsHomeSession: ObservableObject {
    enum Action: String { case start, tutorial, map, areas, stamina, next }
    @Published private(set) var lesson: HomeLesson?
    @Published private(set) var expanded = false
    @Published private(set) var tutorialFinished = false
    @Published private(set) var tutorialRevealed = false
    var returning: Bool { expanded && lesson?.returning == true }
    weak var page: WKWebView?
    var companionFrame = CGRect.zero

    func reset() {
        page = nil
        tutorialRevealed = false
        lesson = nil
        expanded = false
    }

    func receive(_ body: Any, in view: WKWebView) {
        page = view
        if body as? String == "tutorialReveal" {
            tutorialRevealed = true
        } else if body as? String == "tutorialFinished" {
            tutorialFinished = true
        } else if body as? String == "expanded" {
            expanded = true
        } else if let data = body as? String,
                  let item = try? JSONDecoder().decode(HomeLesson.self, from: Data(data.utf8)) {
            if item.returning == true {
                withAnimation(.easeOut(duration: 0.24)) { lesson = item }
            } else {
                lesson = item
                tutorialRevealed = false
                expanded = false
            }
        }
    }

    func send(_ action: Action) {
        guard let page, !expanded else { return }
        // HomeStageView aligns the square artwork to the bottom of a taller stage.
        let artwork = CGRect(x: companionFrame.minX, y: companionFrame.maxY - companionFrame.width,
                             width: companionFrame.width, height: companionFrame.width)
        let rect = page.convert(artwork, from: nil)
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        page.callAsyncJavaScript("window.openFromHome(action, origin)",
            arguments: ["action": action.rawValue, "origin": [rect.midX, rect.midY, rect.width]],
            in: nil, in: .page, completionHandler: nil)
    }
}

struct OpeningLessonAnchor: PreferenceKey {
    static var defaultValue: Anchor<CGRect>? { nil }
    static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) {
        value = nextValue() ?? value
    }
}
#endif
