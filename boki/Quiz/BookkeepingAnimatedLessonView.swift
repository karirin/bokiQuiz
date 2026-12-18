import SwiftUI

/// The IT lesson card's visual language, with bookkeeping-specific scenes and the real Dentakun artwork.
struct BookkeepingAnimatedLessonView: View {
    let topicID: String
    @State private var playback = BookkeepingLessonPlayback()
    @State private var startedAt = Date()
    @State private var pausedElapsed: TimeInterval = 0
    @State private var hasStarted = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    private var steps: [BookkeepingLessonStep] { BookkeepingLessonAnimation.steps(for: topicID) }
    private var currentIndex: Int { min(playback.index, max(0, steps.count - 1)) }
    private var canAnimate: Bool { playback.isPlaying && !reduceMotion && scenePhase == .active }

    private struct PlaybackKey: Equatable {
        let topic: String
        let step: Int
        let active: Bool
    }

    var body: some View {
        if let lesson = BookkeepingLessonPresentation.lesson(for: topicID), !steps.isEmpty {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Spacer(minLength: 0)
                    Text("\(currentIndex + 1) / \(steps.count)")
                        .font(.caption).monospacedDigit().foregroundStyle(BookkeepingLessonPalette.teal)
                }
                Text(lesson.title).font(.title3.bold()).accessibilityAddTraits(.isHeader)
                TimelineView(.animation(minimumInterval: 1.0 / 24, paused: !canAnimate)) { timeline in
                    let elapsed = pausedElapsed + (canAnimate ? timeline.date.timeIntervalSince(startedAt) : 0)
                    BookkeepingLessonSceneView(topicID: topicID, index: currentIndex, step: steps[currentIndex],
                        cue: lesson.cues[currentIndex], progress: reduceMotion ? 1 : min(1, max(0, elapsed) / 2.2),
                        date: timeline.date, animated: canAnimate)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("仙人姿の電太くんが案内する図。\(steps[currentIndex].left)。\(steps[currentIndex].right)。\(lesson.cues[currentIndex])")

                VStack(alignment: .leading, spacing: 8) {
                    Text(steps[currentIndex].title).font(.headline).foregroundStyle(BookkeepingLessonPalette.teal)
                    Text(steps[currentIndex].detail)
                        .font(.subheadline).lineSpacing(4).fixedSize(horizontal: false, vertical: true)
                        .accessibilityIdentifier("lesson.step.detail")
                }
                .frame(maxWidth: .infinity, minHeight: 112, alignment: .topLeading)

                HStack(spacing: 6) {
                    ForEach(steps.indices, id: \.self) { index in
                        Button { select(index) } label: {
                            VStack(spacing: 6) {
                                Capsule().fill(index <= currentIndex ? BookkeepingLessonPalette.teal : BookkeepingLessonPalette.teal.opacity(0.12))
                                    .frame(height: 4)
                                Text(lesson.labels[index])
                                    .font(.caption2.weight(index == currentIndex ? .bold : .medium))
                                    .foregroundStyle(index == currentIndex ? BookkeepingLessonPalette.teal : BookkeepingLessonPalette.ink)
                            }
                            .frame(maxWidth: .infinity, minHeight: 44).contentShape(Rectangle())
                        }
                        .accessibilityLabel("ステップ\(index + 1)：\(steps[index].title)")
                        .accessibilityAddTraits(index == currentIndex ? [.isSelected] : [])
                        .accessibilityIdentifier("lesson.step.select.\(index)")
                    }
                }
                .buttonStyle(.plain)
                playbackControls
                if currentIndex == steps.count - 1 {
                    Label(lesson.takeaway, systemImage: "lightbulb.fill")
                        .font(.caption.weight(.semibold)).foregroundStyle(BookkeepingLessonPalette.teal)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(12).frame(maxWidth: .infinity, alignment: .leading)
                        .background(BookkeepingLessonPalette.teal.opacity(0.07), in: RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(18)
            .foregroundStyle(BookkeepingLessonPalette.ink)
            .background(.white, in: RoundedRectangle(cornerRadius: 24))
            .overlay(RoundedRectangle(cornerRadius: 24).strokeBorder(BookkeepingLessonPalette.teal.opacity(0.16)))
            .onAppear {
                guard !hasStarted else { return }
                hasStarted = true
                startedAt = Date()
                playback.play(stepCount: steps.count, reducedMotion: reduceMotion)
            }
            .onChange(of: topicID) { _ in
                playback.reset()
                startedAt = Date(); pausedElapsed = 0
                playback.play(stepCount: steps.count, reducedMotion: reduceMotion)
            }
            .onChange(of: scenePhase) { phase in
                guard playback.isPlaying else { return }
                if phase == .active { startedAt = Date() }
                else { freezeMotion() }
            }
            .onChange(of: reduceMotion) { reduced in
                if reduced { pause(); pausedElapsed = 2.2 }
            }
            .onDisappear { pause() }
            .task(id: PlaybackKey(topic: topicID, step: playback.index, active: canAnimate)) {
                guard canAnimate else { return }
                do { try await Task.sleep(nanoseconds: 6_500_000_000) }
                catch { return }
                guard !Task.isCancelled, canAnimate else { return }
                if currentIndex == steps.count - 1 { pause() }
                else {
                    playback.advance(stepCount: steps.count)
                    startedAt = Date(); pausedElapsed = 0
                }
            }
        }
    }

    private var playbackControls: some View {
        HStack(spacing: 12) {
            if reduceMotion {
                Text("ステップを選んで読めます").font(.caption)
            } else {
                Button {
                    if playback.isPlaying { pause() }
                    else {
                        let restarting = currentIndex == steps.count - 1
                        playback.play(stepCount: steps.count, reducedMotion: reduceMotion)
                        if restarting { pausedElapsed = 0 }
                        startedAt = Date()
                    }
                } label: {
                    Label(playback.isPlaying ? "一時停止" : currentIndex == steps.count - 1 ? "もう一度見る" : "再生する",
                          systemImage: playback.isPlaying ? "pause.fill" : "play.fill")
                        .font(.subheadline.bold()).frame(minHeight: 44)
                }
                .accessibilityIdentifier("lesson.playback.toggle")
            }
            Spacer(minLength: 0)
            Button { select(currentIndex == steps.count - 1 ? 0 : currentIndex + 1) } label: {
                Label(currentIndex == steps.count - 1 ? "最初へ" : "次へ",
                      systemImage: currentIndex == steps.count - 1 ? "arrow.uturn.backward" : "arrow.right")
                    .font(.subheadline.bold()).frame(minHeight: 44)
            }
            .accessibilityIdentifier("lesson.step.next")
        }
        .buttonStyle(.plain).foregroundStyle(BookkeepingLessonPalette.teal)
    }

    private func select(_ index: Int) {
        playback.select(index, stepCount: steps.count)
        startedAt = Date(); pausedElapsed = 2.2
    }

    private func freezeMotion() {
        pausedElapsed = min(2.2, pausedElapsed + max(0, Date().timeIntervalSince(startedAt)))
        startedAt = Date()
    }

    private func pause() {
        if canAnimate { freezeMotion() }
        playback.pause()
    }
}

#if DEBUG
struct BookkeepingAnimatedLessonView_Previews: PreviewProvider {
    static var previews: some View {
        ForEach(["journal", "merchandise", "notes", "cashShortage", "allowance", "depreciation", "costOfSales", "accruals", "advances", "breakeven"], id: \.self) { topic in
            ScrollView { BookkeepingAnimatedLessonView(topicID: topic).padding(20) }
                .background(BookkeepingLessonPalette.mint).previewDisplayName(topic)
        }
    }
}
#endif
