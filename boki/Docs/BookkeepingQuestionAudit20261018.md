# 簿記問題の精査・修正記録

確認日：2026年10月18日。学習コースの既存問題を対象に、正解設定・解説・単一正解性と制度条件を点検した。

**145問を修正済み。** 最初の精査で指摘した78問に加え、税務・会社法の周辺を再確認して67問の誤採点・条件不足・誤説明を修正した。仕訳基礎の接続漏れ108問も復旧し、54問から162問、全体は4,379問から4,487問となる。全145問の修正前後は [修正記録JSON](BookkeepingQuestionCorrections20261018.json) に保存した。

以下のQ01〜Q23は**修正前に確認した問題の記録**であり、すべて対応済み。問題の並び順と既存IDを保ち、問題文・選択肢・正解番号・解説を修正した。

## 修正したファイル

| 対象 | 内容修正数 |
|---|---:|
| [税務・会社法基礎](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift) | 92問 |
| [税務実務](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift) | 50問 |
| [補助簿の分類](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedStrategyListView.swift:479) | 1問 |
| [棚卸資産の評価方法](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoBasicListView.swift:821) | 1問 |
| [営業外費用の正解](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoTechnologyListView.swift:370) | 1問 |

このほか、[仕訳基礎の配列](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizITBasicListView.swift:612)に既存の108問を接続した。

## 修正前の確認範囲

- 実際の型と配列をSwiftでコンパイルして抽出した全21コース4,379問について、4択、正解番号の範囲、空解説、選択肢の重複、設定済みIDの重複を確認。これらの形式不良は0件。
- 内容は税務・会社法基礎の旧142問、税務実務の旧61問、および他分野で抽出した不整合候補を重点確認。全4,379問を独立に解き直した保証ではない。
- 追加2,100問は既存の `python3 Scripts/validate_bookkeeping_swift.py` が成功。これは生成元JSONとの一致等を確認するもので、会計上の正しさの保証ではない。
- 4,319問のSwiftリテラルから計算式2,518件・仕訳候補477件を抽出。検出された計算5件・借貸2件は、全式・複合仕訳を読み直すと誤検出または有利差異の符号表現だった。

## 最初の精査で確認した問題（78問・修正済み）

P1は誤採点・誤知識に直結する問題、P2は単一正解性や教材の現行性を改善すべき問題。各項目の行番号は維持しているため、リンク先には修正後の内容が表示される。修正前の全問題文・選択肢・正解・修正候補は [機械可読の精査記録](BookkeepingQuestionAudit20261018.json) に保存した。

### Q01 正解番号と解説が食い違う

P1・22問。収益を問う問題で仕入高・支払利息、資産売却益を問う問題で費用を正解にするなど、22問で解説が指す答えと採点対象が異なる。JSONには解説と内容を照合した修正候補を記載した。特別償却の対象は制度を特定し、監査役の職務は業務監査も含むことを補うとより正確になる。

- QuizAppliedZeimuListView.swift：[200行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:200)、[255行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:255)、[343行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:343)、[431行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:431)、[486行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:486)、[541行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:541)、[563行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:563)、[585行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:585)、[673行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:673)、[860行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:860)、[904行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:904)、[948行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:948)、[981行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:981)、[1047行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1047)、[1168行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1168)、[1212行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1212)、[1256行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1256)、[1267行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1267)、[1278行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1278)、[1311行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1311)
- QuizInfoTechnologyListView.swift：[370行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoTechnologyListView.swift:370)
- QuizInfoZeimuListView.swift：[322行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:322)

| ファイルと行 | 修正前の正解 | 精査時の修正候補 |
|---|---|---|
| QuizAppliedZeimuListView.swift:200 | 仕入高 | 売上高 |
| QuizAppliedZeimuListView.swift:255 | 仕入高 | 受取利息 |
| QuizAppliedZeimuListView.swift:343 | 固定資産税 | 購入代金 |
| QuizAppliedZeimuListView.swift:431 | 取締役会議事録 | 定款 |
| QuizAppliedZeimuListView.swift:486 | 株主名簿 | 決算書 |
| QuizAppliedZeimuListView.swift:541 | 当期に支払ったが、前期の費用となるもの | 当期に支払ったが、次期の費用となるもの |
| QuizAppliedZeimuListView.swift:563 | 経営計画の策定 | 会計監査 |
| QuizAppliedZeimuListView.swift:585 | 費用 | 収益 |
| QuizAppliedZeimuListView.swift:673 | 株主総会議事録 | 決算書 |
| QuizAppliedZeimuListView.swift:860 | 6年 | 4年 |
| QuizAppliedZeimuListView.swift:904 | 地方税 | 法人税 |
| QuizAppliedZeimuListView.swift:948 | 仕入高 | 売上高 |
| QuizAppliedZeimuListView.swift:981 | 従業員の労務管理 | 会計監査 |
| QuizAppliedZeimuListView.swift:1047 | 繰延資産 | 減価償却 |
| QuizAppliedZeimuListView.swift:1168 | 支払利息 | 売上高 |
| QuizAppliedZeimuListView.swift:1212 | 売却益は純資産、売却損は負債として計上する | 売却益は収益、売却損は費用として計上する |
| QuizAppliedZeimuListView.swift:1256 | 繰延資産 | 減価償却 |
| QuizAppliedZeimuListView.swift:1267 | 費用に計上する | 収益に計上する |
| QuizAppliedZeimuListView.swift:1278 | 費用に計上する | 収益に計上する |
| QuizAppliedZeimuListView.swift:1311 | 事業計画書 | 定款 |
| QuizInfoTechnologyListView.swift:370 | 減価償却費 | 支払利息 |
| QuizInfoZeimuListView.swift:322 | 有価証券 | 機械装置 |

### Q02 見越計上の説明が逆で正解がない

P1・3問。費用の見越し2問と収益の見越し1問が、翌期の費用・収益を当期へ前倒しすると説明している。見越計上は当期に発生済みの未払い費用・未収収益を当期に計上する処理。全選択肢がこの定義に合わず、正解番号だけでは修復できない。

- QuizAppliedZeimuListView.swift：[750行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:750)、[1146行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1146)、[1179行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1179)

### Q03 法人税の確定申告と納付の期限が誤っている

P1・5問。原則は事業年度終了の日の翌日から2か月以内。3か月を正解にしている。税務実務の641行の問題は2か月という選択肢自体がない。延長の有無を明示し、正解・解説・選択肢をそろえる。

- QuizAppliedZeimuListView.swift：[57行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:57)、[1432行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1432)、[1498行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1498)
- QuizInfoZeimuListView.swift：[355行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:355)、[641行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:641)

根拠：[法人税の申告期限](https://www.nta.go.jp/taxes/tetsuzuki/shinsei/annai/hojin/shinkoku/01.htm)。

### Q04 法人の消費税の納付期限が誤っている

P1・1問。正解は4か月、解説は3か月になっている。期限延長のない法人の原則は課税期間終了の日の翌日から2か月以内。法人であることと延長なしの条件を明記する。

- QuizAppliedZeimuListView.swift：[189行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:189)

根拠：[消費税の申告と納税](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shohi/6601.htm)。

### Q05 中間申告の期限と要否の基準が誤っている

P1・3問。申告期限は事業年度開始後6か月経過から2か月以内。6か月以内・9か月後という登録答えは誤りで、選択肢も再作成が必要。要否を法人税額100万円以上とする設問も誤りで、通常の12か月決算法人では前期確定税額20万円超が基準となる。例外や前期月数を明示する。

- QuizAppliedZeimuListView.swift：[519行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:519)、[475行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:475)
- QuizInfoZeimuListView.swift：[91行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:91)

根拠：[法人税の申告期限](https://www.nta.go.jp/taxes/tetsuzuki/shinsei/annai/hojin/shinkoku/01.htm)、[中間申告の基準](https://www.nta.go.jp/publication/pamph/hojin/aramashi2024/pdf/01.pdf)。

### Q06 簡易課税の上限を1億円としている

P1・1問。正しくは基準期間の課税売上高5,000万円以下。年商という当期売上にも読める表現と、低い上限を並べた選択肢も曖昧なので、「基準期間の課税売上高の上限」を問う形に改める。

- QuizInfoZeimuListView.swift：[135行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:135)

根拠：[簡易課税制度](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shohi/6505.htm)。

### Q07 青色申告承認申請の期限が誤っている

P1・2問。翌年1月31日という正解・解説は誤り。原則は青色申告をしようとする年の3月15日、新規開業が1月16日以後なら開業から2か月以内。両問とも原則の期限に合う選択肢がなく、申請と翌年の確定申告を区別して作り直す。

- QuizInfoZeimuListView.swift：[421行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:421)、[553行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:553)

根拠：[青色申告制度](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shotoku/2070.htm)。

### Q08 後入先出法を現在認められる方法としている

P1・2問。移動平均法・先入先出法・後入先出法を並べて「すべて正しい」としている。現行の日本基準の棚卸資産評価方法に後入先出法は含まれない。税務の問題も現行法の方法に合わせて再構成する。残る選択肢には複数の正しい方法があるので、単純に正解番号を移してはならない。

- QuizInfoBasicListView.swift：[821行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoBasicListView.swift:821)
- QuizInfoZeimuListView.swift：[102行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:102)

根拠：[棚卸資産会計基準](https://www.asb-j.jp/jp/accounting_standards_system/details.html?topics_id=24)。

### Q09 仕入控除税額と納付税額を混同している

P1・2問。仕入控除税額を問うのに、売上税額から仕入税額を差し引く納付税額の式を正解としている。問う対象を区別し、税抜額・単一税率・全額控除可能などの条件を明示する。

- QuizAppliedZeimuListView.swift：[222行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:222)、[409行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:409)

根拠：[課税売上げと課税仕入れ](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shohi/6355.htm)。

### Q10 輸出免税と課税売上高の扱いが誤っている

P1・2問。輸出取引を5%としている926行は誤り。また1113行の解説は輸出取引を課税売上高から控除するとしているが、課税売上高には輸出免税売上も含む。後者は解説に合わせて正解番号を変えると誤知識を残すため、設問全体を修正する。

- QuizAppliedZeimuListView.swift：[926行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:926)、[1113行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1113)

根拠：[輸出取引の免税](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shohi/6551.htm)、[課税売上高の定義](https://www.e-tax.nta.go.jp/toiawase/qa/e-taxsp_invoice/28.htm)。

### Q11 欠損金の繰越期間が旧制度のまま

P1・1問。通常9年とし、10年の選択肢がない。2018年4月1日以後開始事業年度に生じた欠損金は10年、それより前は9年。発生事業年度と青色申告等の条件を明記する。

- QuizAppliedZeimuListView.swift：[970行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:970)

根拠：[欠損金の繰越控除](https://www.nta.go.jp/taxes/shiraberu/taxanswer/hojin/5762.htm)。

### Q12 通常の取締役解任を特別決議としている

P1・2問。通常の取締役の解任は会社法339条・341条による決議であり、一般に普通決議。監査等委員である取締役等の特例を区別せず、一律に特別決議とする正解・解説は誤り。対象となる取締役の条件を明示する。

- QuizAppliedZeimuListView.swift：[310行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:310)、[761行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:761)

根拠：[会社法](https://laws.e-gov.go.jp/law/417AC0000000086)。

### Q13 代表取締役の住所を登記不要としている

P1・1問。会社法911条3項14号は代表取締役の氏名及び住所を登記事項としている。住所非表示の制度と登記義務の有無は別。現在の選択肢は通常いずれも登記が必要な事項で、正答となる選択肢から作り直す。

- QuizAppliedZeimuListView.swift：[1509行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1509)

根拠：[会社法](https://laws.e-gov.go.jp/law/417AC0000000086)。

### Q14 単一正解になっていない問題がある

P2・3問。決算処理607行は前受・前払・見越し・未払いがいずれも条件により必要。補助元帳479行では売掛金元帳と買掛金元帳がともに該当し、現金出納帳は補助記入帳なので「すべて正しい」は誤り。添付不要1344行では納税証明書だけでなく法人税納付書も通常の申告書添付書類ではない。各問とも選択肢を組み直す。

- QuizAppliedZeimuListView.swift：[607行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:607)、[1344行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1344)
- QuizAppliedStrategyListView.swift：[479行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedStrategyListView.swift:479)

### Q15 損金算入の条件がなく罰金を正解にする問題もある

P1・6問。288行・618行では罰金を損金算入できるものとして採点する。寄附金・交際費は法人の区分や限度額等によって扱いが変わり、減価償却費や租税公課にも条件がある。寄附金を単に選び直す修正では一意にならないため、「限度超過額」「適法な給与」「法人税本税」など具体的に限定する。

- QuizAppliedZeimuListView.swift：[79行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:79)、[288行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:288)、[618行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:618)、[893行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:893)、[1157行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1157)、[1300行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:1300)

### Q16 初年度に取得価額の半分を費用化すると採点する

P1・4問。4問で「取得価額の半分を初年度に費用として計上する」を正解にしている。指定のない一般的な減価償却方法として成立しない。資産の種類・取得日・償却方法等を指定し、定額法と定率法の計算基礎も区別して解説を修正する。

- QuizAppliedZeimuListView.swift：[178行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:178)、[453行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:453)、[695行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:695)、[772行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:772)

### Q17 受取配当金を資本剰余金に入れると採点する

P1・2問。通常の利益配当の受取りを「収益として計上せず、資本剰余金に含める」として採点し、解説の収益計上と矛盾する。会計上の収益計上と税務上の益金不算入を分け、配当の種類・保有区分などを指定する。

- QuizAppliedZeimuListView.swift：[101行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:101)、[387行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:387)

### Q18 課税標準と益金を混同し仕入高を正解にしている

P1・6問。6問が仕入高を正解とする一方、解説は売上高と説明している。課税所得は益金から損金を控除して求めるため、「課税標準に含まれる」という問いを「益金となる収益」に直す。365行には営業外収益、992行には受取利息もあり、売上高へ正解番号を移すだけでは複数正解が残る。

- QuizAppliedZeimuListView.swift：[233行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:233)、[332行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:332)、[365行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:365)、[530行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:530)、[651行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:651)、[992行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:992)

### Q19 医療費控除の必要書類と足切額が誤っている

P1・2問。診断書・診療明細書等が常に全て必要という説明は誤り。通常は医療費控除の明細書を添付し、領収書を保存する。控除額の足切額は10万円と総所得金額等の5%の少ない方で、保険金等の補てんも考慮する。一律に所得の5%以上が必要とはいえない。

- QuizInfoZeimuListView.swift：[58行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:58)、[366行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:366)

根拠：[医療費控除](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shotoku/1120.htm)。

### Q20 消費税の免税判定に基準期間と例外がない

P1・2問。当期とも読める年商だけで免税・課税を断定し、652行は1,000万円「以上」を課税基準としている。原則は基準期間の課税売上高1,000万円以下で免税だが、インボイス登録等の例外がある。判定時期・例外除外・境界をそろえる。

- QuizInfoZeimuListView.swift：[311行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:311)、[652行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:652)

根拠：[納税義務の免除](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shohi/6501.htm)。

### Q21 青色申告特別控除を一律に複式簿記必須としている

P2・3問。10万円控除まで含む制度全体について複式簿記を必須としている。55万円・65万円控除の要件と10万円控除を区別するため、問う控除額を設問で限定する。

- QuizInfoZeimuListView.swift：[80行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:80)、[201行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:201)、[509行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:509)

根拠：[青色申告特別控除](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shotoku/2072.htm)。

### Q22 廃止された確定申告書AとBの区分を出題している

P2・2問。給与所得者は申告書A、個人事業主はBという現行制度としての出題は古い。令和4年分以後は第一表・第二表の共通様式となっている。過去年分を指定するか、現行様式についての問題に差し替える。

- QuizInfoZeimuListView.swift：[443行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:443)、[674行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizInfoZeimuListView.swift:674)

根拠：[確定申告書の年度別様式](https://www.nta.go.jp/taxes/shiraberu/shinkoku/yoshiki/01/shinkokusho/r06.htm)。

### Q23 資本金問題の正解と解説が異なる

P1・1問。正解設定は10万円、解説は1円。少なくとも両者の整合を欠く。最低資本金の趣旨も含め、「資本金1円で設立できる」という既存の別問題と整合する問いへ直す。

- QuizAppliedZeimuListView.swift：[24行](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizAppliedZeimuListView.swift:24)

## 問題配列と件数の不整合（復旧済み）

[仕訳基礎の配列末尾](/Users/apple/Desktop/bokiQuiz/boki/Quiz/QuizList/QuizITBasicListView.swift:612)に、追加8問と追加100問の連結がなかった。修正前は54問だったが、[学習一覧](/Users/apple/Desktop/bokiQuiz/boki/ManagerList/BookkeepingLearningView.swift:80)と[目的別トレーニング](/Users/apple/Desktop/bokiQuiz/boki/ManagerList/BookkeepingLearningView.swift:127)には162問と表示される。毎日の小テストと `BookkeepingQuestionBank.basic` も同じ配列を参照する。追加配列を連結し、仕訳基礎162問・全コース4,487問へ復旧した。

## 追加で修正した67問

同じ税務・会社法の旧問題を再確認し、以下の論点も修正した。全件の行番号と修正前後は修正記録JSONにある。

- 決算書・税務調査資料の誤採点、税務調整と会計利益の混同。
- 定額法・定率法・建物の税務上の償却方法、取得原価と通常の修繕費の区別。
- 租税公課・寄附金・交際費・罰金・役員報酬の会計処理と損金算入条件。
- 消費税の課税期間、輸出免税、仕入控除税額、納付税額、法人内の商品移動。
- 公開会社の取締役会、招集通知、職務執行報告、定款、清算時の書類、分配可能額。
- 白色申告と青色申告、決算書類と帳簿、法定耐用年数表、税額控除の手続き。

追加の根拠：[中小企業投資促進税制](https://www.nta.go.jp/taxes/shiraberu/taxanswer/hojin/5433.htm)、[租税公課等の損金算入](https://www.nta.go.jp/taxes/shiraberu/taxanswer/hojin/5300.htm)、[寄附金の損金算入](https://www.nta.go.jp/taxes/shiraberu/taxanswer/hojin/5281.htm)、[消費税の計算と課税期間](https://www.nta.go.jp/taxes/shiraberu/taxanswer/shohi/6351.htm)、[会社法](https://laws.e-gov.go.jp/law/417AC0000000086)、[耐用年数省令](https://laws.e-gov.go.jp/law/340M50000040015)、[更正・決定等の期間制限](https://www.nta.go.jp/about/organization/ntc/kohon/tuusoku/pdf/all.pdf)、[旧リース会計基準](https://www.asb-j.jp/jp/accounting_standards_system/details.html?topics_id=36)。

## 修正後の検証

以下の検証に成功した。

- 全21コース4,487問の形式、正解番号、選択肢の重複、IDの重複、画面表示数との一致。
- 145問の修正後の内容が出題配列にあり、修正前の内容が残っていないこと。
- 生成済み2,100問と生成元JSONの一致。追加の接続は仕訳基礎108問のみ。
- 差し替えた金額計算9問の独立した再計算。
- 編集対象6ファイル内の485個の問題リテラルで、対象外の内容と既存IDが維持されていること。その他の精査対象ファイルのハッシュも不変。
- `swiftc -frontend -parse` による変更6ファイルの構文検証（終了コード0、診断なし）と `git diff --check`。

最初の78問修正と108問接続を反映した時点では、実際のSwiftモデル・配列のコンパイルに成功し、4,487問を抽出できた。その後の67問を含む最終検証は、コンパイル済みの不変部分と現在のソースリテラルを照合して実施した。参照先配列の連結式がコンパイル成功時と同一であることも確認した。

**最終版の全体コンパイルとiOS Simulatorビルドは未完了。** マシンのロードアベレージが690を超える高負荷状態で処理が進まず、最終版の全体コンパイルとアプリビルドを中断した。ビルド成功とは扱っていない。環境が落ち着いてから実行できる検証スクリプトを追加した：

```sh
python3 Scripts/validate_bookkeeping_question_bank.py
```

## 範囲と留意点

- 内容確認は税務・会社法の旧203問と他分野の不整合候補が中心。全4,487問を独立に解き直した保証ではない。
- 修正後の正規化した重複問題文は62グループ、余分な出現は77件。重複問題文や正解位置の均等化を目的とした一括再編は行っていない。
- 端末やFirebaseに既に保存された復習用問題のスナップショットは移行していない。通常出題は修正後の配列を参照するが、保存済みの旧問題には別途移行対応が必要。
