# 簿記問題の配置表

## 画面構成

学習モードは、次の5コースと共通の苦手復習で構成する。

1. 日商簿記3級
2. 日商簿記2級（商業簿記・工業簿記）
3. 日商簿記1級（商業簿記・会計学・工業簿記・原価計算）
4. 目的別トレーニング
5. 発展・実務学習

「目的別トレーニング」は問題を複製せず、級別コースと同じ問題セットを再利用する。

## 既存問題の配置

| 新しい配置 | 既存問題セット | 問題数 |
|---|---|---:|
| 3級 / 簿記の基本 | `QuizSystemKikakuListView` | 193 |
| 3級 / 仕訳 基礎 | `QuizITBasicList` | 162 |
| 3級 / 帳簿・伝票 | `QuizITStrategyListView` | 251 |
| 3級 / 帳簿・伝票 演習 | `QuizSystemKaihatuListView` | 150 |
| 3級 / 決算・財務諸表 | `QuizITTechnologyListView` | 160 |
| 3級 / 決算・財務諸表 演習 | `QuizSystemSekkeiListView` | 307 |
| 2級商業 / 仕訳・取引処理 | `QuizInfoBasicListView` | 197 |
| 2級商業 / 仕訳 応用演習 | `QuizAppliedBasicListView` | 190 |
| 2級商業 / 資産・負債・外貨 | `Grade2CommercialAssetsQuestions` | 208 |
| 2級商業 / 本支店・連結会計 | `Grade2CommercialConsolidationQuestions` | 248 |
| 2級商業 / 帳簿・伝票 | `QuizInfoStrategyListView` | 168 |
| 2級商業 / 帳簿・伝票 応用演習 | `QuizAppliedStrategyListView` | 169 |
| 2級商業 / 決算・財務諸表 | `QuizInfoTechnologyListView` | 186 |
| 2級商業 / 商業簿記 総合 | `QuizAppliedTechnologyListView` | 158 |
| 2級工業 / 原価計算の基礎・CVP | `QuizITManagementListView` | 268 |
| 2級工業 / 原価管理・予算分析 | `QuizInfoManagementListView` | 173 |
| 2級工業 / 製造間接費・原価計算 | `QuizAppliedManagementListView` | 423 |
| 2級工業 / 直接・部門別原価計算 | `QuizSystemUnyouHoshuListView` | 167 |
| 1級 / 商業簿記 | `Grade1CommercialQuestions` | 100 |
| 1級 / 会計学 | `Grade1AccountingQuestions` | 100 |
| 1級 / 工業簿記 | `Grade1IndustrialQuestions` | 100 |
| 1級 / 原価計算 | `Grade1CostQuestions` | 100 |
| 発展・実務 / 税務・会社法 基礎 | `QuizAppliedZeimuListView` | 250 |
| 発展・実務 / 税務実務 | `QuizInfoZeimuListView` | 169 |
| 発展・実務 / 法人税・会社法 演習 | `QuizSystemZeimuListView` | 290 |

`QuizITZeimuListView`は`QuizITBasicList`と内容が重複するため、学習一覧には表示しない。

## 1級の問題

[日商簿記1級](https://www.kentei.ne.jp/bookkeeping/class1) の4科目について、[2026年度の出題区分表](https://www.kentei.ne.jp/bookkeeping/exam-list) から主な論点を選び、解説付きの4択問題を作成した。全範囲を網羅する模擬試験ではない。

- 各科目100問。単独の20問と事例別の80問を収録。事例別の問題は1行目を共通の条件とし、同じ条件の設問を分散して出題する。
- 1問90秒。科目別の正答率には `grade1Commercial`、`grade1Accounting`、`grade1Industrial`、`grade1Cost` を使う。復習では応用レベルの既存の保存先を使い、出題元の科目を保持する。
- 追加時は問題IDを維持し、問題数と正解位置の分布を `Scripts/validate_bookkeeping_question_bank.py` で確認する。
- 2級・3級の対戦やダンジョンの出題範囲は変更しない。

## 優先して追加する問題

3級の試算表・精算表・決算整理・財務諸表は、以前に139問を追加済み。2026年10月7日は全21分野へ計168問、10月8日は各100問・計2,100問を追加し、総数は4,487問になった。以下は、今後さらに拡充する際の論点候補。

| 優先度 | コース | 追加する論点 | 推奨数 |
|---:|---|---|---:|
| 1 | 2級商業 | 有価証券、固定資産、リース、引当金、外貨建取引 | 60 |
| 2 | 2級商業 | 株式会社会計、税効果会計 | 40 |
| 3 | 2級商業 | 本支店会計、連結会計 | 60 |
| 4 | 2級工業 | 材料費、労務費、経費、製造間接費 | 60 |
| 5 | 2級工業 | 個別原価計算、総合原価計算 | 60 |
| 6 | 2級工業 | 標準原価計算、差異分析、CVP、直接原価計算 | 60 |

## 注意事項

- 現在の問題形式は4択式のみで、金額入力や精算表入力には未対応。
- 税務申告、税法の期限、会社法の手続問題は、日商簿記2級・3級のコア問題として扱わない。
- 新しい問題には安定した`id`を付け、既存問題と問題文が重複しないことを確認する。
- 問題追加は20問程度の単位で行い、正答・解説・勘定科目をレビューしてから次の単位へ進む。

## 2026年10月7日の追加

全21分野へ各8問、計168問を追加。学習用問題セットは2,219問から2,387問となった。目的別トレーニングは同じ問題セットを再利用するため合計には重複算入しない。

追加内容、適用年度、実務制度の確認元は [2026年度問題追加記録](Bookkeeping2026QuestionUpdate.md) を参照。

## 2026年10月8日の追加

ブラウザのChatGPTで全21分野に各100問、計2,100問を作成し、検証・修正後に取り込み済み。学習用問題セットは2,387問から4,487問となった。画面の問題数と目的別トレーニングも更新した。生成元・修正・検証は [2026年度問題追加記録](Bookkeeping2026QuestionUpdate.md) を参照。
