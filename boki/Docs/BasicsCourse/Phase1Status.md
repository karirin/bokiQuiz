# 「基礎から学ぶ」簿記版 移植 第1段階 実装状況

最終更新: 2026-12-18
移植元（参照のみ・変更なし）: `/Users/apple/Desktop/itQuiz/it`（`it/Quiz/ITBasics.bundle`、`BasicsCourseView.swift`、`BasicsTreasure.swift`、`BasicsTreasureSheet.swift`、`App/HomeLessonStage.swift`）
移植先: `/Users/apple/Desktop/bokiQuiz/boki`

このファイルは、別のセッションが作業を引き継ぐためのメモです。画像素材の一覧は [ImageAssets.md](ImageAssets.md) にあります。

---

## 1. 第1段階でやったこと（まとめ）

- IT版「基礎から学ぶ」のゲームシステム（WKWebView で動く HTML/CSS/JS と、Swift の橋渡し）を、**作り直さずにそのままコピーして**簿記版に移しました。
- 対象は日商簿記3級だけです。12エリアの枠を用意し、**第1エリアにサンプル教材「簿記とは何か」1チャプター**を入れました。ほかの11エリアは「準備中」で、入ってもエラーになりません。
- ホームのメニューに「基礎から学ぶ」（サブタイトル「簿記3級の基礎を順番に学ぶ」、アイコン `leaf.fill`）を、IT版と同じ位置（メニュー最上段の横長カード）に追加しました。
- **表示は DEBUG ビルドだけ**です（下の「公開条件」参照）。
- 進捗は簿記版専用のキーに保存し、IT版の Firebase にはつなぎません。**本番の報酬（コイン・経験値・アイテム）は付与しません。**
- 画像は IT 版の画像を仮素材としてコピーしました（画像生成はしていません）。

## 2. 公開条件（リリースでは表示しない）

- 簿記版のコードは `#if DEBUG || BASICS_COURSE` で囲んでいます（IT版と同じ条件）。
- IT版は Release 構成に `BASICS_COURSE` を付けて公開していますが、**簿記版では付けていません**。そのため通常のリリースビルドではメニューに出ず、画面のコードも入りません。
- さらに、Release 構成では `EXCLUDED_SOURCE_FILE_NAMES = BokiBasics.bundle` を設定し、約 259MB の仮素材がリリースのアプリに入らないようにしています（`boki.xcodeproj/project.pbxproj` のアプリ本体の Release 設定）。
- **公開するとき**は、(1) Release の `SWIFT_ACTIVE_COMPILATION_CONDITIONS` に `BASICS_COURSE` を足す、(2) 上の `EXCLUDED_SOURCE_FILE_NAMES` を外す、(3) 報酬を接続する（第6節）の3つが必要です。

## 3. 追加・変更したファイル

### 追加（簿記版の新規ファイル）

| ファイル | 内容 |
|---|---|
| `boki/Quiz/BokiBasics.bundle/index.html` | IT版と同じ画面の土台。説明役の画像テンプレートと、読み込む JS の一覧 |
| `boki/Quiz/BokiBasics.bundle/course.js` | IT版のゲーム本体をコピーし、教材データを外から読む形に変更 |
| `boki/Quiz/BokiBasics.bundle/course.css`、`hill-trail.css` | IT版のまま |
| `boki/Quiz/BokiBasics.bundle/hill-trail.js` | IT版の背景・道の描画。背景ファイル名を全エリア共通の規則に統一（1行） |
| `boki/Quiz/BokiBasics.bundle/lesson-builders.js` | 教材を組み立てる部品（IT版 `meadow.js` / `area-stages.js` から切り出し） |
| `boki/Quiz/BokiBasics.bundle/content/course-content.js` | 教材全体の設定（試験名・説明役の名前・12エリアの枠） |
| `boki/Quiz/BokiBasics.bundle/content/area01-boki-basics.js` | 第1エリアのサンプル教材「簿記とは何か」 |
| `boki/Quiz/BokiBasics.bundle/content/manifest.json` | アプリ（Swift）側が読む教材の配置（各エリアのチャプター数） |
| `boki/Quiz/BokiBasics.bundle/*.jpeg / *.png / *.riv / *.ahap` | IT版からコピーした仮素材（[ImageAssets.md](ImageAssets.md)） |
| `boki/Quiz/BasicsCourseView.swift` | 画面本体（IT版のコピー＋簿記版向けの変更） |
| `boki/Quiz/BasicsTreasure.swift`、`BasicsTreasureSheet.swift` | 宝箱（IT版のコピー。報酬は付与しない） |
| `boki/Quiz/BasicsHomeSession.swift` | IT版 `HomeLessonStage.swift` の型定義部分（画面は未使用） |
| `boki/Quiz/BasicsCourseSupport.swift` | 簿記版で足りない型（画面の行き先、教材の配置の読み込み、報酬の方針） |
| `boki/Scripts/BokiBasicsCourseTest.js`、`test-boki-basics-course.mjs` | ブラウザ（Chrome のヘッドレス）で画面を自動操作する確認テスト |
| `boki/Docs/BasicsCourse/ImageAssets.md`、`Phase1Status.md` | このドキュメント |

`boki/Quiz` は Xcode の「フォルダ同期」グループなので、追加したファイルはプロジェクトファイルを編集しなくても対象に入ります。

### 変更（既存ファイルへの追記。どれも IT 版と同じ内容）

| ファイル | 変更点 |
|---|---|
| `boki/App/HomeH1/HomeMenuSheet.swift` | メニュー項目 `basics` と「基礎から学ぶ」カード（`#if DEBUG \|\| BASICS_COURSE`） |
| `boki/App/ContentView.swift` | メニューから `BasicsCourseView` を開く。開いている間はホームのお知らせ類を出さない |
| `boki/App/TopView.swift` | バトル中に下のタブバーを隠すための環境値 `basicsBattlePresented` |
| `boki/Settings/SettingView.swift` | 開発者向け設定に「基礎から学ぶ」の現在地変更（`DebugBasicsSettings`、DEBUG のみ） |
| `boki/Subscription/RewardView.swift` | `Reward.showCourseReward`（コース内のスタミナ回復用の広告）。広告を出せなかったときも閉じる処理を呼ぶ（IT版と同じ） |
| `boki/QuestParity/Story/QuestParityOtomoSkillEffects.swift`、`…Presentation.swift`、`…Design.swift` | おともスキル演出に `showsFollowupDamage` / `feedbackBackdrop` の切り替えを追加（既定値は今までと同じ動き） |
| `boki/QuestParity/Story/QuestParityOtomoBattle.swift` | `takeChargedAttack()` を追加（`useChargedAttack` の中身を切り出しただけで動きは同じ） |
| `boki.xcodeproj/project.pbxproj` | Release 構成に `EXCLUDED_SOURCE_FILE_NAMES = BokiBasics.bundle` |
| `boki/Quiz/BasicsTreasure.swift` | 宝箱名「ライムの宝箱」→「若葉の宝箱」（IT版のキャラクター名を外す） |

作業時点でリポジトリには、この作業とは別の未コミットの変更が多数ありました。上の既存ファイルのうち、この作業で触ったのは表に書いた部分だけです。

## 4. 移植した機能

冒険マップ、12エリア、ステージ配置と移動、エリアの解放、レッスン画面、説明画面（図・小さな実験）、問題（四択・並べ替え）、正解・不正解の演出、解説、ヒント、復習、やり直し、モンスターバトル、中ボス・ボス、攻撃・必殺技の演出、宝箱（Rive アニメーション・振動）、ライフとスタミナ（広告での回復を含む）、ゲームオーバーとリトライ、おとも連携（選択中のおとも・攻撃力・HP・スキル）、季節と時間帯の背景、効果音と振動、進捗の保存と途中からの再開、開発者機能（現在地変更・制限解除・背景プレビュー）。

## 5. IT版との違い

| 項目 | IT版 | 簿記版（第1段階） | 理由 |
|---|---|---|---|
| 表示条件 | Release でも表示 | DEBUG のみ | 依頼どおり（リリース非表示） |
| 教材 | 12エリア分あり | 第1エリアの1チャプターのみ | 教材は後の段階 |
| 教材の置き場所 | `course.js` とエリアごとの JS に混在 | `content/` に分離 | 教材とゲームを分けるため |
| 冒頭の導入レッスン | 「身近なサイバー攻撃を知ろう」 | なし（`opening:null`） | IT専用の内容のため |
| 説明役 | ライム | 電太くん（名前のみ。画像は仮） | 簿記版のキャラクター |
| レッスンクリアの報酬 | コイン・経験値・おとも成長 | なし（クリア画面に報酬の行が出ない） | 本番報酬を付与しないため |
| 宝箱の報酬 | アイテム・コインを付与 | 開けられるが付与しない（「開発中のため、報酬は付与されません」） | 同上 |
| 進捗の保存先 | IT版のキー | `boki.basics.course.v1.<ユーザーID>`（ゲストは `boki.basics.course.guest.v1`、開発者ゲストは `…debug.guest.v1`） | IT版や既存の学習データと混ざらないように |
| バージョン | IT版の値 | `boki3-1` | 同上 |
| 問題の出典表示 | 「平成28年春期 問63（改題）」固定 | 問題データの6番目（任意）を表示 | IT試験の表記を外すため |
| ホームへの埋め込みレッスン | あり（`HomeLessonStage`） | なし | 第4節の「移植していない機能」 |
| 背景のファイル名 | 森の夏だけ別の名前 | 全エリア `<舞台>-<季節>-<時間帯>.jpeg` | 差し替えを同じ規則にするため |
| 画面の分析ログ | IT版の行き先に送る | 送らない（`basicsQuestDestination` は何もしない） | 簿記版に同じ仕組みがないため |

## 6. 移植していない機能と理由

| 機能 | 理由 | 次にやること |
|---|---|---|
| レッスンクリアの報酬（`courseClear`） | 本番報酬を付与しない指示のため。ハンドラ自体を登録していない | 第6節の接続点で付与処理を書き、`BasicsRewardPolicy.grantsProductionRewards = true` |
| 宝箱の報酬付与 | 同上 | 同上（`BasicsRewardPolicy.claimTreasure`） |
| 最初の導入レッスン（opening） | IT（サイバー攻撃）専用の内容 | 簿記版の導入レッスンを作るなら `courseContent.opening` に入れ、`manifest.json` の `opening` を `true` に |
| ホーム画面に埋め込むレッスン（`HomeLessonStage` の画面・`lessonHome`） | 簿記版のホームは構成が違い、つなぐとホームの見た目が変わるため。型定義だけ `BasicsHomeSession.swift` に移植 | 初回体験に組み込むかを決めてから |
| 画面の分析ログ | 簿記版に同じ仕組みがない | 必要なら `View.basicsQuestDestination` の中で記録する |
| 第2エリア以降の教材 | 第2段階以降の作業 | 第8節 |

## 7. 教材データの形式

### ファイル構成

```
BokiBasics.bundle/
  index.html              … <script> で下の順に読む
  lesson-builders.js      … 教材を組み立てる部品（ゲーム側）
  content/
    course-content.js     … window.courseContent（試験名・説明役・12エリアの枠）
    area01-boki-basics.js … courseContent.areas[0] を登録
    manifest.json         … Swift 側が読む配置情報
  hill-trail.js
  course.js               … courseContent を読んで画面を作る（ゲーム側）
```

### `courseContent`

```js
window.courseContent = {
  exam: '日商簿記3級',          // エリア一覧の見出しに出る
  guide: {name: '電太くん'},     // 説明役の名前（画像は lime.png / joy.png）
  opening: null,                 // 導入レッスン（なし）
  areas: [ /* 12個。未登録は null → 「教材準備中」 */ ]
}
```

### エリアの書き方（2通り）

1. **ステージ形式**（第1エリアのサンプルと同じ。自由に書ける）
   ```js
   courseContent.areas[番号] = {title: 'エリアの題名', stages: [stage(...), ...]}
   ```
   - `stage(題名, 問いかけ, 話題, [基礎レッスン名, 応用レッスン名, まとめ文], [learn, learn, learn, learn, boss], 復習問題)`
     - 1チャプター = レッスン1（基礎: learn 3つ）＋レッスン2（応用: learn 1つ＋boss）＋復習
   - `learn(題名, まとめ, 問いかけ, 説明文, '図の左上|図の左下|図の右上|図の右下', 問題, 問題[, 問題])`
     - 問題が3つのときは、1問目が説明の前に出ます（IT版と同じ）
   - `q(問題文, '正解|誤り|誤り|誤り', 解説, ヒント[, 出典])` … **正解は必ず先頭**。表示時に並びが変わります
   - `order(問題文, '選択肢0|選択肢1|選択肢2', [正しい順の番号], 解説)` … 並べ替え（必殺技）問題
   - `boss(題名, まとめ, 問題...)` … チャプター最後のボス区間
   - `experiment(learn(...), 実験の題名, [[ボタンの文字, 表示する文], ...], 最初に選ぶ番号)` … 説明画面に切り替えボタンを付ける
2. **カード形式**（IT版エリア2以降と同じ。用語を5つずつ並べるだけで問題が自動でできる）
   ```js
   courseContent.areas[番号] = {
     title: 'エリアの題名',
     themes: [{short: '短い名前', title: '問いかけ', items: ['用語1の題', …5つ]}, …],
     cards: [[用語, 意味, 確認問題, '正解|誤り|誤り|誤り', まとめ, ヒント], …]  // 1テーマ5行
   }
   ```

### チャプター数の上限（変えないこと）

第1エリア 8、ほかのエリア 5（IT版と同じ）。保存される進捗の番号・宝箱の番号・スタミナの番号がこの枠で決まるため、**あとから教材を足しても既存の進捗がずれません**。チャプターは各エリアの先頭から順に埋めてください。

### エリアを追加する手順

1. `content/areaNN-<名前>.js` を作り、`courseContent.areas[NN-1] = {...}` を書く（`const {stage,learn,q,order,boss,experiment}=courseBuilders` を使う）
2. `index.html` の `content/area01-boki-basics.js` の下に `<script src="content/areaNN-<名前>.js"></script>` を1行足す
3. `content/manifest.json` の `chapters` の該当エリアの数を、入れたチャプター数にする
4. 必要ならエリア名（`course.js` の `areas[].name`）と敵の名前を変える
5. `node boki/Scripts/test-boki-basics-course.mjs` を実行（manifest と JS の不一致もここで見つかります）。新しいエリアをテストで通したいときは `BokiBasicsCourseTest.js` の想定（今は第1エリアのみ教材あり）も合わせて直します

## 8. 報酬の接続点（本番化するとき）

`boki/Quiz/BasicsCourseSupport.swift` の `BasicsRewardPolicy` にまとめています。

- `grantsProductionRewards`（今は `false`）… `true` にすると `courseClear` ハンドラが登録されます。
- `BasicsCourseView.swift` の `courseClear` の処理（今は「Lesson rewards are not connected」を返すだけ）に、IT 版と同じ計算でコイン・経験値・おとも成長を書きます。簿記版の付与先の候補:
  - コイン・アイテム: `AuthManager.grantRewardBundle(idempotencyKey:coinAmount:itemRewards:completion:)`（`idempotencyKey` に `boki-basics-1-chest-<group>` のような固定の値を使い、二重付与を防ぐ）
  - 経験値: `AuthManager` の経験値加算処理
  - おとも成長の演出: `QuestParityStoryGrowthQueue`
- `claimTreasure(_:)` … 今は付与せずに `true` を返します。本番では上の `grantRewardBundle` を呼び、成功したときだけ `true` を返します。
- 宝箱画面の「開発中のため、報酬は付与されません」は `grantsProductionRewards == false` のときだけ出ます。

## 9. 確認方法と第1段階の確認結果

アプリのビルド・シミュレーターでの実行は**行っていません**（依頼の範囲外）。代わりに次を行いました。

| 確認 | コマンド・方法 | 結果 |
|---|---|---|
| JS の構文 | `node --check`（course.js、hill-trail.js、lesson-builders.js、content/*.js） | OK |
| 画面の自動操作 | `node boki/Scripts/test-boki-basics-course.mjs`（Chrome ヘッドレス、幅 390px と 1150px） | PASS: 12エリア、未作成エリアに入ってもエラーなし、レッスン1（説明→実験→ヒント→不正解→正解→解説→クリア）、宝箱、レッスン2（並べ替え）、復習、ゲームオーバーとリトライ、途中からの再開、IT用語が残っていないこと、manifest.json と JS の一致 |
| Swift の型検査 | `swiftc -typecheck`（iOS 16 シミュレーター SDK、`-DDEBUG` あり・なしの両方）。新規 Swift 5ファイル＋実物の QuestParity おとも関連ファイル＋`HomeMenuSheet.swift`。アプリ内のほかの型（AuthManager など）は同じ形の仮定義で代用 | エラーなし（Rive の古い API の非推奨警告のみ。IT版と同じ） |
| 既存ファイルの構文 | 変更した既存 Swift ファイルを `swiftc -parse` | OK |
| おともスキルの既存テスト | `codex-heavy-task -- python3 boki/Scripts/test_otomo_skills.py` | PASS（511 件） |

注意: 型検査はアプリ全体ではありません。アプリ全体のコンパイル（特に `ContentView.swift` / `TopView.swift` / `SettingView.swift` の変更部分）は、Xcode でビルドしたときに初めて確定します。

## 10. 次の段階でやること

1. Xcode で DEBUG ビルドし、実機・シミュレーターで表示を確認する（ホームのメニュー → 基礎から学ぶ → 第1エリア → レッスン → 宝箱 → 開発者設定）。シミュレーターは決められた端末と `codex-heavy-task` を使う。
2. 簿記3級のカリキュラムを決め、12エリアの題名と各チャプターの教材を作る（第7節の手順）。エリア名・敵の名前も簿記向けにする。
3. 画像素材を作って差し替える（[ImageAssets.md](ImageAssets.md)）。最優先は説明役の `lime.png` / `joy.png`（今は IT 版のライム）。
4. 「流れ」のアイコン（パソコン・サーバーなど）を簿記向けに変える。
5. 導入レッスン（opening）を作るか決める。
6. 報酬を接続する（第8節）。
7. 公開する場合は第2節の3つの設定を行う。
