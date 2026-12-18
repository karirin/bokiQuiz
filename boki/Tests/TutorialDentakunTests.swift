import Foundation
import RiveRuntime

/// 書き出した .riv とアプリの会話を、アプリと同じバージョンの RiveRuntime で検証する。
@main
struct TutorialDentakunTests {
    static func main() throws {
        let url = URL(fileURLWithPath: CommandLine.arguments[1])
        let file = try RiveFile(data: Data(contentsOf: url), loadCdn: false)
        let board = try file.artboard(fromName: "Mascot")
        let idle = try board.animation(fromName: "Idle")
        let speech = try board.animation(fromName: "Talk")
        let scenes = QuestParityLimeOnboardingScene.allCases
        let gestures = Set(scenes.flatMap { $0.cues.map(\.animation) })
        precondition(Set(board.animationNames()) == gestures.union(["Idle", "Talk"]))
        for scene in scenes {
            for cue in scene.cues {
                if let keyword = cue.keyword {
                    precondition(scene.message().contains(keyword), "\(scene) の合図がセリフにない")
                }
                let action = try board.animation(fromName: cue.animation)
                precondition(action.fps() == 60 && action.effectiveDuration() > 0)
                if cue.animation == "Knock without wink" {
                    precondition(action.effectiveDuration() > 90, "波紋が出る前にノックが終わる")
                }
                for _ in 0...action.effectiveDuration() {
                    precondition(idle.advance(by: 1.0 / 60))
                    precondition(speech.advance(by: 1.0 / 60))
                    _ = action.advance(by: 1.0 / 60)
                }
                precondition(action.hasEnded())
                _ = idle.advance(by: 1.0 / 60)
            }
        }
        print("PASS \(scenes.count) scenes, \(gestures.count) gestures, Idle + Talk")
    }
}
