import Foundation

let grade1CommercialQuestions: [QuizQuestion] = [
    QuizQuestion(
        id: "boki-g1-commercial-001",
        question: "子会社株式の80％を960万円で取得した。取得時の識別可能な純資産の時価は1,100万円。連結上ののれんはいくらか。",
        choices: ["140万円", "220万円", "880万円", "80万円"],
        correctAnswerIndex: 3,
        explanation: "親会社の持分は1,100×80％＝880万円。取得原価960万円との差額80万円がのれんになる。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-002",
        question: "支配獲得日に子会社の純資産の帳簿価額は800万円。土地の含み益200万円に税率30％で税効果を適用する。親会社の持分が70％なら非支配株主持分はいくらか。",
        choices: ["240万円", "300万円", "658万円", "282万円"],
        correctAnswerIndex: 3,
        explanation: "土地の評価増から繰延税金負債60万円を引く。修正後の純資産940万円の30％が282万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-003",
        question: "期首取得時ののれん150万円を10年で均等償却する。減損がないとき、取得後3期目の期末残高はいくらか。",
        choices: ["100万円", "105万円", "120万円", "135万円"],
        correctAnswerIndex: 1,
        explanation: "毎期の償却額は150÷10＝15万円。3期分を差し引き、150−45＝105万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-004",
        question: "親会社が原価の25％を加算して子会社に販売した。子会社の期末棚卸資産にこの商品が売価で150万円ある。消去する未実現利益はいくらか。",
        choices: ["30万円", "37.5万円", "120万円", "25万円"],
        correctAnswerIndex: 0,
        explanation: "売価125に対して利益は25。150×25÷125＝30万円を消去する。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-005",
        question: "持分80％の子会社の当期純利益は400万円。親会社への売上に含まれる利益のうち50万円が期末に未実現である。税効果を無視すると非支配株主に帰属する利益はいくらか。",
        choices: ["80万円", "70万円", "90万円", "280万円"],
        correctAnswerIndex: 1,
        explanation: "子会社が売り手なので、利益を400−50＝350万円に修正する。非支配株主の取り分は350×20％＝70万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-006",
        question: "前期末に消去した棚卸資産の未実現利益は36万円。当期中にすべて外部へ売却し、当期末に新たな未実現利益が14万円ある。この未実現利益の調整だけで当期の連結売上原価はどう変わるか。",
        choices: ["22万円増加", "22万円減少", "50万円減少", "50万円増加"],
        correctAnswerIndex: 1,
        explanation: "前期分の実現で売上原価が36万円減り、当期分の消去で14万円増える。差し引き22万円減少する。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-007",
        question: "期首に親会社が帳簿価額360万円の設備を子会社に420万円で売却した。残存価額ゼロ、残存耐用年数5年の定額法で償却する。当期末の連結上の設備の帳簿価額はいくらか。",
        choices: ["336万円", "276万円", "288万円", "300万円"],
        correctAnswerIndex: 2,
        explanation: "グループ内売却前の360万円を基準に、1年分の減価償却費72万円を引く。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-008",
        question: "子会社の株式を追加取得し、持分が60％から80％になった。対価は260万円、減少する非支配株主持分は210万円。連結上、差額をどう処理するか。",
        choices: ["のれんを50万円増やす", "資本剰余金を50万円減らす", "資本剰余金を50万円増やす", "特別損失を50万円計上する"],
        correctAnswerIndex: 1,
        explanation: "支配を維持したままの追加取得は資本取引。支払額が減少持分を50万円上回るので資本剰余金を減額する。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-009",
        question: "子会社株式の一部を180万円で売却したが、支配は継続している。増加する非支配株主持分が150万円のとき、税効果を除く連結上の処理はどれか。",
        choices: ["売却益を30万円計上する", "資本剰余金を30万円増やす", "のれんを30万円減らす", "資本剰余金を30万円減らす"],
        correctAnswerIndex: 1,
        explanation: "支配が継続する一部売却は資本取引。売却額180万円と移転した持分150万円の差額を資本剰余金に加える。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-010",
        question: "関連会社の株式を30％保有している。当期純利益200万円、配当総額60万円のとき、持分法による投資簿価の純増額はいくらか。他の調整はない。",
        choices: ["60万円", "18万円", "78万円", "42万円"],
        correctAnswerIndex: 3,
        explanation: "利益の持分60万円を加え、受取配当18万円を引く。純増額は42万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-011",
        question: "関連会社に対する投資額は500万円。取得時の純資産1,600万円に対する持分は25％。のれん相当額を10年で均等償却する。年間の償却額はいくらか。",
        choices: ["5万円", "25万円", "10万円", "40万円"],
        correctAnswerIndex: 2,
        explanation: "取得時の持分は400万円。差額100万円を10年で割り、毎年10万円を持分法による投資損益から差し引く。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-012",
        question: "株式を25％保有する関連会社の当期純利益が360万円、投資に含まれるのれんの当期償却額が12万円である。他に調整がないとき、持分法による投資利益はいくらか。",
        choices: ["87万円", "90万円", "102万円", "78万円"],
        correctAnswerIndex: 3,
        explanation: "持分に応じた利益は360×25％＝90万円。のれんの償却額12万円を差し引く。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-013",
        question: "賞与引当金120万円の全額が翌期に損金になる。解消時の法定実効税率は30％で、全額回収可能とする。期末に計上する税効果はどれか。",
        choices: ["繰延税金資産36万円", "繰延税金負債36万円", "繰延税金資産84万円", "繰延税金負債84万円"],
        correctAnswerIndex: 0,
        explanation: "将来の課税所得を減らす一時差異なので、120×30％＝36万円の繰延税金資産を計上する。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-014",
        question: "その他有価証券の取得原価は1,000万円、期末時価は1,150万円。全部純資産直入法で税率30％なら、税効果適用後の評価差額金はいくらか。",
        choices: ["150万円", "45万円", "195万円", "105万円"],
        correctAnswerIndex: 3,
        explanation: "評価益150万円から繰延税金負債45万円を控除した105万円が純資産に計上される。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-015",
        question: "期首の繰延税金資産は24万円。期末の将来減算一時差異は110万円、税率30％で全額回収できる。すべて損益に関する場合、当期の法人税等調整額はどれか。",
        choices: ["貸方9万円", "借方9万円", "貸方33万円", "借方33万円"],
        correctAnswerIndex: 0,
        explanation: "期末に必要な資産は33万円。増加分9万円を借方に計上し、相手の法人税等調整額は貸方となる。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-016",
        question: "額面1,000万円の満期保有目的債券を期首に960万円で取得した。実効利子率は年5％、表面利率は年3％、年1回期末利払い。利息法による初年度末の償却原価はいくらか。",
        choices: ["978万円", "990万円", "1,008万円", "980万円"],
        correctAnswerIndex: 0,
        explanation: "実効利息960×5％＝48万円と受取利息30万円の差18万円を期首簿価に加える。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-017",
        question: "外貨建買掛金2万ドルを発生時に1ドル145円で記帳した。決算時は1ドル151円で為替予約はない。換算差額の処理はどれか。",
        choices: ["為替差損12万円", "為替差益12万円", "為替差損6万円", "為替差益6万円"],
        correctAnswerIndex: 0,
        explanation: "円換算した債務が2万ドル×6円＝12万円増えるため、為替差損を計上する。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-018",
        question: "期首の資産除去債務は320万円。計上時の割引率が年4％で見積もりに変更はない。1年間の時の経過による調整額はいくらか。",
        choices: ["8万円", "16万円", "12.8万円", "32万円"],
        correctAnswerIndex: 2,
        explanation: "期首の負債残高に当初の割引率を掛ける。320×4％＝12.8万円が当期の費用となる。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-019",
        question: "企業結合で取得した識別可能資産の時価は1,800万円、引受負債の時価は500万円。対価1,420万円で事業を取得した。税効果を無視したのれんはいくらか。",
        choices: ["380万円", "620万円", "120万円", "1,300万円"],
        correctAnswerIndex: 2,
        explanation: "取得した純資産の時価は1,800−500＝1,300万円。対価との差額120万円がのれんになる。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-020",
        question: "連結キャッシュ・フロー計算書を間接法で作る。税金等調整前当期純利益に固定資産売却益40万円を含み、売却代金は160万円だった。売却に関する調整はどれか。",
        choices: ["営業で40万円加算し投資で160万円加算", "営業で160万円控除し投資で40万円加算", "営業で40万円控除し投資で160万円加算", "営業で40万円控除し投資で120万円加算"],
        correctAnswerIndex: 2,
        explanation: "利益に含まれる売却益を営業活動から除き、売却代金の全額を投資活動の収入とする。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-021",
        question: "子会社株式の75％を1,200万円で取得。子会社の資本金800万円、利益剰余金400万円、土地の評価増200万円。税効果は考えない。\n取得前の帳簿上の純資産はいくらか。",
        choices: ["1,500万円", "1,400万円", "1,200万円", "1,000万円"],
        correctAnswerIndex: 2,
        explanation: "帳簿上の資本には土地の評価増を含めない。800＋400＝1,200万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-022",
        question: "子会社株式の75％を1,200万円で取得。子会社の資本金800万円、利益剰余金400万円、土地の評価増200万円。税効果は考えない。\n取得日の時価純資産はいくらか。",
        choices: ["1,400万円", "1,200万円", "1,700万円", "1,300万円"],
        correctAnswerIndex: 0,
        explanation: "純資産に土地の含み益を加える。800＋400＋200＝1,400万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-023",
        question: "子会社株式の75％を1,200万円で取得。子会社の資本金800万円、利益剰余金400万円、土地の評価増200万円。税効果は考えない。\n親会社に帰属する時価純資産はいくらか。",
        choices: ["950万円", "1,050万円", "1,200万円", "1,350万円"],
        correctAnswerIndex: 1,
        explanation: "時価評価後の純資産に親会社の持分比率を掛ける。1,400×0.75＝1,050万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-024",
        question: "子会社株式の75％を1,200万円で取得。子会社の資本金800万円、利益剰余金400万円、土地の評価増200万円。税効果は考えない。\n資本連結で生じるのれんはいくらか。",
        choices: ["150万円", "180万円", "130万円", "170万円"],
        correctAnswerIndex: 0,
        explanation: "投資額から親会社に帰属する時価純資産を差し引く。1,200−1,400×0.75＝150万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-025",
        question: "期首に取得した子会社の設備を連結上で240万円増額した。残存耐用年数6年、残存価額ゼロ、定額法。実効税率30％。\n取得時の繰延税金負債はいくらか。",
        choices: ["40万円", "67万円", "72万円", "70万円"],
        correctAnswerIndex: 2,
        explanation: "評価増は将来加算一時差異になる。240×0.3＝72万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-026",
        question: "期首に取得した子会社の設備を連結上で240万円増額した。残存耐用年数6年、残存価額ゼロ、定額法。実効税率30％。\n最初の1年で追加する減価償却費はいくらか。",
        choices: ["72万円", "45万円", "41万円", "40万円"],
        correctAnswerIndex: 3,
        explanation: "評価増を残存耐用年数で均等に償却する。240÷6＝40万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-027",
        question: "期首に取得した子会社の設備を連結上で240万円増額した。残存耐用年数6年、残存価額ゼロ、定額法。実効税率30％。\n2年経過後に残る評価増はいくらか。",
        choices: ["72万円", "110万円", "140万円", "160万円"],
        correctAnswerIndex: 3,
        explanation: "追加償却の累計額を当初の評価増から引く。240−240÷6×2＝160万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-028",
        question: "期首に取得した子会社の設備を連結上で240万円増額した。残存耐用年数6年、残存価額ゼロ、定額法。実効税率30％。\n2年経過後の繰延税金負債はいくらか。",
        choices: ["51万円", "40万円", "48万円", "49万円"],
        correctAnswerIndex: 2,
        explanation: "未償却の評価増160万円だけが一時差異として残る。160×0.3＝48万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-029",
        question: "親会社の持分は80％。子会社の期首純資産は1,500万円、当期純利益は300万円、配当総額は100万円。他の変動はない。\n非支配株主に帰属する当期純利益はいくらか。",
        choices: ["63万円", "60万円", "55万円", "20万円"],
        correctAnswerIndex: 1,
        explanation: "子会社の利益のうち20％が非支配株主に帰属する。300×0.2＝60万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-030",
        question: "親会社の持分は80％。子会社の期首純資産は1,500万円、当期純利益は300万円、配当総額は100万円。他の変動はない。\n連結上消去する親会社の受取配当金はいくらか。",
        choices: ["83万円", "81万円", "80万円", "60万円"],
        correctAnswerIndex: 2,
        explanation: "親会社が受け取った部分だけがグループ内の配当となる。100×0.8＝80万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-031",
        question: "親会社の持分は80％。子会社の期首純資産は1,500万円、当期純利益は300万円、配当総額は100万円。他の変動はない。\n配当による非支配株主持分の減少額はいくらか。",
        choices: ["22万円", "23万円", "20万円", "60万円"],
        correctAnswerIndex: 2,
        explanation: "外部の株主への配当はその持分を減らす。100×0.2＝20万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-032",
        question: "親会社の持分は80％。子会社の期首純資産は1,500万円、当期純利益は300万円、配当総額は100万円。他の変動はない。\n期末の非支配株主持分はいくらか。",
        choices: ["320万円", "340万円", "330万円", "290万円"],
        correctAnswerIndex: 1,
        explanation: "期首持分に利益の取り分を加え、受け取った配当を差し引く。1,500×0.2＋300×0.2−100×0.2＝340万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-033",
        question: "親会社が原価600万円の商品を子会社へ750万円で販売。期末に40％が子会社の倉庫に残った。税率30％、税効果は全額認識する。\n子会社の個別決算での期末商品額はいくらか。",
        choices: ["300万円", "250万円", "240万円", "330万円"],
        correctAnswerIndex: 0,
        explanation: "子会社にとっての取得原価はグループ内の売価。750×0.4＝300万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-034",
        question: "親会社が原価600万円の商品を子会社へ750万円で販売。期末に40％が子会社の倉庫に残った。税率30％、税効果は全額認識する。\n連結貸借対照表に載せる期末商品額はいくらか。",
        choices: ["290万円", "250万円", "240万円", "300万円"],
        correctAnswerIndex: 2,
        explanation: "企業集団から見た原価を基準にする。600×0.4＝240万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-035",
        question: "親会社が原価600万円の商品を子会社へ750万円で販売。期末に40％が子会社の倉庫に残った。税率30％、税効果は全額認識する。\n消去する未実現利益はいくらか。",
        choices: ["61万円", "65万円", "60万円", "62万円"],
        correctAnswerIndex: 2,
        explanation: "内部利益150万円のうち外部に売れていない割合を消去する。150×0.4＝60万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-036",
        question: "親会社が原価600万円の商品を子会社へ750万円で販売。期末に40％が子会社の倉庫に残った。税率30％、税効果は全額認識する。\n未実現利益の消去に伴う繰延税金資産はいくらか。",
        choices: ["16万円", "21万円", "23万円", "18万円"],
        correctAnswerIndex: 3,
        explanation: "消去する利益に売手側の税率を掛ける。150×0.4×0.3＝18万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-037",
        question: "子会社が親会社に土地を売却した。売価980万円、帳簿価額800万円。子会社に対する親会社の持分は70％。税効果は無視する。\n期末も保有する場合に消去する土地売却益はいくらか。",
        choices: ["120万円", "170万円", "180万円", "230万円"],
        correctAnswerIndex: 2,
        explanation: "グループ外に売却するまで売却益を繰り延べる。980−800＝180万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-038",
        question: "子会社が親会社に土地を売却した。売価980万円、帳簿価額800万円。子会社に対する親会社の持分は70％。税効果は無視する。\n期末も保有する場合の非支配株主に帰属する利益の減少額はいくらか。",
        choices: ["54万円", "120万円", "52万円", "53万円"],
        correctAnswerIndex: 0,
        explanation: "売手が子会社なので未実現利益を持分割合で配分する。180×0.3＝54万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-039",
        question: "子会社が親会社に土地を売却した。売価980万円、帳簿価額800万円。子会社に対する親会社の持分は70％。税効果は無視する。\n翌期に外部へ1,100万円で売った場合の親会社個別の売却益はいくらか。",
        choices: ["140万円", "70万円", "54万円", "120万円"],
        correctAnswerIndex: 3,
        explanation: "親会社が購入したときの金額を売価から引く。1,100−980＝120万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-040",
        question: "子会社が親会社に土地を売却した。売価980万円、帳簿価額800万円。子会社に対する親会社の持分は70％。税効果は無視する。\n翌期に外部へ1,100万円で売った場合の連結売却益はいくらか。",
        choices: ["300万円", "280万円", "120万円", "250万円"],
        correctAnswerIndex: 0,
        explanation: "グループが土地を取得したときの原価から計算する。1,100−800＝300万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-041",
        question: "親会社は子会社への貸付金600万円に対し2％の貸倒引当金を設定する。前期末の同じ貸付金の引当額は8万円で、差額補充法を使う。税効果は無視する。\n期末の個別の貸倒引当金残高はいくらか。",
        choices: ["12万円", "4万円", "7万円", "14万円"],
        correctAnswerIndex: 0,
        explanation: "貸付金残高に設定率を掛ける。600×0.02＝12万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-042",
        question: "親会社は子会社への貸付金600万円に対し2％の貸倒引当金を設定する。前期末の同じ貸付金の引当額は8万円で、差額補充法を使う。税効果は無視する。\n個別決算の貸倒引当金繰入額はいくらか。",
        choices: ["9万円", "4万円", "6万円", "8万円"],
        correctAnswerIndex: 1,
        explanation: "必要な引当残高と前期末残高の差だけを繰り入れる。600×0.02−8＝4万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-043",
        question: "親会社は子会社への貸付金600万円に対し2％の貸倒引当金を設定する。前期末の同じ貸付金の引当額は8万円で、差額補充法を使う。税効果は無視する。\n開始仕訳で増やす利益剰余金期首残高はいくらか。",
        choices: ["7万円", "12万円", "8万円", "9万円"],
        correctAnswerIndex: 2,
        explanation: "前期に消去した引当金の効果を期首の利益剰余金に引き継ぐ。答えは8万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-044",
        question: "親会社は子会社への貸付金600万円に対し2％の貸倒引当金を設定する。前期末の同じ貸付金の引当額は8万円で、差額補充法を使う。税効果は無視する。\n連結修正により減少する貸付金の純額はいくらか。",
        choices: ["618万円", "588万円", "598万円", "608万円"],
        correctAnswerIndex: 1,
        explanation: "貸付金の全額と、その控除項目である引当金12万円の両方が消える。600−12＝588万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-045",
        question: "30％保有する関連会社への期首投資簿価は720万円。当期純利益240万円、配当総額80万円。のれん相当額の当期償却は6万円で、他の調整はない。\nのれん償却前の利益持分はいくらか。",
        choices: ["73万円", "24万円", "74万円", "72万円"],
        correctAnswerIndex: 3,
        explanation: "当期純利益に投資会社の持分比率を掛ける。240×0.3＝72万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-046",
        question: "30％保有する関連会社への期首投資簿価は720万円。当期純利益240万円、配当総額80万円。のれん相当額の当期償却は6万円で、他の調整はない。\n持分法による投資利益はいくらか。",
        choices: ["24万円", "65万円", "66万円", "71万円"],
        correctAnswerIndex: 2,
        explanation: "利益持分からのれん相当額の償却額を控除する。240×0.3−6＝66万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-047",
        question: "30％保有する関連会社への期首投資簿価は720万円。当期純利益240万円、配当総額80万円。のれん相当額の当期償却は6万円で、他の調整はない。\n配当で減額する投資簿価はいくらか。",
        choices: ["23万円", "27万円", "24万円", "66万円"],
        correctAnswerIndex: 2,
        explanation: "持分法では受取配当を投資の回収として扱う。80×0.3＝24万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-048",
        question: "30％保有する関連会社への期首投資簿価は720万円。当期純利益240万円、配当総額80万円。のれん相当額の当期償却は6万円で、他の調整はない。\n持分法適用後の期末投資簿価はいくらか。",
        choices: ["752万円", "762万円", "772万円", "812万円"],
        correctAnswerIndex: 1,
        explanation: "期首簿価に投資利益を加え、受取配当を引く。720＋66−24＝762万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-049",
        question: "期首に額面2,000万円の社債を1,900万円で発行した。年1回期末払い、表面利率3％、実効利子率4％。償却原価法の利息法を用いる。\n初年度末の利息の現金支払額はいくらか。",
        choices: ["55万円", "59万円", "60万円", "76万円"],
        correctAnswerIndex: 2,
        explanation: "支払額は額面と表面利率で決まる。2,000×0.03＝60万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-050",
        question: "期首に額面2,000万円の社債を1,900万円で発行した。年1回期末払い、表面利率3％、実効利子率4％。償却原価法の利息法を用いる。\n初年度の社債利息の費用額はいくらか。",
        choices: ["74万円", "60万円", "79万円", "76万円"],
        correctAnswerIndex: 3,
        explanation: "期首の社債簿価に実効利子率を掛ける。1,900×0.04＝76万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-051",
        question: "期首に額面2,000万円の社債を1,900万円で発行した。年1回期末払い、表面利率3％、実効利子率4％。償却原価法の利息法を用いる。\n初年度の社債簿価の増加額はいくらか。",
        choices: ["15万円", "11万円", "16万円", "14万円"],
        correctAnswerIndex: 2,
        explanation: "費用額と現金支払額の差を社債簿価に加える。76−60＝16万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-052",
        question: "期首に額面2,000万円の社債を1,900万円で発行した。年1回期末払い、表面利率3％、実効利子率4％。償却原価法の利息法を用いる。\n初年度末の社債の償却原価はいくらか。",
        choices: ["1,916万円", "1,816万円", "2,416万円", "1,716万円"],
        correctAnswerIndex: 0,
        explanation: "発行額に利息法による調整額を加える。1,900＋76−60＝1,916万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-053",
        question: "額面1,500万円の満期保有目的債券を1,560万円で期首に取得。差額は金利調整分で満期まで5年、定額法を採用。表面利率は年4％、毎期末に利払いがある。\n毎年の金利調整差額の償却額はいくらか。",
        choices: ["15万円", "14万円", "10万円", "12万円"],
        correctAnswerIndex: 3,
        explanation: "額面超過額を満期までの年数で割る。（1,560−1,500）÷5＝12万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-054",
        question: "額面1,500万円の満期保有目的債券を1,560万円で期首に取得。差額は金利調整分で満期まで5年、定額法を採用。表面利率は年4％、毎期末に利払いがある。\n年間の利息受取額はいくらか。",
        choices: ["48万円", "55万円", "60万円", "61万円"],
        correctAnswerIndex: 2,
        explanation: "額面に約定の利率を掛ける。1,500×0.04＝60万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-055",
        question: "額面1,500万円の満期保有目的債券を1,560万円で期首に取得。差額は金利調整分で満期まで5年、定額法を採用。表面利率は年4％、毎期末に利払いがある。\n当期に収益計上する有価証券利息はいくらか。",
        choices: ["48万円", "50万円", "43万円", "60万円"],
        correctAnswerIndex: 0,
        explanation: "額面を超えて取得した分の償却は受取利息から引く。1,500×0.04−12＝48万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-056",
        question: "額面1,500万円の満期保有目的債券を1,560万円で期首に取得。差額は金利調整分で満期まで5年、定額法を採用。表面利率は年4％、毎期末に利払いがある。\n取得から3年後の債券簿価はいくらか。",
        choices: ["1,624万円", "1,524万円", "1,724万円", "1,824万円"],
        correctAnswerIndex: 1,
        explanation: "プレミアムを毎年12万円ずつ減額する。1,560−12×3＝1,524万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-057",
        question: "外貨建売掛金4万ドルがある。取引日は1ドル140円、決算日は146円、翌期の決済日は143円。為替予約はない。\n売上の当初計上額はいくらか。",
        choices: ["510万円", "550万円", "560万円", "610万円"],
        correctAnswerIndex: 2,
        explanation: "売上は取引日の直物相場で換算する。4×140＝560万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-058",
        question: "外貨建売掛金4万ドルがある。取引日は1ドル140円、決算日は146円、翌期の決済日は143円。為替予約はない。\n決算時の為替差益はいくらか。",
        choices: ["12万円", "24万円", "25万円", "26万円"],
        correctAnswerIndex: 1,
        explanation: "外貨建金銭債権は決算日の相場に換算し直す。4×（146−140）＝24万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-059",
        question: "外貨建売掛金4万ドルがある。取引日は1ドル140円、決算日は146円、翌期の決済日は143円。為替予約はない。\n翌期の決済で発生する為替差損はいくらか。",
        choices: ["12万円", "24万円", "17万円", "10万円"],
        correctAnswerIndex: 0,
        explanation: "決算日の円換算額と実際の回収額との差が翌期の損失となる。4×（146−143）＝12万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-060",
        question: "外貨建売掛金4万ドルがある。取引日は1ドル140円、決算日は146円、翌期の決済日は143円。為替予約はない。\n取引から決済までを通算した為替差益はいくらか。",
        choices: ["14万円", "12万円", "24万円", "15万円"],
        correctAnswerIndex: 1,
        explanation: "最終的な入金額から売上計上額を引く。4×（143−140）＝12万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-061",
        question: "在外子会社の期末資産は100万ドル、負債は40万ドル。期首資本金50万ドル、当期利益10万ドルで配当はない。1ドル当たり払込時120円、期中平均130円、期末135円で換算する。\n換算後の資産合計はいくらか。",
        choices: ["6,000万円", "11,500万円", "13,500万円", "18,500万円"],
        correctAnswerIndex: 2,
        explanation: "資産は原則として決算日の相場で換算する。100×135＝13,500万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-062",
        question: "在外子会社の期末資産は100万ドル、負債は40万ドル。期首資本金50万ドル、当期利益10万ドルで配当はない。1ドル当たり払込時120円、期中平均130円、期末135円で換算する。\n換算後の資本金はいくらか。",
        choices: ["6,100万円", "13,500万円", "6,500万円", "6,000万円"],
        correctAnswerIndex: 3,
        explanation: "資本金には払込時の相場を使う。50×120＝6,000万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-063",
        question: "在外子会社の期末資産は100万ドル、負債は40万ドル。期首資本金50万ドル、当期利益10万ドルで配当はない。1ドル当たり払込時120円、期中平均130円、期末135円で換算する。\n平均相場で換算する当期利益はいくらか。",
        choices: ["1,300万円", "1,600万円", "800万円", "1,400万円"],
        correctAnswerIndex: 0,
        explanation: "収益と費用に期中平均相場を使い、その差を求める。10×130＝1,300万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-064",
        question: "在外子会社の期末資産は100万ドル、負債は40万ドル。期首資本金50万ドル、当期利益10万ドルで配当はない。1ドル当たり払込時120円、期中平均130円、期末135円で換算する。\n為替換算調整勘定の貸方残高はいくらか。",
        choices: ["800万円", "830万円", "1,300万円", "750万円"],
        correctAnswerIndex: 0,
        explanation: "期末相場での純資産と、払込時・平均相場による資本と利益の合計との差を求める。60×135−50×120−10×130＝800万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-065",
        question: "割賦で機械を取得。支払総額は1,200万円、現金購入価額は1,050万円。利息を区分し、据付費30万円を別途支払う。期首から6年、残存価額ゼロで定額償却する。\n利息として区分する総額はいくらか。",
        choices: ["180万円", "170万円", "140万円", "150万円"],
        correctAnswerIndex: 3,
        explanation: "割賦支払総額と現金購入価額との差が利息相当額。1,200−1,050＝150万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-066",
        question: "割賦で機械を取得。支払総額は1,200万円、現金購入価額は1,050万円。利息を区分し、据付費30万円を別途支払う。期首から6年、残存価額ゼロで定額償却する。\n機械の取得原価はいくらか。",
        choices: ["980万円", "1,080万円", "1,380万円", "720万円"],
        correctAnswerIndex: 1,
        explanation: "使用開始に必要な据付費を現金購入価額に加える。1,050＋30＝1,080万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-067",
        question: "割賦で機械を取得。支払総額は1,200万円、現金購入価額は1,050万円。利息を区分し、据付費30万円を別途支払う。期首から6年、残存価額ゼロで定額償却する。\n年間の減価償却費はいくらか。",
        choices: ["190万円", "170万円", "150万円", "180万円"],
        correctAnswerIndex: 3,
        explanation: "利息を除いた取得原価を使用年数で配分する。1,080÷6＝180万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-068",
        question: "割賦で機械を取得。支払総額は1,200万円、現金購入価額は1,050万円。利息を区分し、据付費30万円を別途支払う。期首から6年、残存価額ゼロで定額償却する。\n2年経過後の機械の帳簿価額はいくらか。",
        choices: ["1,080万円", "750万円", "720万円", "700万円"],
        correctAnswerIndex: 2,
        explanation: "取得原価から2年分の減価償却累計額を控除する。1,080−180×2＝720万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-069",
        question: "期首に設備を2,000万円で取得。除去支出の現在価値は300万円、割引率は年5％。耐用年数10年、残存価額ゼロ、定額法。見積変更はない。\n除去費用を含む設備の当初簿価はいくらか。",
        choices: ["1,800万円", "2,100万円", "2,200万円", "2,300万円"],
        correctAnswerIndex: 3,
        explanation: "資産除去債務に対応する除去費用を設備に加算する。2,000＋300＝2,300万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-070",
        question: "期首に設備を2,000万円で取得。除去支出の現在価値は300万円、割引率は年5％。耐用年数10年、残存価額ゼロ、定額法。見積変更はない。\n設備全体の年間減価償却費はいくらか。",
        choices: ["210万円", "230万円", "245万円", "280万円"],
        correctAnswerIndex: 1,
        explanation: "資産計上した除去費用も償却対象になる。2,300÷10＝230万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-071",
        question: "期首に設備を2,000万円で取得。除去支出の現在価値は300万円、割引率は年5％。耐用年数10年、残存価額ゼロ、定額法。見積変更はない。\n初年度末の資産除去債務はいくらか。",
        choices: ["230万円", "315万円", "325万円", "365万円"],
        correctAnswerIndex: 1,
        explanation: "期首の債務に時の経過による調整額を加える。300＋300×0.05＝315万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-072",
        question: "期首に設備を2,000万円で取得。除去支出の現在価値は300万円、割引率は年5％。耐用年数10年、残存価額ゼロ、定額法。見積変更はない。\n初年度の減価償却費と時の経過による調整額の合計はいくらか。",
        choices: ["245万円", "265万円", "295万円", "230万円"],
        correctAnswerIndex: 0,
        explanation: "設備の償却費と負債の増加に伴う費用を合計する。230＋300×0.05＝245万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-073",
        question: "自社株式を1株800円で5,000株取得し、そのうち3,000株を1株950円で処分。手数料はない。\n取得時に計上する自己株式はいくらか。",
        choices: ["285万円", "410万円", "350万円", "400万円"],
        correctAnswerIndex: 3,
        explanation: "取得単価に取得株数を掛け、円を万円に直す。800×5,000÷10,000＝400万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-074",
        question: "自社株式を1株800円で5,000株取得し、そのうち3,000株を1株950円で処分。手数料はない。\n処分時の現金受取額はいくらか。",
        choices: ["160万円", "235万円", "265万円", "285万円"],
        correctAnswerIndex: 3,
        explanation: "処分株数に処分単価を掛ける。950×3,000÷10,000＝285万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-075",
        question: "自社株式を1株800円で5,000株取得し、そのうち3,000株を1株950円で処分。手数料はない。\n自己株式処分差益としてその他資本剰余金に計上する額はいくらか。",
        choices: ["40万円", "44万円", "45万円", "47万円"],
        correctAnswerIndex: 2,
        explanation: "処分価額と処分した株式の帳簿価額との差を求める。（950−800）×3,000÷10,000＝45万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-076",
        question: "自社株式を1株800円で5,000株取得し、そのうち3,000株を1株950円で処分。手数料はない。\n処分後に残る自己株式の帳簿価額はいくらか。",
        choices: ["285万円", "180万円", "160万円", "190万円"],
        correctAnswerIndex: 2,
        explanation: "保有を続ける株式は取得原価のまま残る。800×（5,000−3,000）÷10,000＝160万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-077",
        question: "新株予約権を100個、1個2万円で発行。うち80個が行使され、1個当たり18万円の払込みを受けて新株を発行した。残りは未行使。\n発行時に受け取った新株予約権の対価はいくらか。",
        choices: ["200万円", "190万円", "230万円", "250万円"],
        correctAnswerIndex: 0,
        explanation: "発行した個数と1個当たりの発行価額を掛ける。100×2＝200万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-078",
        question: "新株予約権を100個、1個2万円で発行。うち80個が行使され、1個当たり18万円の払込みを受けて新株を発行した。残りは未行使。\n行使時の現金払込額はいくらか。",
        choices: ["1,440万円", "1,600万円", "1,740万円", "1,940万円"],
        correctAnswerIndex: 0,
        explanation: "実際に行使された個数だけを使う。80×18＝1,440万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-079",
        question: "新株予約権を100個、1個2万円で発行。うち80個が行使され、1個当たり18万円の払込みを受けて新株を発行した。残りは未行使。\n行使による資本金と資本準備金の増加額の合計はいくらか。",
        choices: ["1,600万円", "1,400万円", "1,440万円", "1,900万円"],
        correctAnswerIndex: 0,
        explanation: "行使時の払込額に行使分の新株予約権の簿価を加える。80×（18＋2）＝1,600万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-080",
        question: "新株予約権を100個、1個2万円で発行。うち80個が行使され、1個当たり18万円の払込みを受けて新株を発行した。残りは未行使。\n未行使の新株予約権の残高はいくらか。",
        choices: ["43万円", "45万円", "35万円", "40万円"],
        correctAnswerIndex: 3,
        explanation: "未行使の個数に発行時の単価を掛ける。（100−80）×2＝40万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-081",
        question: "本店は支店へ原価の20％を加算して商品を送る。期首と期末の支店在庫はすべて本店仕入分で、振替価格は期首180万円、期末300万円。当期送付額は振替価格で1,200万円。\n期首在庫に含まれる内部利益はいくらか。",
        choices: ["32万円", "20万円", "35万円", "30万円"],
        correctAnswerIndex: 3,
        explanation: "振替価格に対する利益の割合は20÷120。180×20÷120＝30万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-082",
        question: "本店は支店へ原価の20％を加算して商品を送る。期首と期末の支店在庫はすべて本店仕入分で、振替価格は期首180万円、期末300万円。当期送付額は振替価格で1,200万円。\n期末在庫の企業全体での原価はいくらか。",
        choices: ["200万円", "280万円", "240万円", "250万円"],
        correctAnswerIndex: 3,
        explanation: "本店の原価100に対し振替価格は120となる。300×100÷120＝250万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-083",
        question: "本店は支店へ原価の20％を加算して商品を送る。期首と期末の支店在庫はすべて本店仕入分で、振替価格は期首180万円、期末300万円。当期送付額は振替価格で1,200万円。\n当期送付分に上乗せした内部利益はいくらか。",
        choices: ["250万円", "200万円", "150万円", "190万円"],
        correctAnswerIndex: 1,
        explanation: "送付額を原価と内部利益に分ける。1,200×20÷120＝200万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-084",
        question: "本店は支店へ原価の20％を加算して商品を送る。期首と期末の支店在庫はすべて本店仕入分で、振替価格は期首180万円、期末300万円。当期送付額は振替価格で1,200万円。\n期首と期末の内部利益調整による利益の純減少額はいくらか。",
        choices: ["15万円", "20万円", "22万円", "30万円"],
        correctAnswerIndex: 1,
        explanation: "期末の繰延額から期首の戻入額を控除する。300×20÷120−180×20÷120＝20万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-085",
        question: "売価還元原価法を使う。期首在庫は原価180万円、売価300万円。当期仕入は原価660万円、当初売価900万円。値上げ100万円、値下げ100万円、売上高850万円。棚卸減耗はない。\n販売可能商品の原価合計はいくらか。",
        choices: ["840万円", "860万円", "820万円", "350万円"],
        correctAnswerIndex: 0,
        explanation: "期首商品原価と当期仕入原価を合計する。180＋660＝840万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-086",
        question: "売価還元原価法を使う。期首在庫は原価180万円、売価300万円。当期仕入は原価660万円、当初売価900万円。値上げ100万円、値下げ100万円、売上高850万円。棚卸減耗はない。\n期末在庫の売価総額はいくらか。",
        choices: ["340万円", "350万円", "360万円", "840万円"],
        correctAnswerIndex: 1,
        explanation: "値上げと値下げを反映した売価合計から売上高を引く。300＋900＋100−100−850＝350万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-087",
        question: "売価還元原価法を使う。期首在庫は原価180万円、売価300万円。当期仕入は原価660万円、当初売価900万円。値上げ100万円、値下げ100万円、売上高850万円。棚卸減耗はない。\n期末商品の原価はいくらか。",
        choices: ["195万円", "245万円", "255万円", "350万円"],
        correctAnswerIndex: 1,
        explanation: "原価率は840÷1,200。期末売価にこの率を掛ける。350×840÷1,200＝245万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-088",
        question: "売価還元原価法を使う。期首在庫は原価180万円、売価300万円。当期仕入は原価660万円、当初売価900万円。値上げ100万円、値下げ100万円、売上高850万円。棚卸減耗はない。\n当期の売上原価はいくらか。",
        choices: ["605万円", "245万円", "625万円", "595万円"],
        correctAnswerIndex: 3,
        explanation: "販売可能商品の原価から期末商品原価を控除する。840−245＝595万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-089",
        question: "商品を1個2万円で500個販売した。原価は1個1.2万円。販売時点で5％の返品を見込み、返品商品は元の原価で回収できる。回収費用はない。\n販売時に計上する返金負債はいくらか。",
        choices: ["30万円", "50万円", "52万円", "53万円"],
        correctAnswerIndex: 1,
        explanation: "予想返品分について返金する対価を負債にする。2×500×0.05＝50万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-090",
        question: "商品を1個2万円で500個販売した。原価は1個1.2万円。販売時点で5％の返品を見込み、返品商品は元の原価で回収できる。回収費用はない。\n販売時に認識する売上高はいくらか。",
        choices: ["950万円", "940万円", "380万円", "1,000万円"],
        correctAnswerIndex: 0,
        explanation: "返品が見込まれる分の売上は認識しない。2×500×0.95＝950万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-091",
        question: "商品を1個2万円で500個販売した。原価は1個1.2万円。販売時点で5％の返品を見込み、返品商品は元の原価で回収できる。回収費用はない。\n返品商品の回収権として認識する資産はいくらか。",
        choices: ["30万円", "29万円", "50万円", "35万円"],
        correctAnswerIndex: 0,
        explanation: "返品予定の商品を原価で評価する。1.2×500×0.05＝30万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-092",
        question: "商品を1個2万円で500個販売した。原価は1個1.2万円。販売時点で5％の返品を見込み、返品商品は元の原価で回収できる。回収費用はない。\n返品見込みを反映した売上総利益はいくらか。",
        choices: ["380万円", "360万円", "950万円", "430万円"],
        correctAnswerIndex: 0,
        explanation: "返品されないと見込む数量に1個当たり利益を掛ける。（2−1.2）×500×0.95＝380万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-093",
        question: "会社が保有するその他有価証券の取得原価は600万円。前期末時価は680万円、当期末時価は740万円。全部純資産直入法で税率は両期とも30％。\n前期末のその他有価証券評価差額金はいくらか。",
        choices: ["42万円", "51万円", "54万円", "56万円"],
        correctAnswerIndex: 3,
        explanation: "前期末の含み益から税効果を除く。（680−600）×0.7＝56万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-094",
        question: "会社が保有するその他有価証券の取得原価は600万円。前期末時価は680万円、当期末時価は740万円。全部純資産直入法で税率は両期とも30％。\n当期末の繰延税金負債はいくらか。",
        choices: ["37万円", "98万円", "47万円", "42万円"],
        correctAnswerIndex: 3,
        explanation: "取得原価を上回る額が将来加算一時差異になる。（740−600）×0.3＝42万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-095",
        question: "会社が保有するその他有価証券の取得原価は600万円。前期末時価は680万円、当期末時価は740万円。全部純資産直入法で税率は両期とも30％。\n当期末のその他有価証券評価差額金はいくらか。",
        choices: ["56万円", "97万円", "98万円", "100万円"],
        correctAnswerIndex: 2,
        explanation: "期末評価益に税引後の割合を掛ける。（740−600）×0.7＝98万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-096",
        question: "会社が保有するその他有価証券の取得原価は600万円。前期末時価は680万円、当期末時価は740万円。全部純資産直入法で税率は両期とも30％。\n評価差額金の前期末からの増加額はいくらか。",
        choices: ["42万円", "43万円", "45万円", "98万円"],
        correctAnswerIndex: 0,
        explanation: "保有数量が同じなので時価上昇分の税引後額を求める。（740−680）×0.7＝42万円。",
        sourceQuizLevel: "grade1Commercial"
    ),

    QuizQuestion(
        id: "boki-g1-commercial-097",
        question: "売上高3,000万円、売上原価1,800万円。売上債権は期首400万円、期末520万円。棚卸資産は80万円増加し、仕入債務は30万円減少。全て掛取引で他の調整はない。\n顧客からの現金収入はいくらか。",
        choices: ["1,880万円", "2,880万円", "3,080万円", "2,680万円"],
        correctAnswerIndex: 1,
        explanation: "売上高から売上債権の増加分を控除する。3,000＋400−520＝2,880万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-098",
        question: "売上高3,000万円、売上原価1,800万円。売上債権は期首400万円、期末520万円。棚卸資産は80万円増加し、仕入債務は30万円減少。全て掛取引で他の調整はない。\n当期の商品仕入高はいくらか。",
        choices: ["1,380万円", "1,880万円", "2,080万円", "2,880万円"],
        correctAnswerIndex: 1,
        explanation: "売上原価に棚卸資産の増加額を加える。1,800＋80＝1,880万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-099",
        question: "売上高3,000万円、売上原価1,800万円。売上債権は期首400万円、期末520万円。棚卸資産は80万円増加し、仕入債務は30万円減少。全て掛取引で他の調整はない。\n仕入先への現金支払額はいくらか。",
        choices: ["2,110万円", "2,410万円", "970万円", "1,910万円"],
        correctAnswerIndex: 3,
        explanation: "仕入債務の減少分だけ仕入高を超えて支払った。1,880＋30＝1,910万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
    QuizQuestion(
        id: "boki-g1-commercial-100",
        question: "売上高3,000万円、売上原価1,800万円。売上債権は期首400万円、期末520万円。棚卸資産は80万円増加し、仕入債務は30万円減少。全て掛取引で他の調整はない。\n商品の代金回収額から仕入支払額を引いた金額はいくらか。",
        choices: ["1,910万円", "970万円", "950万円", "960万円"],
        correctAnswerIndex: 1,
        explanation: "回収額と仕入支払額をそれぞれ債権・債務の増減で調整してから差し引く。2,880−1,910＝970万円。",
        sourceQuizLevel: "grade1Commercial"
    ),
]
