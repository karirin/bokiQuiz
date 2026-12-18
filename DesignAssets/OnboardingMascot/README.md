# 初回案内のメインオトモ: 電太くん

`scene.rml` がアニメーションの編集元です。RMLは直接編集し、生成スクリプトで上書きしないでください。
`mascot.png` は既存の `電太くん` 素材の透明な余白を除き、足元をそろえたものです。絵柄は変更していません。

Rive内の名前付きアニメーション（Idle / Nod / Happy / Bow / Tilt / Lean / Reveal / Wave）を、初回案内の会話に合わせてiOSのRiveRuntimeで再生します。待機の呼吸と会話の動作は別ノードに分けて重ねています。

ローカル検証・出力:

```sh
/Users/apple/.codex/bin/codex-heavy-task -- /Users/apple/.rive/bin/rive . --verify
/Users/apple/.codex/bin/codex-heavy-task -- /Users/apple/.rive/bin/rive . --screenshot=build/preview.png --advance=60
/Users/apple/.codex/bin/codex-heavy-task -- /Users/apple/.rive/bin/rive . --publish=local
```

出力した `build/OnboardingMascot.riv` をアプリの `QuestParity/OnboardingMascot.riv` に反映します。スクリプトや外部CDNへの依存はありません。書き出しにはRiveのログインが必要です。現在のプランではRiveのスプラッシュが付くため、ロゴなしの配布には対応プランでの再書き出しが必要です。
