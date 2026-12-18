# itQuizとの差分・再確認（2026-10-29）

> 以下は実装前の監査記録です。挙げた差分は追加実装しました。[実装内容と最新の検証記録](/Users/apple/Desktop/bokiQuiz/boki/Docs/itQuizImplementation20261029.md)を参照してください。

現在の両リポジトリをコードで再比較したところ、指定された除外以外にも未反映箇所が残っている。前回は9項目を実装済みと記録したが、適用範囲と実装の深さに確認漏れがあった。特に、通常クイズとダンジョンの別実装を十分に区別できていなかった。

今回は確認と記録の更新。アプリのSwiftソース・画像・バックエンドは変更していない。以下はコードと呼び出し経路で確認した差分で、通信障害や遷移不具合を実機で再現した結果ではない。

## 比較範囲

- `/Users/apple/Desktop/bokiQuiz/boki` と `/Users/apple/Desktop/itQuiz/it` のSwiftコード、画面の呼び出し、Info.plist、画像カタログを比較。
- Tests、Investigations、outputを除いた同じ相対パスのSwiftは243ファイル。98ファイルが一致、145ファイルに差分。専用ファイルも確認し、名称違い・ファイル分割だけの差は除いた。
- itQuizの本体Swiftは前回実装時に控えた版から追加変更されていなかった。今回の指摘は「その後itQuizに増えた機能」ではなく、前回の確認で残った差分。
- ストーリー冒険、151〜300階・追加エリア／ボス・一時ブースト、追加／期間限定／5連ガチャ、金の強いガチャ配色、IT専用教材は除外。
- コイン・経験値報酬、商品／広告ID、簿記アートと問題データ、前提バッジ等の簿記専用UIは既存の方針を維持。異なる報酬表そのものは移植漏れとして数えていない。

## 未反映が確認できた12領域

優先度「高」は読み込みや保存の成立条件に関わるもの。「中」は機能・画面・操作の差。

### 1. ダンジョン戦闘の準備・中断制御（高）

- itQuiz：プレイヤー情報の先読み、読み込み中／失敗／再試行、表示中・アカウント・scenePhaseでの回答／タイマー制御、遅い応答の破棄。
- 簿記側：通常クイズには対策済みだが、ダンジョン戦闘はonAppearで再取得・初期化し、取得後に無条件でタイマーを開始する旧経路。空配列／範囲外アクセスのガードも同等ではない。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizView.swift:744) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Quiz/StoryQuizView.swift:792)

### 2. ダンジョンの学習記録・復習連携（高）

- itQuiz：セッションIDによる学習統計・週間リーグの記録、ローカル不正解保存と復習同期、クリア時のミッション／ギルド進捗を接続。
- 簿記側：ダンジョンは旧updateQuizData／updateAnswerDataと直接Firebase保存を使用。通常クイズにあるローカル復習・再送経路へ未接続。recordStoryCompletedの呼び出しも結果画面にない。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizView.swift:252) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Quiz/StoryQuizView.swift:1238)

### 3. ダンジョン結果から退出するときの保存（高）

- itQuiz：戦闘ID・開始位置・アカウントを固定して勝敗を確定し、敗北時も保存完了／再試行を経て退出する。
- 簿記側：勝利時の位置更新には既存のトランザクションと再試行がある。一方、敗北時はdecreaseStaminaの保存完了を待たず閉じる。戦闘全体の確定方式は未反映。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizResultView.swift:775) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Quiz/StoryQuizResultView.swift:684)

### 4. ダンジョンのマップUI・操作（中）

- itQuiz：スタミナの共通HUD、ピンチ拡大縮小（40〜200%）、現在位置周辺の強弱表示、透明余白を考慮したキャラクターの接地配置。
- 簿記側：旧ヘッダーと固定サイズの足場配置。150階や既存アートを保ったまま移せる操作・レイアウト部分が残る。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Story/StoryView.swift:637) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Story/StoryView.swift:1466)

### 5. ダンジョン内のライバル対戦の導線（中）

- itQuiz：マップ上の相手を選択→相手情報→対戦問題を開く。
- 簿記側：相手情報カードとStoryUserQuizViewは存在するが、マップからの呼び出しがない。作成済みUIを使える状態にはなっていない。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Modal/StoryUserModalView.swift:10) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Story/StoryView.swift:1200)

### 6. 通常クイズ以外の戦闘UI・演出（中）

- itQuiz：ダンジョンのモンスター戦・対人戦、ゲリラ戦、ギルドボス戦にも新しい攻撃／被ダメージ演出を接続。ダンジョン両戦闘とギルドボス戦は問題と回答領域を分ける共通レイアウトも使用。対応する画面には必殺演出もある。
- 簿記側：通常クイズは移植済み。他の4画面にはattack1／beginnerMonsterAttackの静止画像が残る。ダンジョンのモンスター戦とギルドボス戦は旧レイアウトで、ダンジョン対人戦の問題文は固定高のTextのまま。後者は共通QuestionCardViewに接続されておらず、簿記の前提バッジ・全文表示も使えない。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Guerrilla/GuerrillaBattleView.swift:104) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Guerrilla/GuerrillaBattleView.swift:106)

### 7. ダンジョンのコンボ・助っ人（中）

- itQuiz：モンスター戦のコンボ倍率・バッジ・タイムアウト時の減衰、モンスター戦／対人戦でフレンド助っ人を消費して攻撃に加算・表示する。
- 簿記側：ゲリラ／ギルドの既存コンボやギルドの助っ人はあるが、ダンジョンの両戦闘には未接続。一時ブーストは指定された除外として扱う。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizView.swift:288) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Quiz/StoryQuizView.swift:1129)

### 8. ダンジョン結果UI・間違えた問題の解き直し（中）

- itQuiz：共通の結果ナビゲーション・報酬カード・下部アクション、結果から今回の間違いを再挑戦する導線、共通の広告表示機会判定。
- 簿記側：通常結果は移植済み。ダンジョン結果は旧「結果詳細／統計」構成のまま。広告先読み・追加コイン・レビュー条件は追加済みだが、結果UI／再挑戦／インタースティシャルの共通判定は未反映。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizResultView.swift:362) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Quiz/StoryQuizResultView.swift:326)

### 9. 遭遇・宝箱・対戦相手カードの詳細（中）

- itQuiz：個別カードにはフロート、グロー、宝箱のスパークル、獲得アイテム／報酬予告、助っ人情報などがある。
- 簿記側：前回は共通の白いカードへ置換したため、HP・攻撃・カテゴリ等の基本表示はあるが、itQuizと同じ詳細UI／演出には達していない。既存報酬量・種類の変更とは分けて移植する必要がある。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Modal/StoryMonsterModalView.swift:87) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Modal/StoryMonsterModalView.swift:180)

### 10. ダンジョン初回ガイド（中）

- itQuiz：3段階の説明カード、進捗表示、「次へ／ガイドを始める」の導線。
- 簿記側：「ダンジョンモードが追加されました」の単一説明画面が残る。移植時には追加階層・一時ブーストなど簿記にない内容を除く。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Modal/TutorialStoryModalView.swift:10) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Modal/TutorialStoryModalView.swift:22)

### 11. ガチャ残高取得の異常系（高）

- itQuiz：12秒で必ず終了する残高取得、数値欠損／不正値をエラーにする判定、要求IDで古い応答を無視する。
- 簿記側：エラーアラート・再読み込み・復帰時の再取得は追加済み。loadUserMoneyにタイムアウトがなく、残高キーの欠損を0として扱う。各ガチャに要求IDもないため、古い応答の上書き防止は未反映。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/Managers/AuthManager.swift:2015) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/Managers/AuthManager.swift:2115)

### 12. 広告・スタミナバーの横幅対策（中）

- itQuiz：バナーは親が提案する幅でoverlay内へ配置し、広告が画面幅を押し広げない。進捗バーはGeometryReaderで可変幅。
- 簿記側：ログインボーナスの幅は修正済みだが、バナーは広告自体がレイアウトに参加する旧構成。ダンジョン進捗バーにも350pt固定幅が残る。
- 根拠：[簿記側](/Users/apple/Desktop/bokiQuiz/boki/App/Banner.swift:45) ／ [itQuiz側](/Users/apple/Desktop/itQuiz/it/App/Banner.swift:62)

## 小さな差分・条件付きの追加確認

- **復習画面の背景停止条件**：[ブックマークの解き直し](/Users/apple/Desktop/bokiQuiz/boki/Quiz/BookmarkedQuestionsView.swift:168)と[テーマ練習](/Users/apple/Desktop/bokiQuiz/boki/Quiz/WeaknessCourseViews.swift:255)は、回答／設定／ヘルプ表示中の停止フラグを渡していない。itQuizは回答中やモーダル中の背景動作を止めている。背景コンポーネント自体の省電力・Reduce Motion対応は移植済み。
- **日次問題の保存キー移行**：[DailyReviewStore](/Users/apple/Desktop/bokiQuiz/boki/Quiz/DailyReviewStore.swift:19)と[DailyQuickQuizStore](/Users/apple/Desktop/bokiQuiz/boki/Quiz/DailyQuickQuizStore.swift:45)には、itQuiz側の旧キーをcanonicalKeyへ正規化して保存し直す処理がない。ただし簿記の改訂索引は現在、履歴aliasを登録していないため、これだけを移植しても旧版からの移行範囲は増えない。問題バンクの現行内容への差し替え自体は実装済み。
- **レベルアップ表示の遅延キャンセル**：[通常結果](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizResultView.swift:1131)と[ダンジョン結果](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizResultView.swift:701)は、遅延後に退出中か再確認しない。itQuizは再挑戦・課金中の表示も待つガードがある。報酬付与の永続キューは簿記側に存在し、キューの実装方式の違いを未実装と誤認しない。

## 移植漏れに数えなかった差分

- `StoryUserModalView`を除く旧ITコース一覧・旧ガチャ画面の差分は、現行の簿記導線から使われていない部分を区別した。
- itQuizの`nextEncounterPreview`、`MissionProgressStripView`、`DungeonSegmentTrackView`などは定義があっても現在の表示経路から呼ばれていない。ユーザーが使える機能としては数えていない。
- ホーム・6タブ、通常クイズの新演出、簿記10テーマの再生操作、用語集・問題ブックマーク、通常クイズの同期・レビュー依頼・結果広告の先読み、SEのログインボーナス幅修正は接続済み。
- ストーリー用問い合わせは簿記側で共通の新しい問い合わせ画面を利用している。ファイルが短いことを未実装とはしていない。
- 用語ブックマークのUID分離と旧データの明示的な取り込みは簿記側にも実装済み。
- `LocalCloudBackupEnabled`は両アプリとも`false`。クラウド保存は両方で準備中のため、簿記側だけの移植漏れには含めない。
- 画像名や数の差には簿記専用の差し替え・未使用の生成画像・追加ガチャ素材も含まれる。ファイル数だけでは未実装と判定していない。

## 次に実装する場合の順序

1. 残高取得のタイムアウト／要求ID、ダンジョンの読み込みと中断・保存条件。
2. ダンジョンの学習統計・復習・ミッション連携と結果からの解き直し。
3. ダンジョンのコンボ・助っ人、他モードへの戦闘演出、ライバル対戦の導線。
4. マップ・詳細カード・初回ガイド・横幅対策と小さな停止条件。

既存のビルド・モデルテストの成功は、この未反映部分までitQuizと一致している証拠にはならない。実装時はダンジョンの通信失敗・復帰・再表示・結果からの再挑戦を別途検証する。
