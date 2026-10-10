# itQuiz ⇔ bokiQuiz 差分（機能・画面・UI/UX）

> **移植状況（2026-10-08 時点）**
> - A のうち A-6（ストーリーモード）以外は移植済み。B（ダンジョン・ガチャ・おとも・コイン購入）は指示どおり旧版のまま。
> - 基準にした itQuiz は 2026-10-08 07:14 時点の作業ツリー。それ以降の itQuiz の変更は未反映。
> - IT 固有の中身は簿記用に差し替え済み：苦手克服10テーマ、初回3問、操作の案内ツアー、分析の分類（基礎／標準／応用 × 仕訳／帳簿・伝票／決算・財務諸表／原価計算）、アップデート情報、ローディングの豆知識、対戦カテゴリ。
> - 操作の案内ツアーは boki の画面構成に合わせ、「日商簿記3級 › 仕訳 基礎」を案内する。
> - E-1：苦手克服カードは itQuiz と同じく DEBUG ビルドのみ表示。E-2：分析タブは新しいダッシュボードに置き換わり、IT 試験名のタブは使われなくなった。
> - 未対応：E-3・E-4（Firebase Functions とルール）。未使用の旧ファイル（`Pentagon*Shape`、`ManagerListTabView`）と、ボスクイズ・旧ダンジョンの問題データには IT の内容が残っている。

- 比較対象: `~/Desktop/itQuiz/it`（作業ツリー＝最新）と `~/Desktop/bokiQuiz/boki`（`parity-port` ブランチの作業ツリー）
- 調査日: 2026-10-07
- 問題データ（QuizQuestion 配列）、商品ID・広告ユニットID・アプリ名などの置き換えは対象外
- bokiQuiz は 2026-08-27 に itQuiz をベースに作り直した版。itQuiz 側はその後**未コミットのまま**大きく進んでいて、下の A のほとんどはその期間に追加された機能

---

## A. itQuiz にあって bokiQuiz にない機能（未移植）

### A-1. 初回体験（オンボーディング）
| | itQuiz | bokiQuiz |
|---|---|---|
| チュートリアル | `TutorialModalView(onStartPractice:onSkip:)`：「おともと一緒に学習をはじめよう」の1画面と3つの案内行。ボタンは「はじめての3問」と「あとで試す・ホームを見る」 | 旧版の5ステップのスライド（ようこそ／学習モード／ダンジョン／ガチャ／準備完了）、「n / 5」表示とスキップ |
| 初回3問 | `InitialPractice*`：時間制限なしの3問 → 解説カード → 完了画面（`InitialPracticeCompletionView`） | なし |
| 復習リマインダーの許可 | `ReviewReminderOptInView`：3問を解いた後に通知の許可を案内し、翌日のリマインダーを予約（`scheduleInitialLearningReminder`） | なし（チュートリアルを閉じた直後に通知の許可を求める） |
| ホームの初回カード | スキップしたユーザーには `InitialPracticeHomeCard`（「はじめての3問」）を表示 | なし |
| 名前登録 | 初回は求めない（「名前の登録はあとからできます」） | 初回に `ChangeNameView`（isFlag）を表示 → `TutorialSpotlight` で「学習モード」→「日商簿記3級」をタップさせる |
| ATT（トラッキング許可） | 初回学習が終わるまで出さない（`isInitialLearningActive`） | このガードなし |
| 状態管理 | `InitialLearningFlow`（welcome → practice → reminder → home） | `startFlag`／`isFlag`／`tutorialNum`（Firebase に保存） |

### A-2. ホームの「今日の学習」
- `DailyReviewPillButton` と `DailyLearningCard`：「今日の3問」（`DailyQuickQuizStore`）と保存した誤答の復習（`DailyReviewStore`）を、進捗付きでホームに表示する
- 通知（`.dailyLearning` とレビュー通知）をタップすると、途中の3問を再開する。bokiQuiz は通知をタップしても学習モードを開くだけ
- 表示回数などの計測（`GrowthAnalytics.logDailyLearningCardView`）

### A-3. 苦手克服（復習）のリニューアル
| | itQuiz | bokiQuiz |
|---|---|---|
| 入口 | 学習モード画面の先頭に「苦手克服」カード。ほかにリザルトの「間違えた問題を今すぐ復習」カード、ホームの今日の学習 | **入口が見当たらない**（`QuizIncorrectAnswerListView` を開くのは未使用の `ManagerListTabView` だけ） |
| ホーム | `WeaknessReviewHomeContent`：状況に応じたおすすめ（`ReviewHomeResolver`）、ステップ表示、今後の予定、おとものコメント | 旧版の「苦手克服ホーム」：段階カード（1日後／3日後／克服直前）、苦手分野、克服図鑑 |
| テーマ別コース | `WeaknessCourse*`／`WeaknessTopicListView`／`ThemeIntroductionView`／`ThemeSessionResultView`。無料は1テーマ、プレミアムは全10テーマ | なし |
| 集中特訓 | `FocusedTrainingView`（苦手分野を集中して演習） | 「◯◯を集中特訓する」ボタンだけ |
| 復習の演習画面 | `ReviewExerciseContent`：時間帯で変わる庭の背景（`ReviewGardenBackground`）、白ひげモンスター、「わからない・解説を見る」ボタン、最終ステージのバッジ、`ReviewSessionResultScreen` | 通常のクイズ画面と同じ |
| 誤答の保存 | `LocalIncorrectAnswerStore`：端末に保存してオフラインでも使え、クラウドとマージ。`LocalReviewScheduleStore` | Firebase のみ |
| 無料枠 | `ReviewAccessPolicy`：無料は1日5問まで | 復習はプレミアム限定 |
| その他 | 回復ガイドのシート（`WeaknessRecoveryGuideSheet`）、ストアと連動した克服図鑑 | — |

### A-4. 学習モード画面（ManagerListView）
- itQuiz：`LearningModeGlassCard` で各コースに**回答数と正答率**を表示（`refreshAccuracy`）、先頭に苦手克服カード、オフラインでも開ける
- bokiQuiz：4コースのカード（3級／2級／目的別トレーニング／発展・実務学習）だけで、正答率と苦手克服カードはない。タブでもホームのボタンでも、オフライン時は `OfflineUnavailableView` を表示する

### A-5. 分析タブ
| | itQuiz | bokiQuiz |
|---|---|---|
| 画面 | `LearningAnalysisView`：直近の正答率、週の学習、おすすめ、復習、活動の各カードと、分析画面から始める練習。無料は「基本のみ」 | 旧版の2タブ（回答数（月間）の棒グラフ／レーダーチャート）。プレミアム以外はロック画面を重ねる |
| 正答率 | `AccuracyDashboard`：全体の正答率、得意・苦手のバランス、分野別の記録、次の学習のヒント | `PentagonManagerView` の3タブ。**タブ名が「ITパスポート／基本情報技術者試験／応用情報技術者試験」のまま**（IT 用の文言が残っている） |

### A-6. ストーリーモード（新規）
- `StoryAdventureView`／`AdventureMapView`／`ChapterTwo*`：森のマップを進む冒険（会話・イベントシート・ピンチ操作）。ホームの横長タイル「ストーリーモード」から開く
- 関連アセットは `Story*`・`Adventure*`・`StorySprite*` で約40種
- bokiQuiz には丸ごとない

### A-7. ホーム画面のレイアウト
| | itQuiz | bokiQuiz |
|---|---|---|
| 「挑戦する」 | `HomeModeTile`（横長のイラストタイル `*LandscapeV2`）：**学習モード｜ダンジョン**、その下に横長のストーリーモード | `CompactHomeFeatureCard`：**ダンジョン（スタミナ x/100 を表示）｜学習モード**（並び順が逆） |
| 背景 | 背景画像だけ | 背景画像の上に白のグラデーションを2枚重ねる |
| ヘッダー | お知らせベル（`AppUpdateBellButton`、未読バッジあり）。コイン表示は1行・数字は等幅 | ベルなし |
| DEBUG | — | ボタン画像を切り替えるメニュー（迷宮／学習） |

### A-8. アップデート情報
- itQuiz：`AppUpdate`／`AppUpdateSheet`。最新のお知らせを1回だけ自動で表示し、ヘッダーのベルと設定の「アップデート情報」（履歴）からも見られる
- bokiQuiz：`RootView` にある `SocialFeaturesUpdateView`（週間リーグ・フレンド・ギルドの告知）を、キャンペーンごとに1回表示する。itQuiz ではすでに削除された仕組み

### A-9. データの引き継ぎ（Apple ID）
- itQuiz：設定の「データの引き継ぎ（Apple ID）」（`AccountLinkView`、Sign in with Apple）。entitlements に `com.apple.developer.applesignin` がある
- アカウント削除：itQuiz は Apple 連携を取り消してから削除し、失敗したらアラートを出す。bokiQuiz は `deleteUserAccount` を呼ぶだけで、エラー表示はない
- bokiQuiz にはどれもない

### A-10. ポップアップの重なり制御
- itQuiz：`canPresentHomePrompt` で、別の画面やモーダルを表示している間は出さない。`LaunchPromptGate` で1回の起動につき販促は1つまで。他アプリの案内は**3日に1回**まで（`OtherAppsPromotionPreference.isDue`）。ログインボーナスが出る日は他アプリの案内を出さない。ポップアップが出せなかったときは起動回数カウンタを進めない
- bokiQuiz：旧ロジック。ログインボーナスがある日は10秒後に他アプリの案内も表示するなど、重なりを制御していない

### A-11. 広告まわり
- `InterstitialOpportunityCoordinator`：インタースティシャルを学習1セットごとに回数で制御する（itQuiz）
- `AdFreeUpsellToast`：広告のあとに「プレミアムなら、学習中の広告なし」を表示する
- `AdPresenterResolver`：表示元の ViewController を自動で解決する
- リワード広告：`SharedRewardAdStore` と表示場所ごとの `RewardAdPlacement`
- 設定の「広告を非表示にする」：itQuiz は加入者には表示しない。bokiQuiz は常に表示する
- ホームの `Interstitial`／`Reward`：itQuiz は `@StateObject`、bokiQuiz は `@ObservedObject`（再描画のたびに作り直される）

### A-12. 課金画面（PreView／SubscriptionView／SubModalView）
- itQuiz で追加されたもの：`PremiumPalette`／`PremiumBackdrop`／FAQ／`PremiumTrustChip`、利用規約・プライバシー・解約方法のシート（`PremiumLegalSheet`）、**週額プラン**、月あたりの換算価格、無料トライアルの表示（`IntroOfferInfo`）、商品を読み込めなかったときの表示（`StoreProductLoadState`）、加入状況の計測（`SubscriptionLifecycleAnalytics`）、ペイウォールの表示・閉じたときの計測
- 表示元（source）：itQuiz には `.course`／`.analysis`／`.review(incorrectCount:)` があり、表示元に合わせて文言を変える
- 比較表：
  - itQuiz：苦手克服テーマ（無料1テーマ／全10テーマ）、集中特訓、学習分析（基本のみ／すべて）、復習（1日5問／全部）
  - bokiQuiz：学習グラフ分析（－／✓）、復習（－／✓）

### A-13. 結果画面
- `QuizResultView`（itQuiz）：「間違えた問題を今すぐ復習」カード、初回3問の完了画面、無料復習の完了カード（「残りn問を解放」）、復習セッションの結果画面
- `StoryQuizResultView`（ダンジョンの結果、itQuiz）：リワード広告で追加コイン、アイテム報酬（`InventoryReward`）、お祝い演出の後のレビュー依頼、結果と統計のタブ

### A-14. クイズ画面（QuizView／AnswerSelectionView／モーダル）
- `QuizBattleLayoutMetrics`：画面の高さに合わせて、問題文・モンスター・選択肢のサイズを配分する
- `QuizMonsterImpactView`／`QuizAttackEffectView`：攻撃エフェクトとダメージ数値（−n）を表示する（`MonsterCombo.swift`）
- 選択肢：誤答をパルスで強調し、「視差効果を減らす」に対応、多重タップを防止
- 問題が0件のときに「戻る」ボタンを出す、`ReviewQuestionProgressView`
- `ModalExplanationView`：続行ボタンの文言を変えられる、解説を隠すコールバック
- `ModalView`：終了ボタンの文言と動作、ヘルプの動作を変えられる
- bokiQuiz では、無限モードのとき「開発者モード ∞」バッジが出る（itQuiz では出ない）

### A-15. ダンジョン（※bokiQuiz は意図的に旧版。B を参照）
- itQuiz：**全300階・6章**（`DungeonChapterInfo`：森→洞窟→深層→防衛要塞→機巧遺跡→総合試練）。151〜300階は拡張分（`DungeonExpansion`、専用のモンスター・宝箱・ボスのアート 約180種）
- ブースト（`DungeonBoostType`：ATK+／シールド／COIN+）、HUD の刷新（`StoryHud*`）、ミッションの進捗表示、区間トラック、タイルの状態バッジ
- スタミナ不足モーダル：itQuiz は回復薬／広告で+30／**3問復習して+5**、次の回復までの時間を表示。bokiQuiz は旧版（「1分に1スタミナ回復」と広告ボタン）

### A-16. ガチャ・おとも・コイン購入（※bokiQuiz は意図的に旧版。B を参照）
- ガチャ一覧：itQuiz は6種（レギュラー／幸福／メカ／神／守護／**深海**）をピックアップのヒーローカードで表示し、`GachaTheme` を使う。ホームのボタンからは一覧を開く
- ガチャ演出：itQuiz はオーブが割れる演出とスキップボタン
- おとも図鑑：itQuiz は収集率、レアリティのフィルタ、カード UI、詳細のオーバーレイ
- おとも一覧：itQuiz は詳細が新レイアウトで、切り替え前に確認アラートを出す
- コイン購入：itQuiz は `CoinPurchasePackageCard`（StoreKit の価格を表示、「人気」バッジ）。bokiQuiz は画像のボタン

### A-17. その他の細かい差分
- 通知：itQuiz は起動時、**許可済みのときだけ**登録する（`registerForRemoteNotificationsIfAuthorized`）。bokiQuiz は起動のたびに `requestAuthorizationAndRegister` を呼ぶ
- 計測：`GrowthAnalytics`（初回起動・通知の開封・オンボーディングの操作・学習カード）がある。許可を求めたきっかけ（source）も記録する
- `AuthManager`：匿名サインインのリトライ（`attemptAnonymousSignIn`）、`fetchAdventurePlayerStats`
- ホームの初期化：itQuiz はユーザーの初期化が確定してからプロフィールやログインボーナスを読み込む（`loadInitializedHome`）。ユーザーの切り替えにも対応
- ゲリラバトル：一時停止モーダル（「クイズに戻る」と「ホームに戻る」）
- `ChangeNameView`：前後の空白を除いてから保存する
- `RankModalView`：itQuiz にはサウンドのオンオフボタンがある
- DEBUG 用の起動引数プレビュー（`-WeaknessCoursePreview` など）

---

## B. bokiQuiz で意図的に旧版へ戻しているもの（コミット履歴で確認）
| コミット | 内容 |
|---|---|
| `4b1a2755` | ダンジョン一式を旧 bokiQuiz に戻した（StoryView／PositionViewModel／StoryQuiz*／Story*Modal／スタミナモーダル） |
| `73a235bb` | ガチャ・おとも図鑑・おとも一覧・コイン購入を旧版に戻した。神ガチャと守護ガチャは「ご利用いただけません」のスタブ |
| `375e3c99` | ダンジョンのアート21種を旧ベクター版に戻した。電太くんを追加 |

→ A-15 と A-16 は「itQuiz に合わせるか」を改めて判断する必要があります。

## C. bokiQuiz にだけあるもの（簿記固有で、残すもの）
- `BookkeepingLearningView`：級別コース（3級／2級／目的別／発展）→ セクション → レッスン（問題数を表示）。最初のレッスンをスポットライトで案内する
- 問題ファイル：`Grade2*Questions.swift`、`Grade3ClosingComprehensiveQuestions.swift`、それぞれの ListView（未コミット）
- 税務：`Quiz*ZeimuListView` ×4、`QuizLevel` に `.itZeimu`／`.infoZeimu`／`.appliedZeimu`／`.zeimu` を追加
- ボスクイズ：`QuizBossView`、`BossManagerListView`、`QuizGoburin`／`Kaijyu`／`ShinjyuListView`
- `RewardModalView`、`ScaleButtonStyle`（旧ガチャ用）
- `RateManager`：分野名を簿記用に変えたもの
- `Docs/`：問題作成用のプロンプト

## D. itQuiz では削除・置き換え済みで、bokiQuiz に残っているもの
- `SocialFeaturesUpdateView`（→ itQuiz では AppUpdate に置き換え）
- 設定の DEBUG 項目「デモデータを投入」（`DemoDataSeeder`）と「起動ロゴのパターン」（`SplashLogoStyleDeveloperView`）
- 週間リーグのデモメンバー（`mergingDemoMembers`）
- ホームのボタン画像の DEBUG 切り替え（`HomeDungeonButtonArtwork`／`HomeTrainingButtonArtwork`）
- `TutorialSpotlight(onAdvance:)`：タップで次へ進める（itQuiz にはない）
- `HelpModalView(optOutAction:)`

## E. 確認が必要な点
1. **苦手克服の入口**：bokiQuiz では画面への導線が見当たらない（A-3）
2. **分析タブの文言**：`PentagonManagerView` のタブ名が IT 試験名のまま（A-5）
3. **Firebase Functions**：itQuiz のリポジトリには `functions/` があり、プッシュ通知・週間リーグの集計・復習リマインダー・App Store 通知を担っている。bokiQuiz のリポジトリにはない。boki の Firebase プロジェクトに同じ Functions がデプロイされているか要確認（ないと週間リーグの締めや通知が動かない）
4. **Firebase ルール**：`firebase-rules-*.json` も itQuiz にしかない
