import Foundation

/// Presentation state only; lesson playback never changes progress or free access.
struct BookkeepingLessonPlayback: Equatable {
    private(set) var index = 0
    private(set) var isPlaying = false

    mutating func play(stepCount: Int, reducedMotion: Bool) {
        guard stepCount > 0, !reducedMotion else { isPlaying = false; return }
        if index >= stepCount - 1 { index = 0 }
        isPlaying = true
    }

    mutating func pause() { isPlaying = false }

    mutating func select(_ step: Int, stepCount: Int) {
        guard stepCount > 0, (0..<stepCount).contains(step) else { return }
        isPlaying = false
        index = step
    }

    mutating func advance(stepCount: Int) {
        guard isPlaying, stepCount > 0 else { return }
        if index < stepCount - 1 { index += 1 }
        else { isPlaying = false }
    }

    mutating func reset() { index = 0; isPlaying = false }
}
