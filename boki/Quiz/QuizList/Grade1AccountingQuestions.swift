import Foundation

let grade1AccountingQuestions: [QuizQuestion] = [
    QuizQuestion(
        id: "boki-g1-accounting-001",
        question: "収益認識の手順で、契約に含まれる履行義務の識別に続いて行うのはどれか。",
        choices: ["取引価格の算定", "契約の識別", "履行義務への取引価格の配分", "履行義務の充足に伴う収益認識"],
        correctAnswerIndex: 0,
        explanation: "契約と履行義務を識別したら、受け取ると見込む対価を算定し、各履行義務に配分する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-002",
        question: "機器と保守を別々の履行義務として総額90万円で契約した。独立販売価格は機器80万円、保守40万円。比率に応じて配分すると機器の収益はいくらか。",
        choices: ["50万円", "70万円", "60万円", "80万円"],
        correctAnswerIndex: 2,
        explanation: "機器の独立販売価格の割合は80÷120。取引価格90万円に掛けると60万円になる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-003",
        question: "財を顧客に移転したが、対価の請求には別の財の引渡しも必要である。移転済みの財に対する条件付きの権利を何と呼ぶか。",
        choices: ["契約負債", "契約資産", "売掛金", "前払費用"],
        correctAnswerIndex: 1,
        explanation: "時の経過以外の条件が残る権利は契約資産である。無条件に請求できる段階で債権となる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-004",
        question: "他社の商品を代理人として販売し、顧客から100万円受け取った。仕入先に88万円を渡し、差額を手数料とする。収益はいくらか。",
        choices: ["88万円", "100万円", "188万円", "12万円"],
        correctAnswerIndex: 3,
        explanation: "代理人の収益は取引を手配した手数料で、100−88＝12万円となる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-005",
        question: "一定期間にわたり充足する履行義務の取引価格は900万円。期末進捗度60％、前期までの認識済み収益は270万円。当期の収益はいくらか。",
        choices: ["360万円", "540万円", "630万円", "270万円"],
        correctAnswerIndex: 3,
        explanation: "累計収益900×60％＝540万円から前期までの270万円を引く。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-006",
        question: "固定資産に減損の兆候がある。日本基準で減損損失の認識を判定するとき、帳簿価額と比較する金額はどれか。",
        choices: ["割引前将来キャッシュ・フローの総額", "使用価値", "正味売却価額", "再調達原価"],
        correctAnswerIndex: 0,
        explanation: "認識の判定には割引前の総額を使う。減損を認識すると決めた後に回収可能価額で損失を測定する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-007",
        question: "減損損失の認識が必要な資産の帳簿価額は750万円。正味売却価額は490万円、使用価値は530万円。減損損失はいくらか。",
        choices: ["260万円", "240万円", "220万円", "40万円"],
        correctAnswerIndex: 2,
        explanation: "回収可能価額は正味売却価額と使用価値の高い方。750−530＝220万円が損失となる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-008",
        question: "日本基準で固定資産の減損損失を認識した後、翌期に収益性が回復した。減損損失の戻入れはどうするか。",
        choices: ["全額を戻し入れる", "時価を上限に戻し入れる", "使用価値の増加額を戻し入れる", "戻入れは行わない"],
        correctAnswerIndex: 3,
        explanation: "日本基準では固定資産の減損損失を戻し入れない。償却資産は減損後の簿価をもとに償却を続ける。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-009",
        question: "取得時に資産除去債務を認識したとき、対応する除去費用は原則としてどう処理するか。",
        choices: ["取得時に全額を費用にする", "利益剰余金から控除する", "除去時まで簿外で管理する", "関連する固定資産の取得原価に加える"],
        correctAnswerIndex: 3,
        explanation: "除去費用を固定資産に加算し、減価償却を通じて使用期間に配分する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-010",
        question: "期首の退職給付債務は2,000万円、割引率は年2％。期中の給付がないとき、当期の利息費用はいくらか。",
        choices: ["20万円", "100万円", "400万円", "40万円"],
        correctAnswerIndex: 3,
        explanation: "期首の退職給付債務に割引率を掛け、2,000×2％＝40万円となる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-011",
        question: "勤務費用120万円、利息費用30万円、期待運用収益24万円、数理計算上の差異の費用処理額8万円。当期の退職給付費用はいくらか。",
        choices: ["118万円", "134万円", "158万円", "182万円"],
        correctAnswerIndex: 1,
        explanation: "勤務費用と利息費用から期待運用収益を引き、差異の費用処理額を加える。120＋30−24＋8＝134万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-012",
        question: "単一の年金制度で、退職給付債務が1,200万円、年金資産が950万円、未認識の数理計算上の損失が60万円。連結貸借対照表の退職給付に係る負債はいくらか。",
        choices: ["250万円", "190万円", "310万円", "950万円"],
        correctAnswerIndex: 0,
        explanation: "連結では積立状況をそのまま表示する。債務と年金資産の差額は1,200−950＝250万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-013",
        question: "日本基準で新製品の研究開発に直接要した研究開発費は、原則としていつ費用にするか。",
        choices: ["製品の販売を始めた期", "特許の登録が済んだ期", "発生した期", "研究を終了した期"],
        correctAnswerIndex: 2,
        explanation: "将来の収益獲得が不確実なため、研究開発費は発生時に費用処理する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-014",
        question: "耐用年数の見直しが新たな情報による会計上の見積りの変更に該当する場合、どのように反映するか。",
        choices: ["取得時まで遡って修正する", "変更期の期首利益剰余金だけを修正する", "変更期と影響を受ける将来の期間に反映する", "資産の売却時にまとめて反映する"],
        correctAnswerIndex: 2,
        explanation: "新たな情報による見積りの変更は、変更した期以降に将来に向かって処理する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-015",
        question: "過年度の財務諸表に重要な誤謬が見つかった。日本基準で比較情報を正しく直す処理は何と呼ばれるか。",
        choices: ["遡及適用", "修正再表示", "組替調整", "洗替処理"],
        correctAnswerIndex: 1,
        explanation: "誤謬を訂正して過去の財務諸表を表示し直す処理が修正再表示。会計方針の変更に使う遡及適用と区別する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-016",
        question: "連結損益計算書の当期純利益は500万円。税効果後のその他有価証券評価差額金の増加が30万円、為替換算調整勘定の減少が12万円。他に変動がなければ包括利益はいくらか。",
        choices: ["482万円", "518万円", "542万円", "458万円"],
        correctAnswerIndex: 1,
        explanation: "その他の包括利益は30−12＝18万円。当期純利益500万円に加算する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-017",
        question: "自己株式の取得原価は貸借対照表でどのように表示するか。",
        choices: ["株主資本から控除する", "投資有価証券に含める", "資本金から直接差し引く", "繰延資産に含める"],
        correctAnswerIndex: 0,
        explanation: "自己株式は株主資本の控除項目として、取得原価で表示する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-018",
        question: "企業結合で取得原価が識別可能純資産の時価を下回り、配分を見直しても差額が残る。日本基準でこの差額をどう処理するか。",
        choices: ["発生した期の利益にする", "負債に計上して毎期取り崩す", "資本剰余金に直接加える", "取得資産を一律に減額する"],
        correctAnswerIndex: 0,
        explanation: "識別や測定を再確認した上で残る差額は、負ののれん発生益として処理する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-019",
        question: "関連会社に持分法を適用した場合、関連会社から受け取った配当は連結上どう扱うか。",
        choices: ["営業外収益に追加する", "その他の包括利益に加える", "投資の帳簿価額を減らす", "非支配株主持分から控除する"],
        correctAnswerIndex: 2,
        explanation: "関連会社の利益はすでに持分に応じて認識するため、配当は投資の回収として扱う。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-020",
        question: "間接法による営業キャッシュ・フローの計算で、売上債権が45万円増え、仕入債務が20万円増えた。この2項目による調整額はどれか。",
        choices: ["25万円加算", "25万円減算", "65万円減算", "65万円加算"],
        correctAnswerIndex: 1,
        explanation: "売上債権の増加は未回収なので減算し、仕入債務の増加は未払いなので加算する。−45＋20＝−25万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-021",
        question: "収益認識において、次の内容に該当するものはどれか。\n代金を先に受け取った企業が、これから顧客に商品を引き渡す義務。",
        choices: ["契約資産", "顧客との契約から生じた債権", "返金負債", "契約負債"],
        correctAnswerIndex: 3,
        explanation: "受領済みの対価に対応する財やサービスを移転する義務が残っている。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-022",
        question: "収益認識において、次の内容に該当するものはどれか。\nサービス提供済みで、代金の支払期日が来る以外に条件のない請求権。",
        choices: ["返金負債", "顧客との契約から生じた債権", "契約負債", "契約資産"],
        correctAnswerIndex: 1,
        explanation: "対価の回収に時の経過以外の条件がないため、無条件の権利に該当する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-023",
        question: "収益認識において、次の内容に該当するものはどれか。\n一部の設計を終えたが、次の工程を完了するまで請求できない対価への権利。",
        choices: ["返金負債", "顧客との契約から生じた債権", "契約資産", "契約負債"],
        correctAnswerIndex: 2,
        explanation: "履行済みの部分に対する権利に、時の経過以外の条件が残っている。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-024",
        question: "収益認識において、次の内容に該当するものはどれか。\n返品されると見込まれる商品について顧客に代金を返す義務。",
        choices: ["返金負債", "契約負債", "顧客との契約から生じた債権", "契約資産"],
        correctAnswerIndex: 0,
        explanation: "受け取った対価のうち返金を見込む金額は収益から除く。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-025",
        question: "保有目的による有価証券の分類はどれか。\n短期の値動きから利益を得るために専門部署で売買する上場株式。",
        choices: ["その他有価証券", "満期保有目的の債券", "売買目的有価証券", "子会社株式"],
        correctAnswerIndex: 2,
        explanation: "時価の変動による利益の獲得を目的とし、評価差額を当期の損益に含める。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-026",
        question: "保有目的による有価証券の分類はどれか。\n取得時から償還まで持ち続ける積極的な意思と能力がある固定利付国債。",
        choices: ["子会社株式", "売買目的有価証券", "満期保有目的の債券", "その他有価証券"],
        correctAnswerIndex: 2,
        explanation: "満期まで保有する要件を取得時に満たし、金利調整差額があれば償却原価法を使う。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-027",
        question: "保有目的による有価証券の分類はどれか。\n自社が議決権の80％を直接保有し、意思決定機関を支配している会社の株式。",
        choices: ["売買目的有価証券", "子会社株式", "満期保有目的の債券", "その他有価証券"],
        correctAnswerIndex: 1,
        explanation: "意思決定機関を支配しているため、個別財務諸表上は子会社への投資になる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-028",
        question: "保有目的による有価証券の分類はどれか。\n取引関係の維持を目的に議決権の1％だけ保有し、重要な影響力を持たない上場株式。",
        choices: ["その他有価証券", "売買目的有価証券", "満期保有目的の債券", "子会社株式"],
        correctAnswerIndex: 0,
        explanation: "短期売買でも子会社・関連会社への投資でもない政策保有株式はこの区分になる。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-029",
        question: "固定資産の減損会計で、次の説明に当てはまる用語はどれか。\n資産を継続使用し、最後に処分することで得られる将来キャッシュ・フローの現在価値。",
        choices: ["正味売却価額", "割引前将来キャッシュ・フローの総額", "回収可能価額", "使用価値"],
        correctAnswerIndex: 3,
        explanation: "継続使用と使用後の処分による収支を割り引く。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-030",
        question: "固定資産の減損会計で、次の説明に当てはまる用語はどれか。\n資産の時価から処分費用の見込額を控除した金額。",
        choices: ["回収可能価額", "使用価値", "正味売却価額", "割引前将来キャッシュ・フローの総額"],
        correctAnswerIndex: 2,
        explanation: "現時点で売却して手元に残る金額を表す。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-031",
        question: "固定資産の減損会計で、次の説明に当てはまる用語はどれか。\n正味売却価額と使用価値を比べたときの高い方の金額。",
        choices: ["正味売却価額", "回収可能価額", "割引前将来キャッシュ・フローの総額", "使用価値"],
        correctAnswerIndex: 1,
        explanation: "売却と継続使用のうち、より多くの回収を見込める方法で測定する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-032",
        question: "固定資産の減損会計で、次の説明に当てはまる用語はどれか。\n日本基準で、減損損失を認識するか判定する際に帳簿価額と比べる割引前の金額。",
        choices: ["正味売却価額", "回収可能価額", "割引前将来キャッシュ・フローの総額", "使用価値"],
        correctAnswerIndex: 2,
        explanation: "認識の判定と損失額の測定で用いる金額は異なる。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-033",
        question: "退職給付会計の費用や差異について該当する項目を選ぼう。\n従業員が当期に働いたことにより発生した退職給付の額を現在価値で表したもの。",
        choices: ["利息費用", "過去勤務費用", "期待運用収益", "勤務費用"],
        correctAnswerIndex: 3,
        explanation: "当期の労働に対応して新たに発生した給付分を測定する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-034",
        question: "退職給付会計の費用や差異について該当する項目を選ぼう。\n期首の退職給付債務に割引率を掛け、給付までの期間が短くなった影響を表すもの。",
        choices: ["勤務費用", "利息費用", "期待運用収益", "過去勤務費用"],
        correctAnswerIndex: 1,
        explanation: "支払日が近づくと、同じ将来の給付額でも現在価値は大きくなる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-035",
        question: "退職給付会計の費用や差異について該当する項目を選ぼう。\n年金資産の期首時価に長期期待運用収益率を掛け、退職給付費用から差し引くもの。",
        choices: ["利息費用", "期待運用収益", "過去勤務費用", "勤務費用"],
        correctAnswerIndex: 1,
        explanation: "年金資産の運用で見込む収益は企業の負担を軽減する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-036",
        question: "退職給付会計の費用や差異について該当する項目を選ぼう。\n退職給付制度の改訂で、過去の勤務に対応する給付水準が引き上げられたことによる債務の増加分。",
        choices: ["利息費用", "勤務費用", "期待運用収益", "過去勤務費用"],
        correctAnswerIndex: 3,
        explanation: "制度の変更による過去の勤務分への影響を、当期の勤務による増加と区別する。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-037",
        question: "会計上の変更や誤謬に関する分類を選ぼう。\n正当な理由により、棚卸資産の評価方法を先入先出法から総平均法に変えた。",
        choices: ["過去の誤謬の訂正", "会計上の見積りの変更", "表示方法の変更", "会計方針の変更"],
        correctAnswerIndex: 3,
        explanation: "取得原価を配分するために採用している会計処理の原則や手続を変更している。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-038",
        question: "会計上の変更や誤謬に関する分類を選ぼう。\n金額の重要性が高まったため、従来は「その他」に含めていた項目を独立掲記する。",
        choices: ["過去の誤謬の訂正", "会計方針の変更", "会計上の見積りの変更", "表示方法の変更"],
        correctAnswerIndex: 3,
        explanation: "測定方法を変えず、財務諸表での区分や掲記方法を変えている。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-039",
        question: "会計上の変更や誤謬に関する分類を選ぼう。\n新しい稼働実績に基づき、これまで合理的だった機械の残存耐用年数を見直す。",
        choices: ["会計方針の変更", "過去の誤謬の訂正", "会計上の見積りの変更", "表示方法の変更"],
        correctAnswerIndex: 2,
        explanation: "新たな情報によって将来の不確実性に関する判断を更新した。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-040",
        question: "会計上の変更や誤謬に関する分類を選ぼう。\n前期決算時に入手済みの請求書を誤って二重計上していたため、訂正する。",
        choices: ["過去の誤謬の訂正", "会計方針の変更", "会計上の見積りの変更", "表示方法の変更"],
        correctAnswerIndex: 0,
        explanation: "当時利用できた情報の処理を誤ったため、過年度の誤謬に当たる。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-041",
        question: "キャッシュ・フロー計算書で取引をどう扱うか。現金同等物の範囲に変更はない。\n製造業が通常の仕入先に原材料の代金を振り込んだ。",
        choices: ["現金収支に含めない", "財務活動による支出", "投資活動による支出", "営業活動による支出"],
        correctAnswerIndex: 3,
        explanation: "本業で使う材料の仕入代金は営業活動に含まれる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-042",
        question: "キャッシュ・フロー計算書で取引をどう扱うか。現金同等物の範囲に変更はない。\n将来の生産能力を高めるため工場設備を購入し、全額を現金で支払った。",
        choices: ["現金収支に含めない", "営業活動による支出", "財務活動による支出", "投資活動による支出"],
        correctAnswerIndex: 3,
        explanation: "固定資産の取得に伴う現金支出は投資活動に含まれる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-043",
        question: "キャッシュ・フロー計算書で取引をどう扱うか。現金同等物の範囲に変更はない。\n社債の満期日に額面金額を現金で償還した。利息は別に支払っている。",
        choices: ["財務活動による支出", "現金収支に含めない", "営業活動による支出", "投資活動による支出"],
        correctAnswerIndex: 0,
        explanation: "社債元本の償還は資金調達に伴う負債の返済に当たる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-044",
        question: "キャッシュ・フロー計算書で取引をどう扱うか。現金同等物の範囲に変更はない。\n新株の発行だけを対価として土地の現物出資を受けた。",
        choices: ["現金収支に含めない", "財務活動による支出", "投資活動による支出", "営業活動による支出"],
        correctAnswerIndex: 0,
        explanation: "現金や現金同等物が動かない。重要な非資金取引は注記の対象になり得る。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-045",
        question: "日本基準の連結会計で、次の処理に最も適した用語を選ぼう。\n親会社の子会社株式と、取得時の子会社の資本のうち親会社に帰属する部分を対応させる。",
        choices: ["持分法", "未実現利益の消去", "債権と債務の相殺消去", "投資と資本の相殺消去"],
        correctAnswerIndex: 3,
        explanation: "企業集団の内部にある投資とそれに対応する資本を取り除く処理である。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-046",
        question: "日本基準の連結会計で、次の処理に最も適した用語を選ぼう。\n親会社の売掛金と子会社の買掛金のうち、同じ取引から生じた期末残高を取り除く。",
        choices: ["投資と資本の相殺消去", "持分法", "未実現利益の消去", "債権と債務の相殺消去"],
        correctAnswerIndex: 3,
        explanation: "グループ内部の請求権と支払義務は、企業集団の外部に対する資産や負債にならない。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-047",
        question: "日本基準の連結会計で、次の処理に最も適した用語を選ぼう。\n親会社が子会社に販売した商品の期末在庫に含まれる内部利益を取り除く。",
        choices: ["未実現利益の消去", "投資と資本の相殺消去", "持分法", "債権と債務の相殺消去"],
        correctAnswerIndex: 0,
        explanation: "企業集団外への売却が済むまで利益を繰り延べる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-048",
        question: "日本基準の連結会計で、次の処理に最も適した用語を選ぼう。\n非連結の関連会社に対する投資額を、その会社の純資産の変動のうち投資会社に帰属する分だけ調整する。",
        choices: ["持分法", "未実現利益の消去", "投資と資本の相殺消去", "債権と債務の相殺消去"],
        correctAnswerIndex: 0,
        explanation: "関連会社の資産や負債を合算せず、投資勘定を通して持分の変動を反映する。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-049",
        question: "株主資本等変動計算書における、次の金額の直接の計上先を選ぼう。\n通常の募集株式の払込金のうち、資本金として登記する額。",
        choices: ["繰越利益剰余金", "その他資本剰余金", "資本準備金", "資本金"],
        correctAnswerIndex: 3,
        explanation: "株主の払込額のうち、会社が資本金に組み入れる額に当たる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-050",
        question: "株主資本等変動計算書における、次の金額の直接の計上先を選ぼう。\n通常の募集株式発行時に、払込金のうち資本金に組み入れず、法定の準備金として積み立てる額。",
        choices: ["繰越利益剰余金", "その他資本剰余金", "資本準備金", "資本金"],
        correctAnswerIndex: 2,
        explanation: "株式の払込みを原資とするため、利益準備金とは区別する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-051",
        question: "株主資本等変動計算書における、次の金額の直接の計上先を選ぼう。\n自己株式を帳簿価額より高く処分したときの差益。",
        choices: ["資本金", "資本準備金", "その他資本剰余金", "繰越利益剰余金"],
        correctAnswerIndex: 2,
        explanation: "自己株式の処分は資本取引なので、差益は当期の収益にしない。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-052",
        question: "株主資本等変動計算書における、次の金額の直接の計上先を選ぼう。\n個別決算で損益勘定から振り替える当期純利益。",
        choices: ["資本準備金", "繰越利益剰余金", "その他資本剰余金", "資本金"],
        correctAnswerIndex: 1,
        explanation: "当期の利益を過年度から蓄積した利益に加える。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-053",
        question: "税効果会計で、次の差異はどれに当たるか。ほかの条件は考慮しない。\n会計上費用とした賞与引当金が税務では当期に損金不算入、翌期の支給時に全額損金になる。",
        choices: ["将来加算一時差異", "将来減算一時差異", "永久差異", "差異なし"],
        correctAnswerIndex: 1,
        explanation: "翌期に課税所得を減らす効果が生じる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-054",
        question: "税効果会計で、次の差異はどれに当たるか。ほかの条件は考慮しない。\n土地を連結上で評価増した。個別の税務上の簿価は変わらず、将来の外部売却時に解消する。",
        choices: ["差異なし", "将来減算一時差異", "永久差異", "将来加算一時差異"],
        correctAnswerIndex: 3,
        explanation: "売却時の税務上の利益は連結上の利益より大きくなる。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-055",
        question: "税効果会計で、次の差異はどれに当たるか。ほかの条件は考慮しない。\n会計上の費用のうち、当期も将来も損金にならないことが確定している部分。",
        choices: ["差異なし", "将来減算一時差異", "将来加算一時差異", "永久差異"],
        correctAnswerIndex: 3,
        explanation: "将来解消する見込みがないため、繰延税金資産は認識しない。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-056",
        question: "税効果会計で、次の差異はどれに当たるか。ほかの条件は考慮しない。\n減価償却の方法・耐用年数・取得原価が会計と税務で同じで、当期末の簿価も一致する機械の償却。",
        choices: ["将来加算一時差異", "将来減算一時差異", "永久差異", "差異なし"],
        correctAnswerIndex: 3,
        explanation: "会計上の簿価と税務上の簿価に開きがない。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-057",
        question: "発生主義による決算整理で、次の状況に該当する経過勘定を選ぼう。\n翌期分まで支払った保険料のうち、まだ保険サービスを受けていない部分。",
        choices: ["未収収益", "未払費用", "前払費用", "前受収益"],
        correctAnswerIndex: 2,
        explanation: "将来受けるサービスの対価を当期の費用から除き、資産として翌期へ繰り越す。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-058",
        question: "発生主義による決算整理で、次の状況に該当する経過勘定を選ぼう。\n後払いの借入利息のうち当期に発生済みで、まだ支払期日が来ていない部分。",
        choices: ["未払費用", "前払費用", "前受収益", "未収収益"],
        correctAnswerIndex: 0,
        explanation: "時間の経過で発生した費用と、これから支払う義務を認識する。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-059",
        question: "発生主義による決算整理で、次の状況に該当する経過勘定を選ぼう。\n受取済みの家賃のうち、翌期に建物を貸す期間に対応する部分。",
        choices: ["前払費用", "未払費用", "前受収益", "未収収益"],
        correctAnswerIndex: 2,
        explanation: "まだ提供していない役務に対して先に受け取った額を負債として残す。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-060",
        question: "発生主義による決算整理で、次の状況に該当する経過勘定を選ぼう。\n貸付金の利息のうち、当期に発生したが翌期に初めて受取期日が来る部分。",
        choices: ["前受収益", "未収収益", "前払費用", "未払費用"],
        correctAnswerIndex: 1,
        explanation: "当期の収益と、これから対価を受け取る権利を認識する。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-061",
        question: "装置と2年間の保守を合わせて270万円で販売した。独立販売価格は装置240万円、保守120万円。独立した履行義務に比例配分し、期首に装置を渡して保守を開始。保守は均等に提供する。\n引渡時に装置について認識する収益はいくらか。",
        choices: ["180万円", "170万円", "130万円", "90万円"],
        correctAnswerIndex: 0,
        explanation: "装置の独立販売価格は全体の3分の2を占める。270×240÷360＝180万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-062",
        question: "装置と2年間の保守を合わせて270万円で販売した。独立販売価格は装置240万円、保守120万円。独立した履行義務に比例配分し、期首に装置を渡して保守を開始。保守は均等に提供する。\n保守全期間に配分する対価はいくらか。",
        choices: ["88万円", "90万円", "91万円", "45万円"],
        correctAnswerIndex: 1,
        explanation: "取引価格のうち保守の独立販売価格に対応する割合を配分する。270×120÷360＝90万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-063",
        question: "装置と2年間の保守を合わせて270万円で販売した。独立販売価格は装置240万円、保守120万円。独立した履行義務に比例配分し、期首に装置を渡して保守を開始。保守は均等に提供する。\n初年度の保守収益はいくらか。",
        choices: ["90万円", "47万円", "45万円", "46万円"],
        correctAnswerIndex: 2,
        explanation: "保守に配分した90万円を役務提供期間で割る。90÷2＝45万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-064",
        question: "装置と2年間の保守を合わせて270万円で販売した。独立販売価格は装置240万円、保守120万円。独立した履行義務に比例配分し、期首に装置を渡して保守を開始。保守は均等に提供する。\n初年度の装置と保守の収益合計はいくらか。",
        choices: ["215万円", "90万円", "275万円", "225万円"],
        correctAnswerIndex: 3,
        explanation: "装置の引渡しで認識する額に、1年分の保守収益を加える。180＋90÷2＝225万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-065",
        question: "工事契約の取引価格は2,400万円。見積総原価1,800万円、当期末までの累積発生原価1,350万円。原価比例で進捗を測定し、前期までに収益1,000万円、費用750万円を認識した。\n当期末までの累計収益はいくらか。",
        choices: ["600万円", "1,800万円", "1,900万円", "2,300万円"],
        correctAnswerIndex: 1,
        explanation: "累積発生原価を総原価で割った進捗度を取引価格に掛ける。2,400×1,350÷1,800＝1,800万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-066",
        question: "工事契約の取引価格は2,400万円。見積総原価1,800万円、当期末までの累積発生原価1,350万円。原価比例で進捗を測定し、前期までに収益1,000万円、費用750万円を認識した。\n当期だけの収益はいくらか。",
        choices: ["800万円", "820万円", "830万円", "600万円"],
        correctAnswerIndex: 0,
        explanation: "累計で必要な収益から過年度に認識済みの収益を除く。1,800−1,000＝800万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-067",
        question: "工事契約の取引価格は2,400万円。見積総原価1,800万円、当期末までの累積発生原価1,350万円。原価比例で進捗を測定し、前期までに収益1,000万円、費用750万円を認識した。\n当期だけの工事原価はいくらか。",
        choices: ["580万円", "600万円", "620万円", "800万円"],
        correctAnswerIndex: 1,
        explanation: "当期末の累積原価から前期までに費用にした金額を差し引く。1,350−750＝600万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-068",
        question: "工事契約の取引価格は2,400万円。見積総原価1,800万円、当期末までの累積発生原価1,350万円。原価比例で進捗を測定し、前期までに収益1,000万円、費用750万円を認識した。\n当期の工事利益はいくらか。",
        choices: ["200万円", "190万円", "600万円", "210万円"],
        correctAnswerIndex: 0,
        explanation: "当期認識した収益から当期の工事原価を引く。800−600＝200万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-069",
        question: "減損の兆候がある設備の簿価は1,600万円。割引前将来キャッシュ・フローは1,450万円、使用価値は1,100万円、時価は1,300万円、処分費用は80万円。\n簿価が割引前将来キャッシュ・フローを超える額はいくらか。",
        choices: ["130万円", "150万円", "170万円", "380万円"],
        correctAnswerIndex: 1,
        explanation: "この超過により減損の認識が必要になる。超過額自体は損失額と異なる。1,600−1,450＝150万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-070",
        question: "減損の兆候がある設備の簿価は1,600万円。割引前将来キャッシュ・フローは1,450万円、使用価値は1,100万円、時価は1,300万円、処分費用は80万円。\n正味売却価額はいくらか。",
        choices: ["1,320万円", "1,220万円", "720万円", "1,120万円"],
        correctAnswerIndex: 1,
        explanation: "時価から処分に必要な費用を差し引く。1,300−80＝1,220万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-071",
        question: "減損の兆候がある設備の簿価は1,600万円。割引前将来キャッシュ・フローは1,450万円、使用価値は1,100万円、時価は1,300万円、処分費用は80万円。\n回収可能価額はいくらか。",
        choices: ["720万円", "1,120万円", "1,220万円", "1,320万円"],
        correctAnswerIndex: 2,
        explanation: "使用価値1,100万円より正味売却価額1,220万円の方が高い。答えは1,220万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-072",
        question: "減損の兆候がある設備の簿価は1,600万円。割引前将来キャッシュ・フローは1,450万円、使用価値は1,100万円、時価は1,300万円、処分費用は80万円。\n計上する減損損失はいくらか。",
        choices: ["150万円", "380万円", "390万円", "400万円"],
        correctAnswerIndex: 1,
        explanation: "帳簿価額を回収可能価額まで切り下げる。1,600−1,220＝380万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-073",
        question: "期首の退職給付債務3,000万円、年金資産2,200万円。割引率2％、期待運用収益率3％、勤務費用180万円。期末の掛金拠出額150万円、年金からの給付額100万円。数理差異等はない。\n当期の期待運用収益はいくらか。",
        choices: ["65万円", "66万円", "67万円", "174万円"],
        correctAnswerIndex: 1,
        explanation: "期首の年金資産に長期期待運用収益率を掛ける。2,200×0.03＝66万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-074",
        question: "期首の退職給付債務3,000万円、年金資産2,200万円。割引率2％、期待運用収益率3％、勤務費用180万円。期末の掛金拠出額150万円、年金からの給付額100万円。数理差異等はない。\n当期の退職給付費用はいくらか。",
        choices: ["174万円", "124万円", "66万円", "164万円"],
        correctAnswerIndex: 0,
        explanation: "勤務費用と利息費用の合計から期待運用収益を控除する。180＋3,000×0.02−66＝174万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-075",
        question: "期首の退職給付債務3,000万円、年金資産2,200万円。割引率2％、期待運用収益率3％、勤務費用180万円。期末の掛金拠出額150万円、年金からの給付額100万円。数理差異等はない。\n期末の退職給付債務はいくらか。",
        choices: ["2,640万円", "2,316万円", "3,340万円", "3,140万円"],
        correctAnswerIndex: 3,
        explanation: "勤務費用と利息費用で増え、給付により減る。3,000＋180＋60−100＝3,140万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-076",
        question: "期首の退職給付債務3,000万円、年金資産2,200万円。割引率2％、期待運用収益率3％、勤務費用180万円。期末の掛金拠出額150万円、年金からの給付額100万円。数理差異等はない。\n期末の年金資産はいくらか。",
        choices: ["2,516万円", "2,316万円", "2,816万円", "3,140万円"],
        correctAnswerIndex: 1,
        explanation: "期首資産に運用収益と拠出額を加え、給付額を差し引く。2,200＋66＋150−100＝2,316万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-077",
        question: "普通株式は期首に12万株、期首から3か月後に4万株を発行し、最後の6か月は自己株式2万株を保有した。月割り計算する。\n期末の発行済株式総数は何万株か。",
        choices: ["11万株", "14万株", "16万株", "19万株"],
        correctAnswerIndex: 2,
        explanation: "自己株式の取得は発行済株式総数を変えない。12＋4＝16万株。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-078",
        question: "普通株式は期首に12万株、期首から3か月後に4万株を発行し、最後の6か月は自己株式2万株を保有した。月割り計算する。\n増資分の期中平均株式数への加算分は何万株か。",
        choices: ["1万株", "8万株", "3万株", "6万株"],
        correctAnswerIndex: 2,
        explanation: "発行から期末までの9か月で加重平均する。4×9÷12＝3万株。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-079",
        question: "普通株式は期首に12万株、期首から3か月後に4万株を発行し、最後の6か月は自己株式2万株を保有した。月割り計算する。\n自己株式の期中平均株式数からの控除分は何万株か。",
        choices: ["2万株", "3万株", "1万株", "4万株"],
        correctAnswerIndex: 2,
        explanation: "自己株式を保有した6か月だけ控除する。2×6÷12＝1万株。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-080",
        question: "普通株式は期首に12万株、期首から3か月後に4万株を発行し、最後の6か月は自己株式2万株を保有した。月割り計算する。\n基本的1株当たり当期純利益の分母は何万株か。",
        choices: ["14万株", "15万株", "9万株", "16万株"],
        correctAnswerIndex: 0,
        explanation: "期首株式数に増資分を加え、自己株式を保有期間に応じて差し引く。12＋4×9÷12−2×6÷12＝14万株。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-081",
        question: "税引前利益1,000万円。交際費のうち永久に損金にならない額が40万円、翌期に損金になる引当金繰入額が160万円ある。税率30％。期首に一時差異はなく、繰延税金資産は全額回収できる。\n当期の課税所得はいくらか。",
        choices: ["1,200万円", "1,100万円", "1,500万円", "700万円"],
        correctAnswerIndex: 0,
        explanation: "当期損金にならない両項目を加算する。1,000＋40＋160＝1,200万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-082",
        question: "税引前利益1,000万円。交際費のうち永久に損金にならない額が40万円、翌期に損金になる引当金繰入額が160万円ある。税率30％。期首に一時差異はなく、繰延税金資産は全額回収できる。\n課税所得に基づく当期の法人税等はいくらか。",
        choices: ["410万円", "360万円", "312万円", "340万円"],
        correctAnswerIndex: 1,
        explanation: "当期の課税所得に税率を掛ける。1,200×0.3＝360万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-083",
        question: "税引前利益1,000万円。交際費のうち永久に損金にならない額が40万円、翌期に損金になる引当金繰入額が160万円ある。税率30％。期首に一時差異はなく、繰延税金資産は全額回収できる。\n当期末の繰延税金資産はいくらか。",
        choices: ["51万円", "46万円", "53万円", "48万円"],
        correctAnswerIndex: 3,
        explanation: "翌期に解消する一時差異のみが対象となる。160×0.3＝48万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-084",
        question: "税引前利益1,000万円。交際費のうち永久に損金にならない額が40万円、翌期に損金になる引当金繰入額が160万円ある。税率30％。期首に一時差異はなく、繰延税金資産は全額回収できる。\n税効果適用後の法人税等の合計はいくらか。",
        choices: ["312万円", "322万円", "342万円", "360万円"],
        correctAnswerIndex: 0,
        explanation: "当期税額から繰延税金資産の増加による税負担の軽減額を引く。360−48＝312万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-085",
        question: "当期純利益720万円のうち非支配株主に帰属する利益は90万円。その他の包括利益は税引後で有価証券評価差額がプラス70万円、為替換算調整がマイナス20万円。いずれも親会社分とする。\n親会社株主に帰属する当期純利益はいくらか。",
        choices: ["770万円", "640万円", "630万円", "680万円"],
        correctAnswerIndex: 2,
        explanation: "連結全体の利益から非支配株主分を除く。720−90＝630万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-086",
        question: "当期純利益720万円のうち非支配株主に帰属する利益は90万円。その他の包括利益は税引後で有価証券評価差額がプラス70万円、為替換算調整がマイナス20万円。いずれも親会社分とする。\nその他の包括利益合計はいくらか。",
        choices: ["51万円", "45万円", "53万円", "50万円"],
        correctAnswerIndex: 3,
        explanation: "評価差額の増加と為替換算調整の減少を相殺する。70−20＝50万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-087",
        question: "当期純利益720万円のうち非支配株主に帰属する利益は90万円。その他の包括利益は税引後で有価証券評価差額がプラス70万円、為替換算調整がマイナス20万円。いずれも親会社分とする。\n連結全体の包括利益はいくらか。",
        choices: ["770万円", "780万円", "720万円", "630万円"],
        correctAnswerIndex: 0,
        explanation: "当期純利益にその他の包括利益を加える。720＋70−20＝770万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-088",
        question: "当期純利益720万円のうち非支配株主に帰属する利益は90万円。その他の包括利益は税引後で有価証券評価差額がプラス70万円、為替換算調整がマイナス20万円。いずれも親会社分とする。\n親会社株主に係る包括利益はいくらか。",
        choices: ["680万円", "770万円", "630万円", "730万円"],
        correctAnswerIndex: 0,
        explanation: "非支配株主の取り分を除いた利益に親会社分のその他の包括利益を加える。720−90＋70−20＝680万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-089",
        question: "機械の取得原価は1,800万円、残存価額ゼロ、耐用年数9年、定額法。3年経過後に新たな情報から残存耐用年数を4年に変更し、以後に反映する。\n変更前の年間減価償却費はいくらか。",
        choices: ["210万円", "220万円", "200万円", "600万円"],
        correctAnswerIndex: 2,
        explanation: "取得原価を当初の耐用年数に配分する。1,800÷9＝200万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-090",
        question: "機械の取得原価は1,800万円、残存価額ゼロ、耐用年数9年、定額法。3年経過後に新たな情報から残存耐用年数を4年に変更し、以後に反映する。\n3年経過時点の帳簿価額はいくらか。",
        choices: ["600万円", "1,200万円", "1,300万円", "1,700万円"],
        correctAnswerIndex: 1,
        explanation: "過年度の償却費をさかのぼって変更する必要はない。1,800−200×3＝1,200万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-091",
        question: "機械の取得原価は1,800万円、残存価額ゼロ、耐用年数9年、定額法。3年経過後に新たな情報から残存耐用年数を4年に変更し、以後に反映する。\n変更後の年間減価償却費はいくらか。",
        choices: ["600万円", "320万円", "300万円", "250万円"],
        correctAnswerIndex: 2,
        explanation: "変更時の未償却残高を新しい残存耐用年数で割る。1,200÷4＝300万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-092",
        question: "機械の取得原価は1,800万円、残存価額ゼロ、耐用年数9年、定額法。3年経過後に新たな情報から残存耐用年数を4年に変更し、以後に反映する。\n変更から2年後の帳簿価額はいくらか。",
        choices: ["1,200万円", "580万円", "550万円", "600万円"],
        correctAnswerIndex: 3,
        explanation: "見直し後の年間償却額を2年分控除する。1,200−300×2＝600万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-093",
        question: "事業を3,500万円で取得。引き継いだ資産の時価は4,800万円、負債の時価は1,800万円。のれんは10年間で均等償却する。税効果・減損はない。\n取得した識別可能純資産の時価はいくらか。",
        choices: ["3,000万円", "3,100万円", "3,200万円", "3,500万円"],
        correctAnswerIndex: 0,
        explanation: "取得資産の時価から引受負債の時価を引く。4,800−1,800＝3,000万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-094",
        question: "事業を3,500万円で取得。引き継いだ資産の時価は4,800万円、負債の時価は1,800万円。のれんは10年間で均等償却する。税効果・減損はない。\n取得時ののれんはいくらか。",
        choices: ["300万円", "480万円", "510万円", "500万円"],
        correctAnswerIndex: 3,
        explanation: "識別可能純資産の時価を上回る対価をのれんとする。3,500−3,000＝500万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-095",
        question: "事業を3,500万円で取得。引き継いだ資産の時価は4,800万円、負債の時価は1,800万円。のれんは10年間で均等償却する。税効果・減損はない。\n毎年ののれん償却額はいくらか。",
        choices: ["51万円", "48万円", "50万円", "53万円"],
        correctAnswerIndex: 2,
        explanation: "見込んだ効果の及ぶ10年に均等配分する。500÷10＝50万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-096",
        question: "事業を3,500万円で取得。引き継いだ資産の時価は4,800万円、負債の時価は1,800万円。のれんは10年間で均等償却する。税効果・減損はない。\n取得から4年後ののれん残高はいくらか。",
        choices: ["350万円", "500万円", "300万円", "330万円"],
        correctAnswerIndex: 2,
        explanation: "当初のれんから4年分の償却額を引く。500−50×4＝300万円。",
        sourceQuizLevel: "grade1Accounting"
    ),

    QuizQuestion(
        id: "boki-g1-accounting-097",
        question: "税引前利益850万円、減価償却費120万円、固定資産売却益30万円。売上債権が50万円減少し、棚卸資産が80万円増加した。法人税等の支払額は200万円。他の調整はない。\n間接法で償却費と売却益だけを調整した段階の金額はいくらか。",
        choices: ["920万円", "940万円", "990万円", "910万円"],
        correctAnswerIndex: 1,
        explanation: "非資金費用を足し戻し、投資活動に関する利益を除く。850＋120−30＝940万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-098",
        question: "税引前利益850万円、減価償却費120万円、固定資産売却益30万円。売上債権が50万円減少し、棚卸資産が80万円増加した。法人税等の支払額は200万円。他の調整はない。\n運転資本の変動による営業キャッシュ・フローの純減少額はいくらか。",
        choices: ["30万円", "25万円", "29万円", "35万円"],
        correctAnswerIndex: 0,
        explanation: "在庫増による資金負担から売上債権の回収増を差し引く。80−50＝30万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-099",
        question: "税引前利益850万円、減価償却費120万円、固定資産売却益30万円。売上債権が50万円減少し、棚卸資産が80万円増加した。法人税等の支払額は200万円。他の調整はない。\n間接法による法人税等支払前の営業キャッシュ・フローはいくらか。",
        choices: ["900万円", "910万円", "920万円", "940万円"],
        correctAnswerIndex: 1,
        explanation: "売上債権の減少は加算し、棚卸資産の増加は減算する。850＋120−30＋50−80＝910万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
    QuizQuestion(
        id: "boki-g1-accounting-100",
        question: "税引前利益850万円、減価償却費120万円、固定資産売却益30万円。売上債権が50万円減少し、棚卸資産が80万円増加した。法人税等の支払額は200万円。他の調整はない。\n法人税等支払後の営業キャッシュ・フローはいくらか。",
        choices: ["710万円", "760万円", "910万円", "660万円"],
        correctAnswerIndex: 0,
        explanation: "税金支払直前の金額から実際の納税額を控除する。910−200＝710万円。",
        sourceQuizLevel: "grade1Accounting"
    ),
]
