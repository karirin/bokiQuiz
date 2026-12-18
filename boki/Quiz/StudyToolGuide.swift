import Foundation

/// 回答数は前回の表示から数える。各アプリの端末内で利用者ごとに保存する。
struct StudyToolGuide {
    enum Notice { case introduction, reminder }

    private static let intervals = [20, 60, 180]
    private let defaults: UserDefaults
    private let key: String

    init(userID: String?, defaults: UserDefaults = .standard) {
        self.defaults = defaults
        key = "studyToolGuide.v1." + (userID.map { "user." + $0 } ?? "guest")
    }

    private struct Progress: Codable {
        var displays = 0
        var answers = 0
        var used = false

        var nextInterval: Int? {
            guard !used, StudyToolGuide.intervals.indices.contains(displays - 1) else { return nil }
            return StudyToolGuide.intervals[displays - 1]
        }
    }

    private var progress: Progress {
        get {
            guard let data = defaults.data(forKey: key),
                  let value = try? JSONDecoder().decode(Progress.self, from: data) else { return Progress() }
            return value
        }
        nonmutating set { defaults.set(try? JSONEncoder().encode(newValue), forKey: key) }
    }

    func beginPractice() -> Notice? {
        var state = progress
        guard !state.used else { return nil }
        if state.displays > 0 {
            guard let interval = state.nextInterval, state.answers >= interval else { return nil }
        }
        state.displays += 1
        state.answers = 0
        progress = state
        return state.displays == 1 ? .introduction : .reminder
    }

    func recordAnswer() {
        var state = progress
        guard let interval = state.nextInterval, state.answers < interval else { return }
        state.answers += 1
        progress = state
    }

    func recordUse() {
        guard !progress.used else { return }
        progress = Progress(used: true)
    }
}

#if os(iOS)
import SwiftUI

struct StudyToolTarget {
    let bounds: Anchor<CGRect>
    let open: (StudyTool) -> Void
}

struct StudyToolTargetKey: PreferenceKey {
    static var defaultValue: StudyToolTarget? { nil }
    static func reduce(value: inout StudyToolTarget?, nextValue: () -> StudyToolTarget?) {
        value = nextValue() ?? value
    }
}

struct StudyToolGuideModifier: ViewModifier {
    let ready: Bool
    let userID: String?
    @Binding var notice: StudyToolGuide.Notice?
    @State private var checked = false

    func body(content: Content) -> some View {
        content
            .allowsHitTesting(notice == nil)
            .accessibilityHidden(notice != nil)
            .overlayPreferenceValue(StudyToolTargetKey.self) { target in
                if let target {
                    GeometryReader { proxy in
                        let frame = proxy[target.bounds]
                        let visible = frame.midY > 0 && frame.midY < proxy.size.height
                        ZStack(alignment: .topLeading) {
                            Color.clear.allowsHitTesting(false)
                            if let notice, visible {
                                StudyToolCallout(notice: notice, frame: frame, size: proxy.size,
                                    open: { tool in
                                        self.notice = nil
                                        target.open(tool)
                                    }, dismiss: { self.notice = nil })
                            }
                        }
                        .task(id: ready && visible) {
                            guard ready, visible, !checked, !Task.isCancelled else { return }
                            checked = true
                            notice = StudyToolGuide(userID: userID).beginPractice()
                        }
                        .onChange(of: visible) { if !$0 { notice = nil } }
                    }
                    .onDisappear { notice = nil }
                }
            }
    }
}

private struct StudyToolCallout: View {
    let notice: StudyToolGuide.Notice
    let frame: CGRect
    let size: CGSize
    let open: (StudyTool) -> Void
    let dismiss: () -> Void

    private let ink = Color(red: 0.10, green: 0.18, blue: 0.29)
    private let blue = Color(red: 0.13, green: 0.42, blue: 0.86)
    private var isFirst: Bool { notice == .introduction }

    var body: some View {
        let width = max(1, min(size.width - 28, isFirst ? 360 : 262))
        let left = max(14, min(size.width - width - 14, frame.midX - width / 2))
        let top = max(14, min(frame.maxY + 22, size.height - 132))
        let height = max(1, size.height - top - 12)
        ZStack(alignment: .topLeading) {
            Color(red: 0.015, green: 0.067, blue: 0.15)
                .opacity(isFirst ? 0.49 : 0.16)
                .ignoresSafeArea()
                .onTapGesture(perform: dismiss)
                .accessibilityHidden(true)
            StudyToolButtons(hasNote: false, open: open)
                .padding(5)
                .background(Color.yellow.opacity(0.16), in: Capsule())
                .overlay(Capsule().strokeBorder(Color.yellow, lineWidth: 2))
                .position(x: frame.midX, y: frame.midY)
            ViewThatFits(in: .vertical) {
                panel.fixedSize(horizontal: false, vertical: true)
                ScrollView { panel }
            }
            .frame(width: width)
            .frame(maxHeight: height, alignment: .top)
            .offset(x: left, y: top)
            RoundedRectangle(cornerRadius: 4)
                .fill(.white).frame(width: 19, height: 19)
                .rotationEffect(.degrees(45))
                .position(x: min(left + width - 26, max(left + 26, frame.midX)), y: top + 4)
                .allowsHitTesting(false)
        }
        .foregroundStyle(ink)
        .environment(\.colorScheme, .light)
        .accessibilityAction(.escape, dismiss)
    }

    @ViewBuilder private var panel: some View {
        Group {
            if isFirst {
                VStack(spacing: 18) {
                    VStack(spacing: 6) {
                        Text("メモと電卓が使えます").font(.title3.weight(.heavy))
                        Text(frame.midX > size.width * 0.6 ? "右上のボタンから開けます" : "画面上部のボタンから開けます").font(.subheadline).foregroundStyle(ink.opacity(0.78))
                    }
                    .multilineTextAlignment(.center)
                    VStack(spacing: 9) {
                        row(.note, symbol: "square.and.pencil", detail: "途中式を手書きできます", tint: .teal)
                        row(.calculator, symbol: "plus.forwardslash.minus", detail: "問題を見ながら計算できます", tint: blue)
                    }
                    Button(action: dismiss) {
                        Text("問題を解く").font(.headline).foregroundStyle(.white)
                            .frame(maxWidth: .infinity, minHeight: 50)
                            .background(blue, in: RoundedRectangle(cornerRadius: 15))
                    }
                    .accessibilityIdentifier("quiz.tools.guide.continue")
                }
                .padding(18)
                .padding(.top, 5)
            } else {
                HStack(spacing: 4) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("メモと電卓はここから").font(.headline)
                        Text("問題を見ながら使えます").font(.footnote).foregroundStyle(ink.opacity(0.78))
                    }
                    Spacer(minLength: 0)
                    Button(action: dismiss) {
                        Image(systemName: "xmark").font(.body.bold()).frame(width: 44, height: 44)
                    }
                    .accessibilityLabel("案内を閉じる")
                    .accessibilityIdentifier("quiz.tools.guide.dismiss")
                }
                .padding(.vertical, 14).padding(.leading, 18).padding(.trailing, 6)
            }
        }
        .buttonStyle(.plain)
        .background(.white, in: RoundedRectangle(cornerRadius: isFirst ? 24 : 18))
        .shadow(color: .black.opacity(0.16), radius: 12, y: 5)
    }

    private func row(_ tool: StudyTool, symbol: String, detail: String, tint: Color) -> some View {
        Button { open(tool) } label: {
            HStack(spacing: 10) {
                Image(systemName: symbol).font(.title3.bold())
                    .foregroundStyle(tint).frame(width: 40, height: 40)
                    .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text(tool.rawValue).font(.headline)
                    Text(detail).font(.footnote).foregroundStyle(ink.opacity(0.78))
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").font(.caption.bold())
            }
            .multilineTextAlignment(.leading)
            .padding(12)
            .background(blue.opacity(0.055), in: RoundedRectangle(cornerRadius: 16))
        }
    }
}
#endif
