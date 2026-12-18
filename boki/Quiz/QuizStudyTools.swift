import SwiftUI
import PencilKit

/// 問題を離れるまで、閉じてもメモと計算の途中経過を残す。
struct QuizStudyTools: View {
    let question: QuizQuestion
    let index: Int
    var onPresentation: (Bool) -> Void = { _ in }

    var body: some View {
        StudyToolsLauncher(question: question, onPresentation: onPresentation)
            .id(index)
            .id(question.id ?? question.question)
    }
}

enum StudyTool: String, Identifiable, CaseIterable {
    case note = "メモ"
    case calculator = "電卓"
    var id: String { rawValue }
    var symbol: String { self == .note ? "pencil.tip" : "plus.forwardslash.minus" }
}

private struct StudyToolsLauncher: View {
    let question: QuizQuestion
    let onPresentation: (Bool) -> Void
    @StateObject private var note = MathScratchpadModel()
    @State private var calculator = QuizCalculator()
    @State private var presented: StudyTool?

    var body: some View {
        StudyToolButtons(hasNote: !note.isEmpty, open: open)
        .anchorPreference(key: StudyToolTargetKey.self, value: .bounds) {
            StudyToolTarget(bounds: $0, open: open)
        }
        .sheet(item: $presented, onDismiss: { onPresentation(false) }) { tool in
            StudyToolsSheet(question: question, note: note, calculator: $calculator, tool: tool)
        }
    }
    private func open(_ tool: StudyTool) {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        StudyToolGuide(userID: AuthManager.shared.currentUserId).recordUse()
        presented = tool
        onPresentation(true)
    }
}

struct StudyToolButtons: View {
    @Environment(\.insidePracticePanel) private var inQuestionPanel
    let hasNote: Bool
    let open: (StudyTool) -> Void

    var body: some View {
        HStack(spacing: 4) {
            ForEach(StudyTool.allCases) { tool in
                Button { open(tool) } label: {
                    VStack(spacing: 1) {
                        Image(systemName: tool.symbol).font(.system(size: 16, weight: .bold))
                        Text(tool.rawValue).font(.system(size: 10, weight: .bold))
                    }
                    .foregroundStyle(Color(red: 0.15, green: 0.22, blue: 0.34))
                    .frame(width: 44, height: 44)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(inQuestionPanel ? 0 : 0.16), radius: 4, y: 2)
                    .overlay(alignment: .topTrailing) {
                        if tool == .note && hasNote {
                            Circle().fill(.blue).frame(width: 10, height: 10)
                                .overlay(Circle().stroke(.white, lineWidth: 2))
                                .padding(.top, inQuestionPanel ? 6 : 0)
                        }
                    }
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tool.rawValue + "を開く")
                .accessibilityIdentifier(tool == .note ? "quiz.scratchpad" : "quiz.calculator")
            }
        }
        .fixedSize()
    }
}

private struct StudyToolsSheet: View {
    let question: QuizQuestion
    let note: MathScratchpadModel
    @Binding var calculator: QuizCalculator
    @State var tool: StudyTool
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Picker("学習ツール", selection: $tool) {
                    ForEach(StudyTool.allCases) { item in
                        Text(item.rawValue).tag(item)
                    }
                }
                .pickerStyle(.segmented)
                .frame(maxWidth: 240)
                Spacer()
                Button("閉じる") { dismiss() }
                    .font(.headline).frame(minHeight: 44)
                    .accessibilityIdentifier("quiz.tools.close")
            }
            .padding(.horizontal, 16)
            GeometryReader { proxy in
                let wide = proxy.size.width > proxy.size.height * 1.3
                let layout = wide ? AnyLayout(HStackLayout(spacing: 10)) : AnyLayout(VStackLayout(spacing: 10))
                layout {
                    reading
                        .frame(width: wide ? proxy.size.width * 0.4 : nil,
                               height: wide ? nil : max(72, min(proxy.size.height * 0.42, proxy.size.height - 330)))
                    Group {
                        if tool == .note {
                            MathScratchpadSheet(model: note)
                        } else {
                            StudyCalculatorView(calculator: $calculator)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
        .padding(.vertical, 10)
        .background(Color(white: 0.96).ignoresSafeArea())
        .presentationDragIndicator(.visible)
        .preferredColorScheme(.light)
    }

    private var reading: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(verbatim: question.question).font(.body.weight(.medium)).lineSpacing(4)
                Divider()
                ForEach(question.choices.indices, id: \.self) { index in
                    HStack(alignment: .top) {
                        Text("\(index + 1)").bold().foregroundStyle(.blue)
                        Text(verbatim: question.choices[index])
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
        }
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .padding(.horizontal, 8)
        .accessibilityIdentifier("quiz.tools.question")
    }
}

private struct StudyCalculatorView: View {
    @Binding var calculator: QuizCalculator
    private let rows = [
        ["AC", "⌫", "%", "÷"], ["7", "8", "9", "×"], ["4", "5", "6", "−"],
        ["1", "2", "3", "+"], ["±", "0", ".", "="]
    ]
    private let blue = Color(red: 0.13, green: 0.42, blue: 0.86)

    var body: some View {
        VStack(spacing: 5) {
            HStack {
                Menu {
                    ForEach(calculator.history.indices.reversed(), id: \.self) { i in
                        Text(verbatim: calculator.history[i])
                    }
                } label: {
                    Image(systemName: "clock.arrow.circlepath").font(.title2)
                        .frame(width: 44, height: 44)
                }
                .accessibilityLabel("計算履歴")
                .disabled(calculator.history.isEmpty)
                VStack(alignment: .trailing, spacing: 0) {
                    Text(verbatim: calculator.expression).font(.caption).foregroundStyle(.secondary)
                    Text(verbatim: calculator.display)
                        .font(.system(size: 32, weight: .semibold, design: .rounded))
                        .accessibilityIdentifier("quiz.calculator.display")
                }
                .monospacedDigit().lineLimit(1).minimumScaleFactor(0.45)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 6)
            }
            ForEach(rows.indices, id: \.self) { row in
                HStack(spacing: 6) {
                    ForEach(rows[row], id: \.self) { key in
                        let isOperation = key == rows[row].last
                        Button {
                            calculator.press(key)
                        } label: {
                            Text(verbatim: key)
                                .font(.system(size: 22, weight: .semibold, design: .rounded))
                                .foregroundStyle(isOperation ? .white : Color.primary)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(isOperation ? blue : (row == 0 ? blue.opacity(0.13) : .white),
                                            in: RoundedRectangle(cornerRadius: 14))
                        }
                        .accessibilityLabel(key == "⌫" ? "一桁消す" : key == "AC" ? "計算をクリア" : key)
                        .accessibilityIdentifier("quiz.calculator." + key)
                    }
                }
            }
        }
        .buttonStyle(.plain)
        .frame(maxWidth: 520, maxHeight: 420)
        .padding(.horizontal, 12)
    }
}

#if DEBUG
private struct StudyToolsPreviews: PreviewProvider {
    static let sample = QuizQuestion(question: "12,000円の15%はいくらか。", choices: ["1,200円", "1,800円", "2,000円"], correctAnswerIndex: 1, explanation: "")
    static var previews: some View {
        ForEach(StudyTool.allCases) { tool in
            StudyToolsSheet(question: sample, note: MathScratchpadModel(), calculator: .constant(QuizCalculator()), tool: tool)
        }
    }
}
#endif

// 中学クエストと同じ方眼、ペン、消しゴム、取り消し履歴。
private final class MathScratchpadModel: ObservableObject {
    enum Tool: Equatable {
        case pen(Color)
        case eraser
    }

    static let penColors: [Color] = [
        Color(red: 0.16, green: 0.18, blue: 0.24),
        Color(red: 0.86, green: 0.20, blue: 0.24),
        Color(red: 0.13, green: 0.42, blue: 0.86)
    ]

    @Published var drawing = PKDrawing()
    @Published var tool: Tool = .pen(MathScratchpadModel.penColors[0])
    @Published private(set) var history: [PKDrawing] = []

    var isEmpty: Bool { drawing.strokes.isEmpty }
    var canUndo: Bool { !history.isEmpty }

    /// キャンバスで線が追加・消去されたときに呼ぶ。直前の状態を取り消し用に残す。
    func commit(_ newDrawing: PKDrawing) {
        guard newDrawing != drawing else { return }
        history.append(drawing)
        if history.count > 50 { history.removeFirst() }
        drawing = newDrawing
    }

    func undo() {
        guard let previous = history.popLast() else { return }
        drawing = previous
    }

    func clear() {
        guard !isEmpty else { return }
        commit(PKDrawing())
    }

}

private struct MathScratchpadSheet: View {
    @ObservedObject var model: MathScratchpadModel

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Color.white
                ScratchpadGrid()
                    .allowsHitTesting(false)
                ScratchpadCanvas(model: model)
            }
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(Color(red: 0.13, green: 0.42, blue: 0.86).opacity(0.45), lineWidth: 2)
            )
            .padding(.horizontal, 8)
            ScratchpadToolbar(model: model)
        }
    }
}

private struct ScratchpadGrid: View {
    var body: some View {
        Canvas { context, size in
            let spacing: CGFloat = 24
            var path = Path()
            var x: CGFloat = spacing
            while x < size.width {
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x, y: size.height))
                x += spacing
            }
            var y: CGFloat = spacing
            while y < size.height {
                path.move(to: CGPoint(x: 0, y: y))
                path.addLine(to: CGPoint(x: size.width, y: y))
                y += spacing
            }
            context.stroke(path, with: .color(Color(red: 0.13, green: 0.42, blue: 0.86).opacity(0.12)), lineWidth: 0.5)
        }
    }
}

private struct ScratchpadToolbar: View {
    @ObservedObject var model: MathScratchpadModel

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 10) {
                drawingTools
                Divider().frame(height: 26)
                editingTools
            }
            .fixedSize(horizontal: true, vertical: false)

            VStack(spacing: 6) {
                HStack(spacing: 10) { drawingTools }
                HStack(spacing: 10) {
                    editingTools
                }
            }
        }
        .foregroundColor(Color("fontGray"))
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 4)
        )
        .padding(.horizontal, 8)
    }

    @ViewBuilder
    private var drawingTools: some View {
        ForEach(MathScratchpadModel.penColors.indices, id: \.self) { index in
            let color = MathScratchpadModel.penColors[index]
            toolButton(isSelected: model.tool == .pen(color)) {
                model.tool = .pen(color)
            } label: {
                Circle()
                    .fill(color)
                    .frame(width: 22, height: 22)
            }
            .accessibilityLabel(["黒ペン", "赤ペン", "青ペン"][index])
        }

        toolButton(isSelected: model.tool == .eraser) {
            model.tool = .eraser
        } label: {
            Image(systemName: "eraser")
                .font(.system(size: 18, weight: .semibold))
        }
        .accessibilityLabel("消しゴム")
    }

    @ViewBuilder
    private var editingTools: some View {
        toolButton(isSelected: false) {
            model.undo()
        } label: {
            Image(systemName: "arrow.uturn.backward")
                .font(.system(size: 17, weight: .semibold))
        }
        .disabled(!model.canUndo)
        .opacity(model.canUndo ? 1 : 0.35)
        .accessibilityLabel("ひとつ戻す")

        toolButton(isSelected: false) {
            model.clear()
        } label: {
            Image(systemName: "trash")
                .font(.system(size: 17, weight: .semibold))
        }
        .disabled(model.isEmpty)
        .opacity(model.isEmpty ? 0.35 : 1)
        .accessibilityLabel("すべて消す")
    }

    private func toolButton<Label: View>(
        isSelected: Bool,
        action: @escaping () -> Void,
        @ViewBuilder label: () -> Label
    ) -> some View {
        Button(action: action) {
            label()
                .frame(width: 40, height: 40)
                .background(
                    Circle().fill(isSelected ? Color(red: 0.13, green: 0.42, blue: 0.86).opacity(0.16) : Color.clear)
                )
                .overlay(
                    Circle().stroke(isSelected ? Color(red: 0.13, green: 0.42, blue: 0.86) : Color.clear, lineWidth: 2)
                )
        }
    }
}

private struct ScratchpadCanvas: UIViewRepresentable {
    @ObservedObject var model: MathScratchpadModel

    func makeCoordinator() -> Coordinator {
        Coordinator(model: model)
    }

    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        canvas.backgroundColor = .clear
        canvas.isOpaque = false
        canvas.drawingPolicy = .anyInput
        canvas.isScrollEnabled = false
        // ダークモードでもインクの色を反転させない。
        canvas.overrideUserInterfaceStyle = .light
        canvas.drawing = model.drawing
        canvas.tool = pkTool(for: model.tool)
        canvas.delegate = context.coordinator
        return canvas
    }

    func updateUIView(_ canvas: PKCanvasView, context: Context) {
        context.coordinator.model = model
        if context.coordinator.tool != model.tool {
            context.coordinator.tool = model.tool
            canvas.tool = pkTool(for: model.tool)
        }
        if canvas.drawing != model.drawing {
            context.coordinator.isApplyingModel = true
            canvas.drawing = model.drawing
            context.coordinator.isApplyingModel = false
        }
    }

    private func pkTool(for tool: MathScratchpadModel.Tool) -> PKTool {
        switch tool {
        case .pen(let color):
            return PKInkingTool(.pen, color: UIColor(color), width: 4)
        case .eraser:
            return PKEraserTool(.bitmap)
        }
    }

    final class Coordinator: NSObject, PKCanvasViewDelegate {
        var model: MathScratchpadModel
        var tool: MathScratchpadModel.Tool
        var isApplyingModel = false

        init(model: MathScratchpadModel) {
            self.model = model
            tool = model.tool
        }

        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            guard !isApplyingModel else { return }
            let drawing = canvasView.drawing
            // 描画中の更新サイクルで @Published を書き換えないよう次のループへ回す。
            DispatchQueue.main.async { [model] in
                model.commit(drawing)
            }
        }
    }
}
