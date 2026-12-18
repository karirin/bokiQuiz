import SwiftUI

enum QuizFinisherChoreography {
    static func windUp(strength: Int) -> Double {
        strength >= 5 ? 0.38 : (strength >= 4 ? 0.32 : 0)
    }
}

private struct QuizFinisherPresentationModifier: ViewModifier {
    let impact: QuizAttackImpact?
    let isEnabled: Bool

    @Environment(\.scenePhase) private var scenePhase
    @State private var playback = QuizEffectPlayback()
    @State private var visibleCount: Int?

    private var canPresent: Bool { isEnabled && scenePhase == .active }

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let visibleCount, canPresent {
                    Label("\(visibleCount)問連続正解", systemImage: "star.fill")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.85), in: Capsule())
                        .padding(.top, 24)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
            .task(id: "\(impact?.id.uuidString ?? "").\(canPresent)") {
                visibleCount = nil
                guard let impact, impact.isFinisher,
                      playback.begin(eventID: impact.id.uuidString, isEnabled: canPresent) else { return }
                visibleCount = impact.comboCount
                do {
                    try await Task.sleep(nanoseconds: 650_000_000)
                    visibleCount = nil
                } catch {
                    // A new answer or disappearance cancels the banner.
                }
            }
    }
}

extension View {
    func quizFinisherPresentation(impact: QuizAttackImpact?, isEnabled: Bool = true) -> some View {
        modifier(QuizFinisherPresentationModifier(impact: impact, isEnabled: isEnabled))
    }
}
