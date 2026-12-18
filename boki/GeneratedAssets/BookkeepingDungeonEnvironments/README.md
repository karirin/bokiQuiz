# 簿記ダンジョン・第2／第3エリア

2026-10-30、組み込み `image_gen` で6点を新規生成。既存の8つの画像スロットへ反映。

| 階層 | テーマ | 背景 | 通常足場 | ボス足場 |
| --- | --- | --- | --- | --- |
| 53〜101階 | 帳簿の書庫 | 帳簿・そろばん・天秤・青緑の灯り | 青緑の帳簿と白い石の台座 | 101階、帳簿を重ねた白い天秤の舞台 |
| 102〜150階 | 決算の金庫 | 金庫扉・金貨・紺と金の石造り | 紺の帳簿と金の縁取り | 150階、金庫をイメージした紺と金の舞台 |

マップと戦闘に同じ背景を使用。1〜52階は既存の画像を使用。
階層と画像の対応は `Quiz/BookkeepingDungeonSource.swift` の `BookkeepingDungeonArtwork` で共有。

- `generation-records.json`: 最終プロンプト全文、生成時のパス、透過の指定。
- `sources/`: 生成された6点のPNG原本。生成キャッシュに依存せず保持。
- `generation-manifest.json`: アセット名と実際の組み込み先。
- `preview.jpg`: 背景・通常足場・ボス足場の比較プレビュー。

足場は生成されたアルファを保ったまま、通常500×500・ボス1000×1000の透過キャンバスに収め、既存のマップ行の高さを維持する。
再組み込みはプロジェクトの `boki/` ディレクトリから以下を実行する。

```sh
swift Scripts/install_bookkeeping_dungeon_environments.swift
```

表示確認用のDEBUG起動引数:

```text
-BokiParityPreview -ParityScreen dungeonMap -DungeonPreviewFloor 75
```

`DungeonPreviewFloor` に101・125・150なども指定できる。プレビューはアカウントの進行を保存しない。

## 検証

- `python3 Scripts/test_dungeon_parity.py` 成功。52/53階、101/102階、150階の背景・通常足場・ボス足場の対応も検証。
- 4点の足場PNGでアルファ、画像サイズ、可視部分の端の余白を検証。
- iOS Simulator向けDebugビルド成功（2026-10-30）。
- iPhone SEで75階・100階（101階のボス台座）・125階を表示確認。`in-app-preview.jpg` に保存。150階の台座は素材プレビューと階層対応テストで確認。
