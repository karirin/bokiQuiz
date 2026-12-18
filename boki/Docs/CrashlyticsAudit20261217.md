# Crashlytics 導入状況

2026年12月17日調査。App Store Connect の簿記クエスト以外の40件が対象です。準備中のアプリも含みます。

公開版とバージョン・ビルド番号が一致するアーカイブを17本確認し、3本でCrashlyticsを検出しました。残りの23本は別のビルドを調べたものと、アーカイブを照合できなかったものに分けています。

- アプリ名からApp Store Connect、報告状況からFirebaseに移動できます。各プロジェクトの閲覧権限が必要です。
- Firebaseの集計は調査時点までの89日間です。「期間内の報告なし」は集計に対象イベントがなく、「レポートなし」はFirebaseのレポートを取得できなかったことを示します。どちらもSDKの有無やエラーの有無を単独で判断できません。表の「—」は対象データが確認できなかった欄です。
- familyPaletteの5件は1.1.2と1.1.3の合計です。Firebaseで最新リリースとして1.1.5 (9)が表示され、12月11日から17日のクラッシュのないセッションは100%でした。
- 推しログはアプリ本体にSDKが入っています。Xcodeプロジェクトにシンボルファイル（dSYM）の自動送信処理が見当たらないため、手動送信や別の配信手順で補っているかは未確認です。

## 調査後に追加した3本と簿記クエスト（2026年12月17日）

配信中のソースを基にCrashlyticsを組み込み、各プロジェクトにアプリ本体のdSYMを送信しました。開発中のソースにも反映しています。下の調査表は更新前の配信版の記録です。

12月17日8時時点で、IT・FP・簿記は審査待ちで、承認後に自動公開される設定です。中学は手動公開の設定を維持しています。

| アプリ | バージョン（ビルド）と提出状況 | Firebaseでのエラー名 | App Storeのプライバシー申告 |
|---|---|---|---|
| [簿記クエスト](https://appstoreconnect.apple.com/apps/6740277636/distribution/ios/version/inflight) | 10.27（10.54）[審査提出済み](https://appstoreconnect.apple.com/apps/6740277636/distribution/reviewsubmissions/details/619ff559-7d45-4899-b420-b7097ac3f5b1) | [Boki.Startup](https://console.firebase.google.com/project/bokiquiz/crashlytics) | [クラッシュデータの用途にアプリの機能を追加](https://appstoreconnect.apple.com/apps/6740277636/distribution/privacy) |
| [ITクエスト](https://appstoreconnect.apple.com/apps/6469339499/distribution/ios/version/inflight) | 10.41.1（51）[審査提出済み](https://appstoreconnect.apple.com/apps/6469339499/distribution/reviewsubmissions/details/14253d54-639f-4661-8865-d1c422464487) | [ITQuest.Startup](https://console.firebase.google.com/project/itquiz-9b027/crashlytics) | [クラッシュデータを追加し、その他の診断データの用途も更新](https://appstoreconnect.apple.com/apps/6469339499/distribution/privacy) |
| [FPクエスト](https://appstoreconnect.apple.com/apps/6476828253/distribution/ios/version/inflight) | 3.9.23（3.9.28）[審査提出済み](https://appstoreconnect.apple.com/apps/6476828253/distribution/reviewsubmissions/details/b68cc35d-e566-4399-b51c-259bf1537047) | [FPQuest.Startup](https://console.firebase.google.com/project/moneyquiz-b9258/crashlytics) | [クラッシュデータに加え、その他の診断データを追加](https://appstoreconnect.apple.com/apps/6476828253/distribution/privacy) |
| [中学クエスト](https://appstoreconnect.apple.com/apps/6748610717/distribution/ios/version/inflight) | 1.9.12（1.9.25）ビルド選択済み・未提出 | [ChugakuQuest.Startup](https://console.firebase.google.com/project/chugaku-365e9/crashlytics) | [「データを収集しない」との申告を要確認](https://appstoreconnect.apple.com/apps/6748610717/distribution/privacy) |

中学クエストでは、認証とユーザーID、学習記録とゲームの進行、ギルドの紹介文、問い合わせ、購入履歴、通知、広告、利用状況の解析、クラッシュと診断情報の処理を確認しました。公開中の申告を変更する前に、ソースから判断できない運営側の追加利用や外部提供の有無を確認します。

IT・簿記・中学では一部の外部ライブラリのdSYMが含まれないという警告があり、その部分は関数名や行番号が表示されない可能性があります。実機からのクラッシュ報告の受信は未確認です。

配信後は対象のビルドを選び、イベントのカスタムキーで `first_launch` が `true` のものを確認します。`launch_stage` はFirebase初期化後から到達した最も先の段階です。初期化より前の終了ではキーが残らない場合があります。通常の起動回数や離脱数はこの記録だけでは分かりません。

- `configured` → `loading` → `home` → `welcome` → `quiz` → `answered` の順に更新します。表示しない画面は飛ばします。
- クラッシュ以外のエラーは、復元失敗（1）、匿名認証失敗（2）、起動のタイムアウト（3、ITとFP）、プロフィール初期化失敗（4）、ホームのタイムアウト（5）です。各種類を起動ごとに初回だけ記録します。
- 追加したエラー情報は処理名と、取得できた場合の元のエラー番号です。アカウントID、解答内容、元のエラーメッセージは追加していません。

## 配信版のビルドにSDKあり（3本）

| アプリ | 配信版 | 確認したアーカイブ | Firebaseの状況と補足 |
|---|---|---|---|
| [familyPalette](https://appstoreconnect.apple.com/apps/6818494894/distribution) | 1.1.5 | 1.1.5 (9) | [過去に5件受信。直近7日間のクラッシュなし](https://console.firebase.google.com/project/kazokuboard-3a7b1/crashlytics) |
| [ことの葉](https://appstoreconnect.apple.com/apps/6784261067/distribution) | 1.5 | 1.5 (9) | [アプリ検出済み。初回のクラッシュ報告待ち](https://console.firebase.google.com/project/hitokoto-e62dd/crashlytics) |
| [推しログ](https://appstoreconnect.apple.com/apps/6746085816/distribution) | 4.10.1 | 4.10.1 (2026112101) | [アプリ検出済み。初回のクラッシュ報告待ち](https://console.firebase.google.com/project/osimono/crashlytics)。dSYM自動送信の設定を確認できず |

## 配信版のビルドにSDKなし（14本）

| アプリ | 配信版 | 確認したアーカイブ | Firebaseの状況と補足 |
|---|---|---|---|
| [AImate](https://appstoreconnect.apple.com/apps/6757310433/distribution) | 2.6.1 | 2.6.1 (2026121604) | [レポートなし](https://console.firebase.google.com/project/aisns-4ea20/crashlytics) |
| [FPクエスト](https://appstoreconnect.apple.com/apps/6476828253/distribution) | 3.9.22 | 3.9.22 (3.9.27) | [レポートなし](https://console.firebase.google.com/project/moneyquiz-b9258/crashlytics) |
| [ITクエスト](https://appstoreconnect.apple.com/apps/6469339499/distribution) | 10.41 | 10.41 (31) | [期間内の報告なし](https://console.firebase.google.com/project/itquiz-9b027/crashlytics) |
| [Seiton](https://appstoreconnect.apple.com/apps/6764095440/distribution) | 1.7 | 1.7 (18) | [レポートなし](https://console.firebase.google.com/project/seiton-a03cd/crashlytics) |
| [にほんごクエスト](https://appstoreconnect.apple.com/apps/6805923789/distribution) | 1.6.4 | 1.6.4 (13) | [レポートなし](https://console.firebase.google.com/project/nihongo-quiz-app-9r6f3/crashlytics) |
| [ねことつづく](https://appstoreconnect.apple.com/apps/6826005284/distribution) | 1.0 | 1.0 (3) | [レポートなし](https://console.firebase.google.com/project/nekototuduku/crashlytics) |
| [ふたりごと](https://appstoreconnect.apple.com/apps/6772109084/distribution) | 1.21 | 1.21 (3.8) | [レポートなし](https://console.firebase.google.com/project/pairpet-21cca/crashlytics) |
| [ココロ島](https://appstoreconnect.apple.com/apps/6792728974/distribution) | 1.1 | 1.1 (1) | [レポートなし](https://console.firebase.google.com/project/kokorotou-fea6f/crashlytics) |
| [ヒトコマ](https://appstoreconnect.apple.com/apps/6792496193/distribution) | 1.2 | 1.2 (2.3) | [レポートなし](https://console.firebase.google.com/project/hitokoma-e39b6/crashlytics) |
| [ペアハート](https://appstoreconnect.apple.com/apps/6743288932/distribution) | 2.15 | 2.15 (28) | [レポートなし](https://console.firebase.google.com/project/tunagu-ab993/crashlytics) |
| [ペア精算](https://appstoreconnect.apple.com/apps/6782088146/distribution) | 1.6 | 1.6 (7) | [レポートなし](https://console.firebase.google.com/project/pairkaikei/crashlytics) |
| [中学クエスト](https://appstoreconnect.apple.com/apps/6748610717/distribution) | 1.9.11 | 1.9.11 (1.9.21) | [レポートなし](https://console.firebase.google.com/project/chugaku-365e9/crashlytics)。Podfileに記載あり |
| [小学クエスト](https://appstoreconnect.apple.com/apps/6711333088/distribution) | 5.15 | 5.15 (3.41) | [期間内の報告なし](https://console.firebase.google.com/project/drillquiz-5c5b3/crashlytics) |
| [推し恋](https://appstoreconnect.apple.com/apps/6751030052/distribution) | 2.9.5 | 2.9.5 (2026.12.14) | [レポートなし](https://console.firebase.google.com/project/osidate-a38c2/crashlytics) |

## 別バージョンのアーカイブでのみ確認。確認したビルドにはSDKなし（7本）

| アプリ | 配信版 | 確認したアーカイブ | Firebaseの状況と補足 |
|---|---|---|---|
| [AIクエスト](https://appstoreconnect.apple.com/apps/6841806057/distribution) | — | 1.0 (22) | [レポートなし](https://console.firebase.google.com/project/aiquest-learning-2026/crashlytics) |
| [こもれび市のまちづくり](https://appstoreconnect.apple.com/apps/6846479209/distribution) | — | 0.1 (15) | [レポートなし](https://console.firebase.google.com/project/town-diorama-6846479209/crashlytics) |
| [もぐコロ](https://appstoreconnect.apple.com/apps/6837700324/distribution) | 1.1.1 | 1.1.2 (143) | [レポートなし](https://console.firebase.google.com/project/foodpile-app-f3xs565/crashlytics) |
| [ペたログ](https://appstoreconnect.apple.com/apps/6816309349/distribution) | 1.5 | 1.6 (9) | [レポートなし](https://console.firebase.google.com/project/petalog-4c440/crashlytics) |
| [宅建クエスト](https://appstoreconnect.apple.com/apps/6801686545/distribution) | 1.6 | 1.3 (6) | [レポートなし](https://console.firebase.google.com/project/takken-e8eef/crashlytics) |
| [英語クエスト](https://appstoreconnect.apple.com/apps/6477769441/distribution) | 1.9.7 | 1.9.8 (8) | [レポートなし](https://console.firebase.google.com/project/egquiz-4dd0c/crashlytics) |
| [高校クエスト](https://appstoreconnect.apple.com/apps/6761913492/distribution) | 1.9 | 1.9.1 (8) | [レポートなし](https://console.firebase.google.com/project/koukou-c5338/crashlytics)。Podfileに記載あり |

## 配信ビルドのSDK有無は未確認（16本）

| アプリ | 配信版 | 確認したアーカイブ | Firebaseの状況と補足 |
|---|---|---|---|
| [BuildApp](https://appstoreconnect.apple.com/apps/6448512245/distribution) | — | 未照合 | [レポートなし](https://console.firebase.google.com/project/message-ff19f/crashlytics) |
| [BuildTimer](https://appstoreconnect.apple.com/apps/6448892333/distribution) | 1.4 | 未照合 | [レポートなし](https://console.firebase.google.com/project/buildtimer-ada76/crashlytics) |
| [DrawGoal：目標達成支援アプリ](https://appstoreconnect.apple.com/apps/6451417773/distribution) | 1.1 | 未照合 | [レポートなし](https://console.firebase.google.com/project/goal-2e4c5/crashlytics) |
| [Loop - 話して身につく英語学習](https://appstoreconnect.apple.com/apps/6801157498/distribution) | 1.0 | 未照合 | [レポートなし](https://console.firebase.google.com/project/eigoapp-441ea/crashlytics)。手元のXcodeプロジェクトにSDK参照なし |
| [Qアラート](https://appstoreconnect.apple.com/apps/6499138446/distribution) | 1.3 | 未照合 | [期間内の報告なし](https://console.firebase.google.com/project/pushquiz-3a897/crashlytics) |
| [Salary](https://appstoreconnect.apple.com/apps/6760937427/distribution) | — | 未照合 | — |
| [SalaryLive](https://appstoreconnect.apple.com/apps/6760939941/distribution) | 1.1 | 未照合 | [レポートなし](https://console.firebase.google.com/project/salary-aeed3/crashlytics) |
| [sabusuku](https://appstoreconnect.apple.com/apps/6468894857/distribution) | — | 未照合 | [レポートなし](https://console.firebase.google.com/project/sabusuku-acbdd/crashlytics) |
| [ご褒美ToDo](https://appstoreconnect.apple.com/apps/6474063404/distribution) | 1.5 | 未照合 | [レポートなし](https://console.firebase.google.com/project/reward-31d3f/crashlytics) |
| [サラリー](https://appstoreconnect.apple.com/apps/6670354348/distribution) | 1.7 | 未照合 | [期間内の報告なし](https://console.firebase.google.com/project/kyuyo-36bd6/crashlytics) |
| [シュウカン](https://appstoreconnect.apple.com/apps/6480456838/distribution) | 1.7 | 未照合 | [期間内の報告なし](https://console.firebase.google.com/project/smallgoal-57032/crashlytics) |
| [プログラミング王](https://appstoreconnect.apple.com/apps/6451335541/distribution) | 1.5 | 未照合 | [レポートなし](https://console.firebase.google.com/project/programming-3efcc/crashlytics) |
| [ペルソナ](https://appstoreconnect.apple.com/apps/6462814202/distribution) | — | 未照合 | [レポートなし](https://console.firebase.google.com/project/persona-4070a/crashlytics) |
| [ミスった〜](https://appstoreconnect.apple.com/apps/6459060832/distribution) | — | 未照合 | — |
| [メイクToDo](https://appstoreconnect.apple.com/apps/6741789561/distribution) | 1.1 | 未照合 | [期間内の報告なし](https://console.firebase.google.com/project/todo-34555/crashlytics) |
| [漢字クエスト](https://appstoreconnect.apple.com/apps/6841805624/distribution) | — | 未照合 | [レポートなし](https://console.firebase.google.com/project/kanji-quest-f3xs565/crashlytics) |
