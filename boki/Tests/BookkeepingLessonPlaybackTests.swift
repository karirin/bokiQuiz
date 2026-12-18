import Foundation

@main
struct BookkeepingLessonPlaybackTests {
    static func main() {
        for count in [3, 4] {
            var playback = BookkeepingLessonPlayback()
            playback.play(stepCount: count, reducedMotion: false)
            precondition(playback.index == 0 && playback.isPlaying)
            playback.advance(stepCount: count)
            precondition(playback.index == 1)
            playback.pause()
            playback.advance(stepCount: count)
            precondition(playback.index == 1 && !playback.isPlaying)
            playback.select(count - 1, stepCount: count)
            precondition(playback.index == count - 1 && !playback.isPlaying)
            playback.play(stepCount: count, reducedMotion: false)
            precondition(playback.index == 0 && playback.isPlaying)
            for _ in 0..<count { playback.advance(stepCount: count) }
            precondition(playback.index == count - 1 && !playback.isPlaying)
            playback.select(-1, stepCount: count)
            playback.select(count, stepCount: count)
            precondition(playback.index == count - 1)
            playback.reset()
            playback.play(stepCount: count, reducedMotion: true)
            precondition(playback.index == 0 && !playback.isPlaying)
            playback.select(1, stepCount: count)
            precondition(playback.index == 1 && !playback.isPlaying)
        }
        var empty = BookkeepingLessonPlayback()
        empty.play(stepCount: 0, reducedMotion: false)
        empty.select(0, stepCount: -1)
        empty.advance(stepCount: 0)
        precondition(empty.index == 0 && !empty.isPlaying)
        print("PASS: lesson autoplay, pause, step selection, restart, end, reduced motion, empty input")
    }
}
