# itQuiz差分の追加実装（2026-10-29）

再監査の12領域と細かな差分3件を実装。簿記の問題・教材、150階と元のマップ／モンスター／宝箱の報酬表、3種ガチャと青系配色、商品ID／広告ID、既存の報酬永続キューを維持した。

## 実装内容

| 対象 | 変更 | コード |
| --- | --- | --- |
| 戦闘の読み込み・中断 | プレイヤー情報の先読み、失敗時の再試行／退出、表示中・アカウント・アプリ状態でのタイマー制御。再表示中に読み込みを再開し、古い応答を破棄。 | [StoryQuizView.swift](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizView.swift:772) |
| 学習記録・復習 | ダンジョン両戦闘でローカルの不正解保存、セッションID付きの統計・週間リーグ、クリア時のミッション／ギルド記録を接続。 | [StoryQuizView.swift](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizView.swift:1215) |
| 戦闘の精算 | 勝利・敗北・ライバル戦を戦闘ID付きのトランザクションで確定。保存完了を待って退出し、再試行時も位置・スタミナを二重更新しない。 | [StoryView.swift](/Users/apple/Desktop/bokiQuiz/boki/Story/StoryView.swift:277) |
| マップUI | スタミナHUD、40〜200%のピンチ拡大縮小、現在地へのスクロール、距離に応じた表示、透明余白を考慮した接地。オフライン時は空の広告枠を表示しない。 | [StoryView.swift](/Users/apple/Desktop/bokiQuiz/boki/Story/StoryView.swift:892) |
| ライバル対戦の入口 | 空きマス上の相手→相手情報→対人クイズを接続。 | [StoryView.swift](/Users/apple/Desktop/bokiQuiz/boki/Story/StoryView.swift:796) |
| 戦闘UIと演出 | ダンジョン両戦闘・ゲリラ・ギルドボスへ新しい攻撃／被ダメージ演出。ダンジョン対人戦にも共通の簿記問題カードを適用。 | [StoryUserQuizView.swift](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryUserQuizView.swift:212) |
| コンボ・助っ人 | ダンジョンのモンスター戦にコンボ倍率・バッジ・必殺演出・時間切れ時の減衰。両戦闘で助っ人を消費し、加算と編成状態を表示。 | [StoryQuizView.swift](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizView.swift:1106) |
| 結果と再挑戦 | 通常結果と共通の報告UI・固定下部ボタン・シェア・今回の誤答の解き直し。既存のプレミアム条件と、広告表示機会の共通判定を適用。 | [StoryQuizResultView.swift](/Users/apple/Desktop/bokiQuiz/boki/Quiz/StoryQuizResultView.swift:337) |
| 遭遇・宝箱の詳細 | 暗いグラデーション、フロート／グロー／宝箱のスパークル、基本報酬と助っ人の予告。Reduce Motion・背景移行時は演出を抑制。 | [DungeonEncounterPanel.swift](/Users/apple/Desktop/bokiQuiz/boki/Modal/DungeonEncounterPanel.swift:4) |
| 初回ガイド | 3ページ、進捗表示、開始ボタン。150階・簿記3問復習の内容に調整し、文字のコントラストも改善。 | [TutorialStoryModalView.swift](/Users/apple/Desktop/bokiQuiz/boki/Modal/TutorialStoryModalView.swift:22) |
| 残高読み込み | 12秒タイムアウト、数値欠損・負数・真偽値等の除外、コールバックの一度だけの完了、3種ガチャで古い要求を無視。 | [AuthManager.swift](/Users/apple/Desktop/bokiQuiz/boki/Managers/AuthManager.swift:2128) |
| 横幅対策 | バナーを親の幅に閉じ込める構成と、可変幅のスタミナバー。 | [Banner.swift](/Users/apple/Desktop/bokiQuiz/boki/App/Banner.swift:45) |

細かな差分も対応した。

- 復習・テーマ練習は、回答中や設定／ヘルプ表示中に背景演出を止める。
- [BookkeepingQuestionRevisions.swift](/Users/apple/Desktop/bokiQuiz/boki/Quiz/BookkeepingQuestionRevisions.swift:5)に、既存の145件の修正記録から旧版の厳密なハッシュ対応を追加。現行バンクに存在する対象だけを登録し、日次問題の出題・回答済みキーを正規化する。問題文を似ているという理由で推測して差し替えない。
- 通常・ダンジョン結果のレベルアップ表示は、遅延後にも退出／再挑戦／課金画面の状態を確認。ダンジョンの広告読み込み後にも表示可能か再確認する。

画面確認で、旧ダンジョンの問題一覧がIT問題を参照していることも確認した。現在の簿記学習コースと同じバンクへ、モンスター戦・ライバル戦の入口を接続し直した。1〜20階は簿記の基礎、21〜100階は3級、101〜150階は2級の範囲を使う。出題元の科目情報は誤答保存へ引き継ぐ。旧問題ファイルと元の問題文は書き換えていない。

## 検証

- iOSシミュレータ向けDebug全体ビルドと、簿記バンク接続後の最終差分ビルドが成功。
- `python3 Scripts/test_dungeon_parity.py`：精算・残高の22チェック、簿記バンクへの経路・階層境界・科目情報・旧IT配列の除外、旧版簿記問題と日次回答済みキーの移行、実際のダンジョン制御・残高取得関数を使う54条件が成功。
- `python3 -m unittest discover -s Tests -p 'test_game_progression.py'`：報酬・進行・残高タイムアウト・アカウント切替など42チェックが成功。
- `python3 Scripts/test_parity_completion.py`：解説再生・レビュー条件・クラウド準備・UID分離・戦闘演出の既存テストが成功。
- 問題バンク21コース・4,487問、用語集・前提条件、苦手克服10テーマの既存テストも成功。
- 元の65個の問題ソース、150個のマップデータ、モンスター／宝箱の値、3種のガチャ一覧・配色が変わっていないことを作業前の控えと比較した。

## SEでの確認

検証用Bundle ID `Swift-Beginners-app.boki.parityreaudit20261029` を使用。本番のアカウントに報酬を付与する操作は行っていない。

- マップのスタミナ表示・現在地・キャラクターの接地と、オフライン時に空の広告枠が残らないことを確認。
- マップから相手情報を開き、名前・HP・攻撃力・対戦ボタンが読めることを確認。最終ビルドの対戦ボタンから実際の戦闘画面へ進み、簿記の買掛金・約束手形の問題が表示されることを確認。プレイヤー情報を取得できない状態では回答できず、マップへ戻れることも確認。
- 読み込み失敗の共通パネルで「再読み込み」により準備中表示へ変わり、準備中でも退出できることを確認。このパネル確認はローカルのコールバックで行った。
- ダンジョン用の共通レイアウトで三分法・消費税なしの前提バッジ、金額の強調、4つの回答を表示。
- 実際の結果画面で、報告・報酬・復習導線・固定下部ボタンの配置を確認。
- 3段階ガイドを順に進み、最後に閉じられることを確認。
- 最終ビルドでガイドの文字コントラスト、モンスター遭遇カードの基本報酬・助っ人表示、宝箱カードの演出・獲得表示・閉じる導線がSEの画面内に収まることを確認。宝箱はローカルの表示用データを使用。

画面確認は完了。画面キャプチャは [ParityReauditImplementation-20261029](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/) に保存。代表例は [マップ](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-map-final-se.png)、[簿記の対戦導線](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-rival-bookkeeping-route-se.png)、[前提バッジと問題](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-bookkeeping-question-se.png)、[結果](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-result-se.png)、[遭遇](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-encounter-final-se.png)、[宝箱](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-treasure-final-se.png)、[ガイド](/Users/apple/Desktop/bokiQuiz/build/ParityReauditImplementation-20261029/dungeon-guide-final-se.png)。

## 検証の範囲

- オンラインで戦闘を完了した際の精算、実際の通信障害／複数アカウント間の動作、広告配信、購入は未検証。通信・精算の異常系はローカルのテストで確認した。
- ピンチ倍率の制限と配線は実装済み。UIツールで2本指のピンチ操作を再現して確認するところまでは行っていない。
- `LocalCloudBackupEnabled` は `false` のまま。クラウドの本番ルール・データの変更、ストーリー冒険・151階以降・一時ブースト・追加／期間限定／5連ガチャの追加は行っていない。
