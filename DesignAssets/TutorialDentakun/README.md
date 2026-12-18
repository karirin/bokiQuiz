# チュートリアルの電太くん

初回案内、練習後の会話、名前登録、出発で使う電太くんです。元のアバターを参考に、目、口、腕、足、電卓のキー、影を Rive の図形で描いています。編集元は `scene.rml` です。ログインボーナスは従来の `OnboardingMascot.riv` を使います。

- `Idle` で呼吸、まばたき、視線移動を繰り返します。途中で次の会話に移っても前のポーズが残らないよう、ほかの動きが使うプロパティの初期値も含めます。
- `Gaze` は両目の移動専用です。両目の間隔が変わらないように、拡大縮小は `Left eye` と `Right eye` のそれぞれの中心を基準にします。
- 文字送り中は `Talk` を重ねます。口だけを動かし、句読点や改行では止めます。
- `QuestParityLimeOnboardingScene.cues` の名前に対応する動作を順に重ねます。ノックは90フレーム目に画面中央やや上の波紋に手を合わせます。

## 書き出しと検証

Rive にログインした状態で、リポジトリ直下から実行します。プランに応じて書き出し時に Rive のスプラッシュが付きます。

```sh
heavy=/Users/apple/.codex/bin/codex-heavy-task
project=DesignAssets/TutorialDentakun
"$heavy" -- /Users/apple/.rive/bin/rive "$project" --publish=local
frameworks="$PWD/build/DD/SourcePackages/artifacts/rive-ios/RiveRuntime/RiveRuntime.xcframework/macos-arm64_x86_64"
"$heavy" -- xcrun swiftc -j 2 -parse-as-library -F "$frameworks" -framework RiveRuntime -Xlinker -rpath -Xlinker "$frameworks" boki/QuestParity/QuestParityLimeOnboardingScene.swift boki/Tests/TutorialDentakunTests.swift -o "$project/build/check"
"$heavy" -- "$project/build/check" "$project/build/TutorialDentakun.riv"
```

検証後に `build/TutorialDentakun.riv` を `boki/QuestParity/TutorialDentakun.riv` にコピーします。
