import Foundation

let grade1CostQuestions: [QuizQuestion] = [
    QuizQuestion(
        id: "boki-g1-cost-001",
        question: "余剰能力で特別注文を500個受ける。単価1,500円、単位変動費1,100円で、この注文専用の準備費が6万円かかる。通常販売への影響がなければ利益はいくら増えるか。",
        choices: ["20万円", "14万円", "6万円", "8万円"],
        correctAnswerIndex: 1,
        explanation: "追加の貢献利益は400円×500個＝20万円。準備費6万円を引くと14万円の増益。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-002",
        question: "部品1個の変動製造原価は600円、外注単価は750円。年間2,000個を外注すると固定費40万円を回避できる。余剰能力に他の用途がないとき、どちらが有利か。",
        choices: ["自製が10万円有利", "外注が30万円有利", "外注が10万円有利", "自製が40万円有利"],
        correctAnswerIndex: 2,
        explanation: "自製で回避可能な原価は120＋40＝160万円。外注費150万円との差額10万円だけ外注が有利。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-003",
        question: "ある部門の売上高は500万円、変動費350万円、個別固定費180万円。廃止しても固定費60万円が残る。他部門への影響がなければ廃止で全社利益はどう変わるか。",
        choices: ["30万円増加", "60万円増加", "90万円減少", "30万円減少"],
        correctAnswerIndex: 3,
        explanation: "失う貢献利益は150万円、回避できる固定費は120万円。差し引き30万円の減益になる。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-004",
        question: "製品を分離点で売れば200万円、追加加工後は290万円で売れる。追加加工費70万円、配賦済み結合原価120万円。追加加工による利益の変化はどれか。",
        choices: ["20万円減少", "100万円減少", "20万円増加", "90万円増加"],
        correctAnswerIndex: 2,
        explanation: "どちらでも発生する結合原価は判断から除く。売価の上昇90万円から追加加工費70万円を引く。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-005",
        question: "製品Aの単位貢献利益は3,000円で機械を3時間使う。Bは2,400円で2時間使う。機械時間だけが制約で需要が十分なら、優先する製品と1時間当たり貢献利益はどれか。",
        choices: ["Bで1,200円", "Aで1,000円", "Aで3,000円", "Bで2,400円"],
        correctAnswerIndex: 0,
        explanation: "Aは3,000÷3＝1,000円、Bは2,400÷2＝1,200円。限られた機械時間から多くの利益を得られるBを優先する。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-006",
        question: "機械時間は月900時間。1時間当たり貢献利益の高いAは1個に3時間かかり、月200個まで売れる。残りを1個2時間のBに使う。Bの最適生産量は何個か。",
        choices: ["100個", "150個", "300個", "450個"],
        correctAnswerIndex: 1,
        explanation: "Aを200個作ると600時間を使う。残り300時間をBの所要時間2時間で割る。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-007",
        question: "AとBの販売数量比を2対1に保つ。単位貢献利益はAが400円、Bが700円。固定費90万円なら損益分岐点でのAの販売数量は何個か。",
        choices: ["600個", "1,200個", "1,800個", "2,250個"],
        correctAnswerIndex: 1,
        explanation: "Aを2個、Bを1個とする組の貢献利益は1,500円。90万円÷1,500円＝600組なのでAは1,200個。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-008",
        question: "売上高1,200万円、変動費720万円、固定費360万円のとき、営業レバレッジ係数はいくらか。",
        choices: ["3倍", "4倍", "2.5倍", "10倍"],
        correctAnswerIndex: 1,
        explanation: "貢献利益480万円を営業利益120万円で割る。販売量の変化に対する営業利益の感応度は4倍。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-009",
        question: "固定費240万円、貢献利益率40％。売上高営業利益率を10％にしたい。必要な売上高はいくらか。",
        choices: ["600万円", "720万円", "960万円", "800万円"],
        correctAnswerIndex: 3,
        explanation: "売上高の40％から固定費を引いた額が売上高の10％になる。240÷（0.4−0.1）＝800万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-010",
        question: "予算販売量1,000個、実際販売量1,100個、予算単価800円、実際単価760円。実際販売量で計算する販売価格差異はどれか。",
        choices: ["40,000円の不利差異", "44,000円の有利差異", "36,000円の有利差異", "44,000円の不利差異"],
        correctAnswerIndex: 3,
        explanation: "実際単価が予算を40円下回った。実際販売量1,100個を掛けると44,000円の不利差異。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-011",
        question: "予算販売量2,000個、実際販売量1,800個。予算単価900円、予算単位変動費540円。貢献利益ベースの販売数量差異はどれか。",
        choices: ["72,000円の不利差異", "72,000円の有利差異", "180,000円の不利差異", "108,000円の不利差異"],
        correctAnswerIndex: 0,
        explanation: "予算単位貢献利益360円に販売不足200個を掛けると72,000円の不利差異になる。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-012",
        question: "変動予算の固定費は月80万円、変動費率は1時間500円。実際操業度1,600時間で実際発生額が167万円なら予算差異はどれか。",
        choices: ["7万円の有利差異", "13万円の不利差異", "7万円の不利差異", "87万円の不利差異"],
        correctAnswerIndex: 2,
        explanation: "実際操業度での予算許容額は80＋80＝160万円。実際額は7万円超過した。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-013",
        question: "投資額500万円の設備から、今後3年間の各年末に200万円ずつ純現金流入がある。残存価値ゼロ、年金現価係数2.60のとき、正味現在価値はいくらか。",
        choices: ["20万円", "100万円", "200万円", "520万円"],
        correctAnswerIndex: 0,
        explanation: "流入の現在価値は200×2.60＝520万円。初期投資500万円を引く。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-014",
        question: "設備の取得額は600万円。毎年末の純現金流入は3年間で順に250万円、220万円、260万円。各年の現価係数が0.90、0.80、0.70で他に収支がないとき、正味現在価値はいくらか。",
        choices: ["17万円", "−37万円", "130万円", "−17万円"],
        correctAnswerIndex: 3,
        explanation: "流入の現在価値は225＋176＋182＝583万円。600万円を差し引くとマイナス17万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-015",
        question: "設備投資に伴い運転資本が開始時に80万円増加し、最終年度末に全額を回収する。最終年度の現価係数が0.75のとき、運転資本だけが正味現在価値に与える影響はどれか。",
        choices: ["20万円増加", "60万円減少", "80万円減少", "20万円減少"],
        correctAnswerIndex: 3,
        explanation: "開始時に80万円が流出し、回収額の現在価値は80×0.75＝60万円。差額20万円だけ現在価値が減る。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-016",
        question: "内部利益率法で、初めに投資支出があり、その後は正の純現金流入だけが続く。内部利益率の定義はどれか。",
        choices: ["会計上の利益がゼロになる税率", "投資額を耐用年数で割った率", "正味現在価値がゼロになる割引率", "資金調達にかかる平均利率"],
        correctAnswerIndex: 2,
        explanation: "将来の純現金流入の現在価値と初期投資額が等しくなる割引率を内部利益率という。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-017",
        question: "事業部の営業利益は180万円、平均投下資本は1,200万円、要求利益率は10％。残余利益はいくらか。",
        choices: ["60万円", "120万円", "150万円", "180万円"],
        correctAnswerIndex: 0,
        explanation: "投下資本に対する要求利益は1,200×10％＝120万円。営業利益から差し引くと60万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-018",
        question: "事業部の売上高営業利益率が8％、投下資本回転率が2.5回のとき、営業利益を基準とする投下資本利益率はいくらか。",
        choices: ["3.2％", "20％", "8％", "10.5％"],
        correctAnswerIndex: 1,
        explanation: "売上高営業利益率と投下資本回転率を掛ける。8％×2.5＝20％。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-019",
        question: "供給部門は能力を使い切っている。外販単価1,500円、変動製造原価900円、外販時だけの変動販売費100円。内部振替で外販が同数減る場合、供給側の最低振替価格はいくらか。",
        choices: ["900円", "1,000円", "1,400円", "1,500円"],
        correctAnswerIndex: 2,
        explanation: "失う外販貢献利益は1,500−900−100＝500円。内部振替の変動費900円に機会原価500円を加える。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-020",
        question: "目標販売価格が5,000円、目標利益率が売価の20％、現状の見積原価が4,350円。許容原価を目標にすると1個当たりいくら原価を下げる必要があるか。",
        choices: ["350円", "650円", "870円", "1,000円"],
        correctAnswerIndex: 0,
        explanation: "許容原価は5,000×80％＝4,000円。見積原価4,350円との差350円が必要な低減額。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-021",
        question: "製品の売価は1個2,500円、変動費は1,500円、月間固定費は360万円。当月は5,000個販売した。\n当月の貢献利益はいくらか。",
        choices: ["510万円", "450万円", "350万円", "500万円"],
        correctAnswerIndex: 3,
        explanation: "単位貢献利益に実際販売量を掛け、万円に換算する。5,000×（2,500−1,500）÷10,000＝500万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-022",
        question: "製品の売価は1個2,500円、変動費は1,500円、月間固定費は360万円。当月は5,000個販売した。\n損益分岐点売上高はいくらか。",
        choices: ["930万円", "910万円", "900万円", "500万円"],
        correctAnswerIndex: 2,
        explanation: "貢献利益率は1,000÷2,500で40％。固定費をこの率で割る。360÷0.4＝900万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-023",
        question: "製品の売価は1個2,500円、変動費は1,500円、月間固定費は360万円。当月は5,000個販売した。\n安全余裕額はいくらか。",
        choices: ["370万円", "300万円", "350万円", "900万円"],
        correctAnswerIndex: 2,
        explanation: "実際売上高から損益分岐点売上高を引く。1,250−900＝350万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-024",
        question: "製品の売価は1個2,500円、変動費は1,500円、月間固定費は360万円。当月は5,000個販売した。\n営業利益200万円を達成するための売上高はいくらか。",
        choices: ["900万円", "1,500万円", "1,900万円", "1,400万円"],
        correctAnswerIndex: 3,
        explanation: "固定費と目標営業利益を回収するために必要な売上高を求める。（360＋200）÷0.4＝1,400万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-025",
        question: "甲の売上構成比は60％で貢献利益率は30％。乙は売上構成比40％で貢献利益率は55％。共通固定費は480万円。この構成比を維持する。\n全社の損益分岐点売上高はいくらか。",
        choices: ["1,000万円", "1,200万円", "1,400万円", "1,600万円"],
        correctAnswerIndex: 1,
        explanation: "製品別貢献利益率を売上構成比で加重平均する。480÷（0.6×0.3＋0.4×0.55）＝1,200万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-026",
        question: "甲の売上構成比は60％で貢献利益率は30％。乙は売上構成比40％で貢献利益率は55％。共通固定費は480万円。この構成比を維持する。\n損益分岐点での甲の売上高はいくらか。",
        choices: ["1,200万円", "670万円", "730万円", "720万円"],
        correctAnswerIndex: 3,
        explanation: "全社の損益分岐点売上高を甲の構成比で配分する。1,200×0.6＝720万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-027",
        question: "甲の売上構成比は60％で貢献利益率は30％。乙は売上構成比40％で貢献利益率は55％。共通固定費は480万円。この構成比を維持する。\n全社売上高が1,500万円のときの乙の貢献利益はいくらか。",
        choices: ["320万円", "380万円", "330万円", "720万円"],
        correctAnswerIndex: 2,
        explanation: "乙の売上高に乙固有の貢献利益率を掛ける。1,500×0.4×0.55＝330万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-028",
        question: "甲の売上構成比は60％で貢献利益率は30％。乙は売上構成比40％で貢献利益率は55％。共通固定費は480万円。この構成比を維持する。\n営業利益率10％を確保する全社売上高はいくらか。",
        choices: ["1,800万円", "720万円", "1,500万円", "1,600万円"],
        correctAnswerIndex: 3,
        explanation: "加重平均した貢献利益率と目標利益率の差で固定費を割る。480÷（0.4−0.1）＝1,600万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-029",
        question: "当期の営業利益は200万円、貢献利益は600万円、売上高は1,500万円。販売単価、単位変動費、固定費は変わらない。\n当期の固定費総額はいくらか。",
        choices: ["400万円", "290万円", "430万円", "410万円"],
        correctAnswerIndex: 0,
        explanation: "貢献利益から固定費を差し引いたものが営業利益となる。600−200＝400万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-030",
        question: "当期の営業利益は200万円、貢献利益は600万円、売上高は1,500万円。販売単価、単位変動費、固定費は変わらない。\n販売量が15％増えたときの営業利益はいくらか。",
        choices: ["290万円", "400万円", "310万円", "270万円"],
        correctAnswerIndex: 0,
        explanation: "販売量とともに貢献利益が増え、固定費は変わらない。600×1.15−400＝290万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-031",
        question: "当期の営業利益は200万円、貢献利益は600万円、売上高は1,500万円。販売単価、単位変動費、固定費は変わらない。\n売上高が20％減ったときの営業利益はいくらか。",
        choices: ["80万円", "82万円", "79万円", "85万円"],
        correctAnswerIndex: 0,
        explanation: "売上高と貢献利益の減少率は同じになる。600×0.8−400＝80万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-032",
        question: "当期の営業利益は200万円、貢献利益は600万円、売上高は1,500万円。販売単価、単位変動費、固定費は変わらない。\n営業利益を100万円増やすために必要な追加売上高はいくらか。",
        choices: ["240万円", "290万円", "200万円", "250万円"],
        correctAnswerIndex: 3,
        explanation: "固定費が変わらないので、必要な増益額を貢献利益率で割る。100÷（600÷1,500）＝250万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-033",
        question: "予算売上高は4月500万円、5月600万円、6月800万円、7月700万円。売上の20％を当月、50％を翌月、30％を翌々月に回収する。貸倒れはない。\n6月の売上高のうち6月中に回収する額はいくらか。",
        choices: ["180万円", "160万円", "170万円", "190万円"],
        correctAnswerIndex: 1,
        explanation: "当月の売上高に即時回収割合を掛ける。800×0.2＝160万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-034",
        question: "予算売上高は4月500万円、5月600万円、6月800万円、7月700万円。売上の20％を当月、50％を翌月、30％を翌々月に回収する。貸倒れはない。\n6月の現金回収額合計はいくらか。",
        choices: ["610万円", "720万円", "560万円", "620万円"],
        correctAnswerIndex: 0,
        explanation: "4月分、5月分、6月分をそれぞれの回収条件で合計する。500×0.3＋600×0.5＋800×0.2＝610万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-035",
        question: "予算売上高は4月500万円、5月600万円、6月800万円、7月700万円。売上の20％を当月、50％を翌月、30％を翌々月に回収する。貸倒れはない。\n6月末の未回収残高はいくらか。",
        choices: ["720万円", "840万円", "820万円", "830万円"],
        correctAnswerIndex: 2,
        explanation: "5月分の30％と6月分の80％が未回収となる。600×0.3＋800×0.8＝820万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-036",
        question: "予算売上高は4月500万円、5月600万円、6月800万円、7月700万円。売上の20％を当月、50％を翌月、30％を翌々月に回収する。貸倒れはない。\n7月の現金回収額合計はいくらか。",
        choices: ["720万円", "740万円", "750万円", "820万円"],
        correctAnswerIndex: 0,
        explanation: "5月売上の残り、6月売上の半分、7月売上の当月回収分を足す。600×0.3＋800×0.5＋700×0.2＝720万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-037",
        question: "4月、5月、6月の販売予算はそれぞれ1,000個、1,200個、900個。各月末に翌月販売量の20％を製品在庫とする。3月末在庫は200個。仕損はない。\n4月末の目標製品在庫は何個か。",
        choices: ["220個", "240個", "250個", "190個"],
        correctAnswerIndex: 1,
        explanation: "翌月である5月の販売予算に目標在庫率を掛ける。1,200×0.2＝240個。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-038",
        question: "4月、5月、6月の販売予算はそれぞれ1,000個、1,200個、900個。各月末に翌月販売量の20％を製品在庫とする。3月末在庫は200個。仕損はない。\n4月の生産予算量は何個か。",
        choices: ["840個", "940個", "1,040個", "1,140個"],
        correctAnswerIndex: 2,
        explanation: "販売量に目標月末在庫を加え、月初在庫を控除する。1,000＋240−200＝1,040個。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-039",
        question: "4月、5月、6月の販売予算はそれぞれ1,000個、1,200個、900個。各月末に翌月販売量の20％を製品在庫とする。3月末在庫は200個。仕損はない。\n5月の生産予算量は何個か。",
        choices: ["1,040個", "1,140個", "1,240個", "1,640個"],
        correctAnswerIndex: 1,
        explanation: "5月末の目標在庫は6月販売量から計算する。1,200＋900×0.2−240＝1,140個。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-040",
        question: "4月、5月、6月の販売予算はそれぞれ1,000個、1,200個、900個。各月末に翌月販売量の20％を製品在庫とする。3月末在庫は200個。仕損はない。\n4月と5月を合わせた生産予算量は何個か。",
        choices: ["1,040個", "1,980個", "2,180個", "2,280個"],
        correctAnswerIndex: 2,
        explanation: "2か月分の販売量に5月末と3月末の在庫差額を加える。1,000＋1,200＋180−200＝2,180個。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-041",
        question: "7月の生産予算は800個、8月は1,000個。製品1個に材料を3kg使う。材料の月末目標在庫は翌月所要量の15％。7月初の材料は300kg。\n7月の材料消費予算量は何kgか。",
        choices: ["2,400kg", "1,900kg", "2,300kg", "2,550kg"],
        correctAnswerIndex: 0,
        explanation: "生産予定数量に1個当たりの材料所要量を掛ける。800×3＝2,400kg。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-042",
        question: "7月の生産予算は800個、8月は1,000個。製品1個に材料を3kg使う。材料の月末目標在庫は翌月所要量の15％。7月初の材料は300kg。\n7月末の目標材料在庫は何kgか。",
        choices: ["150kg", "450kg", "460kg", "430kg"],
        correctAnswerIndex: 1,
        explanation: "8月の材料消費予定量に目標保有割合を掛ける。1,000×3×0.15＝450kg。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-043",
        question: "7月の生産予算は800個、8月は1,000個。製品1個に材料を3kg使う。材料の月末目標在庫は翌月所要量の15％。7月初の材料は300kg。\n7月に増やす材料在庫量は何kgか。",
        choices: ["200kg", "130kg", "150kg", "450kg"],
        correctAnswerIndex: 2,
        explanation: "月末目標量と月初保有量との差を求める。450−300＝150kg。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-044",
        question: "7月の生産予算は800個、8月は1,000個。製品1個に材料を3kg使う。材料の月末目標在庫は翌月所要量の15％。7月初の材料は300kg。\n7月の材料購入予算量は何kgか。",
        choices: ["2,550kg", "2,650kg", "3,050kg", "2,400kg"],
        correctAnswerIndex: 0,
        explanation: "当月に使う量に材料在庫の増加分を加える。800×3＋450−300＝2,550kg。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-045",
        question: "製品の年間自製量は4,000個。1個の変動製造原価は800円、外注単価は1,000円。外注すると年間固定費60万円を節約し、空いた設備で別製品の貢献利益50万円を得る。他の差はない。\n外注した場合の年間購入額はいくらか。",
        choices: ["400万円", "410万円", "430万円", "450万円"],
        correctAnswerIndex: 0,
        explanation: "外注する数量に購入単価を掛ける。4,000×1,000÷10,000＝400万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-046",
        question: "製品の年間自製量は4,000個。1個の変動製造原価は800円、外注単価は1,000円。外注すると年間固定費60万円を節約し、空いた設備で別製品の貢献利益50万円を得る。他の差はない。\n外注で回避できる変動費と固定費の合計はいくらか。",
        choices: ["400万円", "430万円", "390万円", "380万円"],
        correctAnswerIndex: 3,
        explanation: "節約できる自製費用だけを集計する。4,000×800÷10,000＋60＝380万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-047",
        question: "製品の年間自製量は4,000個。1個の変動製造原価は800円、外注単価は1,000円。外注すると年間固定費60万円を節約し、空いた設備で別製品の貢献利益50万円を得る。他の差はない。\n自製を続けた場合に失う別製品の利益を含む関連原価はいくらか。",
        choices: ["380万円", "410万円", "430万円", "480万円"],
        correctAnswerIndex: 2,
        explanation: "回避可能な自製費用に機会原価を加える。320＋60＋50＝430万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-048",
        question: "製品の年間自製量は4,000個。1個の変動製造原価は800円、外注単価は1,000円。外注すると年間固定費60万円を節約し、空いた設備で別製品の貢献利益50万円を得る。他の差はない。\n外注に切り替えた場合の年間利益増加額はいくらか。",
        choices: ["30万円", "35万円", "32万円", "29万円"],
        correctAnswerIndex: 0,
        explanation: "節約額と追加利益の合計から外注費を引く。320＋60＋50−400＝30万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-049",
        question: "通常品の売価は1個3,000円、変動費は1,800円。特別注文1,000個の単価は2,400円、変動費は通常品と同じ。余力は600個で、超過分は通常販売を減らす。追加固定費はない。\n特別注文そのものの貢献利益はいくらか。",
        choices: ["480,000円", "600,000円", "650,000円", "550,000円"],
        correctAnswerIndex: 1,
        explanation: "通常販売への影響を考慮する前の追加貢献利益を計算する。（2,400−1,800）×1,000＝600,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-050",
        question: "通常品の売価は1個3,000円、変動費は1,800円。特別注文1,000個の単価は2,400円、変動費は通常品と同じ。余力は600個で、超過分は通常販売を減らす。追加固定費はない。\n通常販売の減少による機会原価はいくらか。",
        choices: ["460,000円", "470,000円", "480,000円", "600,000円"],
        correctAnswerIndex: 2,
        explanation: "余力を超える数量に通常品の単位貢献利益を掛ける。（1,000−600）×（3,000−1,800）＝480,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-051",
        question: "通常品の売価は1個3,000円、変動費は1,800円。特別注文1,000個の単価は2,400円、変動費は通常品と同じ。余力は600個で、超過分は通常販売を減らす。追加固定費はない。\n特別注文を受けるときの利益増加額はいくらか。",
        choices: ["130,000円", "70,000円", "150,000円", "120,000円"],
        correctAnswerIndex: 3,
        explanation: "特別注文の貢献利益から失う通常品の利益を引く。600,000−480,000＝120,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-052",
        question: "通常品の売価は1個3,000円、変動費は1,800円。特別注文1,000個の単価は2,400円、変動費は通常品と同じ。余力は600個で、超過分は通常販売を減らす。追加固定費はない。\n全体の利益を減らさず受注できる最低単価はいくらか。",
        choices: ["2,380円", "2,580円", "2,280円", "2,180円"],
        correctAnswerIndex: 2,
        explanation: "単位変動費に、注文1個当たりに配分した機会原価を加える。1,800＋480,000÷1,000＝2,280円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-053",
        question: "販売制約のある製品AとBを同じ機械で作る。Aは1個2時間で貢献利益3,600円、Bは1個3時間で4,500円。機械は月1,800時間。Aの需要上限は600個、Bは十分な需要がある。\nAの機械1時間当たり貢献利益はいくらか。",
        choices: ["1,700円", "1,500円", "1,800円", "1,600円"],
        correctAnswerIndex: 2,
        explanation: "単位貢献利益を1個の所要時間で割る。3,600÷2＝1,800円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-054",
        question: "販売制約のある製品AとBを同じ機械で作る。Aは1個2時間で貢献利益3,600円、Bは1個3時間で4,500円。機械は月1,800時間。Aの需要上限は600個、Bは十分な需要がある。\nBの機械1時間当たり貢献利益はいくらか。",
        choices: ["2,000円", "1,800円", "1,700円", "1,500円"],
        correctAnswerIndex: 3,
        explanation: "制約資源1単位当たりに換算すると優先順位を比較できる。4,500÷3＝1,500円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-055",
        question: "販売制約のある製品AとBを同じ機械で作る。Aは1個2時間で貢献利益3,600円、Bは1個3時間で4,500円。機械は月1,800時間。Aの需要上限は600個、Bは十分な需要がある。\n最適構成におけるBの月間貢献利益はいくらか。",
        choices: ["890,000円", "900,000円", "910,000円", "950,000円"],
        correctAnswerIndex: 1,
        explanation: "1時間当たりの利益が高いAを上限まで作り、残りの時間をBに使う。（1,800−600×2）÷3×4,500＝900,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-056",
        question: "販売制約のある製品AとBを同じ機械で作る。Aは1個2時間で貢献利益3,600円、Bは1個3時間で4,500円。機械は月1,800時間。Aの需要上限は600個、Bは十分な需要がある。\n最適構成での月間貢献利益合計はいくらか。",
        choices: ["2,860,000円", "2,960,000円", "3,060,000円", "3,360,000円"],
        correctAnswerIndex: 2,
        explanation: "Aを600個、Bを200個生産すると機械時間を最も有利に使える。600×3,600＋200×4,500＝3,060,000円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-057",
        question: "設備に1,000万円を投資し毎年末に純現金流入300万円を4年間得る。4年末の処分収入は100万円。年金現価係数は3.20、4年後の現価係数は0.70。税金は無視する。\n営業による4年分の純現金流入の現在価値はいくらか。",
        choices: ["970万円", "990万円", "1,030万円", "960万円"],
        correctAnswerIndex: 3,
        explanation: "毎年同額の流入には年金現価係数を使う。300×3.2＝960万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-058",
        question: "設備に1,000万円を投資し毎年末に純現金流入300万円を4年間得る。4年末の処分収入は100万円。年金現価係数は3.20、4年後の現価係数は0.70。税金は無視する。\n設備処分収入の現在価値はいくらか。",
        choices: ["68万円", "70万円", "30万円", "71万円"],
        correctAnswerIndex: 1,
        explanation: "最終年の一度だけの収入には単一の現価係数を使う。100×0.7＝70万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-059",
        question: "設備に1,000万円を投資し毎年末に純現金流入300万円を4年間得る。4年末の処分収入は100万円。年金現価係数は3.20、4年後の現価係数は0.70。税金は無視する。\n投資案の正味現在価値はいくらか。",
        choices: ["30万円", "70万円", "29万円", "28万円"],
        correctAnswerIndex: 0,
        explanation: "営業と処分の現在価値合計から初期投資額を引く。300×3.2＋100×0.7−1,000＝30万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-060",
        question: "設備に1,000万円を投資し毎年末に純現金流入300万円を4年間得る。4年末の処分収入は100万円。年金現価係数は3.20、4年後の現価係数は0.70。税金は無視する。\n正味現在価値がゼロになる取得価額はいくらか。",
        choices: ["830万円", "1,030万円", "1,230万円", "960万円"],
        correctAnswerIndex: 1,
        explanation: "将来収入の現在価値合計が投資可能な上限となる。300×3.2＋100×0.7＝1,030万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-061",
        question: "新設備の取得額は800万円。耐用年数5年、残存価額ゼロ、定額法。年間売上増加500万円、減価償却以外の年間現金費用増加200万円。税率30％、運転資本の変化なし。\n年間の減価償却による節税額はいくらか。",
        choices: ["49万円", "140万円", "48万円", "53万円"],
        correctAnswerIndex: 2,
        explanation: "減価償却費に税率を掛けると現金支出を伴わない費用の節税効果が分かる。800÷5×0.3＝48万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-062",
        question: "新設備の取得額は800万円。耐用年数5年、残存価額ゼロ、定額法。年間売上増加500万円、減価償却以外の年間現金費用増加200万円。税率30％、運転資本の変化なし。\n毎年の税引前営業利益の増加額はいくらか。",
        choices: ["258万円", "160万円", "140万円", "150万円"],
        correctAnswerIndex: 2,
        explanation: "増分収入から現金費用と減価償却費を差し引く。500−200−800÷5＝140万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-063",
        question: "新設備の取得額は800万円。耐用年数5年、残存価額ゼロ、定額法。年間売上増加500万円、減価償却以外の年間現金費用増加200万円。税率30％、運転資本の変化なし。\n毎年の税引後営業利益の増加額はいくらか。",
        choices: ["98万円", "96万円", "99万円", "140万円"],
        correctAnswerIndex: 0,
        explanation: "増加した営業利益から税負担を除く。140×0.7＝98万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-064",
        question: "新設備の取得額は800万円。耐用年数5年、残存価額ゼロ、定額法。年間売上増加500万円、減価償却以外の年間現金費用増加200万円。税率30％、運転資本の変化なし。\n毎年の税引後営業キャッシュ・フローの増加額はいくらか。",
        choices: ["258万円", "248万円", "140万円", "288万円"],
        correctAnswerIndex: 0,
        explanation: "税引後利益に非資金費用である減価償却費を足し戻す。140×0.7＋160＝258万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-065",
        question: "新設備購入に1,200万円、設置に80万円を要する。旧設備の簿価は300万円、売却代金は400万円。税率30％で売却益への課税は即時。追加運転資本は150万円。\n旧設備の売却に伴う税額はいくらか。",
        choices: ["29万円", "30万円", "32万円", "35万円"],
        correctAnswerIndex: 1,
        explanation: "売却代金のうち帳簿価額を上回る額が課税対象となる。（400−300）×0.3＝30万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-066",
        question: "新設備購入に1,200万円、設置に80万円を要する。旧設備の簿価は300万円、売却代金は400万円。税率30％で売却益への課税は即時。追加運転資本は150万円。\n旧設備の税引後売却手取額はいくらか。",
        choices: ["360万円", "370万円", "420万円", "910万円"],
        correctAnswerIndex: 1,
        explanation: "売却収入から増加する税金を控除する。400−100×0.3＝370万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-067",
        question: "新設備購入に1,200万円、設置に80万円を要する。旧設備の簿価は300万円、売却代金は400万円。税率30％で売却益への課税は即時。追加運転資本は150万円。\n運転資本を除く設備更新の正味初期支出額はいくらか。",
        choices: ["910万円", "370万円", "900万円", "890万円"],
        correctAnswerIndex: 0,
        explanation: "購入・設置費から旧設備の税引後手取額を引く。1,200＋80−370＝910万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-068",
        question: "新設備購入に1,200万円、設置に80万円を要する。旧設備の簿価は300万円、売却代金は400万円。税率30％で売却益への課税は即時。追加運転資本は150万円。\n追加運転資本も含めた正味初期支出額はいくらか。",
        choices: ["910万円", "1,360万円", "1,260万円", "1,060万円"],
        correctAnswerIndex: 3,
        explanation: "設備の更新に加え、運転資本の増加も初期の資金流出になる。1,200＋80−370＋150＝1,060万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-069",
        question: "初期投資900万円に対し、各年の純現金流入は1年目300万円、2年目350万円、3年目400万円、4年目200万円。現価係数は順に0.9、0.8、0.7、0.6とする。\n割引をしない場合の2年末の未回収投資額はいくらか。",
        choices: ["260万円", "550万円", "300万円", "250万円"],
        correctAnswerIndex: 3,
        explanation: "最初の2年間の回収額を初期投資から引く。900−300−350＝250万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-070",
        question: "初期投資900万円に対し、各年の純現金流入は1年目300万円、2年目350万円、3年目400万円、4年目200万円。現価係数は順に0.9、0.8、0.7、0.6とする。\n1年目と2年目の純現金流入の現在価値合計はいくらか。",
        choices: ["250万円", "600万円", "560万円", "550万円"],
        correctAnswerIndex: 3,
        explanation: "各年の流入額に対応する現価係数を掛けて足す。300×0.9＋350×0.8＝550万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-071",
        question: "初期投資900万円に対し、各年の純現金流入は1年目300万円、2年目350万円、3年目400万円、4年目200万円。現価係数は順に0.9、0.8、0.7、0.6とする。\n割引後の3年末の未回収投資額はいくらか。",
        choices: ["50万円", "68万円", "73万円", "70万円"],
        correctAnswerIndex: 3,
        explanation: "3年目までに回収した現在価値合計を投資額から控除する。900−550−400×0.7＝70万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-072",
        question: "初期投資900万円に対し、各年の純現金流入は1年目300万円、2年目350万円、3年目400万円、4年目200万円。現価係数は順に0.9、0.8、0.7、0.6とする。\n4年間の投資案全体の正味現在価値はいくらか。",
        choices: ["50万円", "51万円", "70万円", "48万円"],
        correctAnswerIndex: 0,
        explanation: "4年分の純現金流入を割り引き、当初支出を差し引く。550＋400×0.7＋200×0.6−900＝50万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-073",
        question: "事業部の売上高4,000万円、変動費2,400万円。部門管理者が管理可能な個別固定費500万円、管理不能な個別固定費300万円。配賦された本社共通費200万円。変動費は全て管理可能。\n事業部の貢献利益はいくらか。",
        choices: ["600万円", "1,600万円", "1,800万円", "2,100万円"],
        correctAnswerIndex: 1,
        explanation: "売上高から変動費だけを引く。4,000−2,400＝1,600万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-074",
        question: "事業部の売上高4,000万円、変動費2,400万円。部門管理者が管理可能な個別固定費500万円、管理不能な個別固定費300万円。配賦された本社共通費200万円。変動費は全て管理可能。\n事業部の管理可能利益はいくらか。",
        choices: ["800万円", "1,100万円", "1,200万円", "1,600万円"],
        correctAnswerIndex: 1,
        explanation: "管理者が責任を負うことのできる費用だけを控除する。4,000−2,400−500＝1,100万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-075",
        question: "事業部の売上高4,000万円、変動費2,400万円。部門管理者が管理可能な個別固定費500万円、管理不能な個別固定費300万円。配賦された本社共通費200万円。変動費は全て管理可能。\n本社共通費配賦前の事業部利益はいくらか。",
        choices: ["780万円", "1,100万円", "850万円", "800万円"],
        correctAnswerIndex: 3,
        explanation: "事業部固有の固定費は管理可能性にかかわらず差し引く。1,600−500−300＝800万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-076",
        question: "事業部の売上高4,000万円、変動費2,400万円。部門管理者が管理可能な個別固定費500万円、管理不能な個別固定費300万円。配賦された本社共通費200万円。変動費は全て管理可能。\n本社共通費配賦後の事業部利益はいくらか。",
        choices: ["620万円", "600万円", "650万円", "800万円"],
        correctAnswerIndex: 1,
        explanation: "事業部固有の費用に加え、本社からの配賦額を差し引く。1,600−500−300−200＝600万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-077",
        question: "事業部の平均投下資本は2,000万円、営業利益は320万円、最低要求利益率は12％。追加投資500万円で営業利益が70万円増える。\n追加投資前の残余利益はいくらか。",
        choices: ["60万円", "75万円", "82万円", "80万円"],
        correctAnswerIndex: 3,
        explanation: "現在の営業利益から必要な資本コストを控除する。320−2,000×0.12＝80万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-078",
        question: "事業部の平均投下資本は2,000万円、営業利益は320万円、最低要求利益率は12％。追加投資500万円で営業利益が70万円増える。\n追加投資部分だけに要求される利益はいくらか。",
        choices: ["59万円", "60万円", "62万円", "90万円"],
        correctAnswerIndex: 1,
        explanation: "追加投下資本に最低要求利益率を掛ける。500×0.12＝60万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-079",
        question: "事業部の平均投下資本は2,000万円、営業利益は320万円、最低要求利益率は12％。追加投資500万円で営業利益が70万円増える。\n追加投資による残余利益の増加額はいくらか。",
        choices: ["11万円", "9万円", "13万円", "10万円"],
        correctAnswerIndex: 3,
        explanation: "利益の増分から追加投資に要求される利益を差し引く。70−500×0.12＝10万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-080",
        question: "事業部の平均投下資本は2,000万円、営業利益は320万円、最低要求利益率は12％。追加投資500万円で営業利益が70万円増える。\n追加投資後の事業部全体の残余利益はいくらか。",
        choices: ["60万円", "85万円", "88万円", "90万円"],
        correctAnswerIndex: 3,
        explanation: "投資後の営業利益と投下資本全体で計算する。320＋70−（2,000＋500）×0.12＝90万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-081",
        question: "活動基準原価計算で段取り費120万円を60回、検査費180万円を900時間で配賦する。製品Xは段取り15回、検査200時間を使い、直接費は150万円。\nXに配賦する段取り費はいくらか。",
        choices: ["35万円", "30万円", "70万円", "33万円"],
        correctAnswerIndex: 1,
        explanation: "段取り回数の比率で活動原価を配分する。120×15÷60＝30万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-082",
        question: "活動基準原価計算で段取り費120万円を60回、検査費180万円を900時間で配賦する。製品Xは段取り15回、検査200時間を使い、直接費は150万円。\nXに配賦する検査費はいくらか。",
        choices: ["41万円", "70万円", "40万円", "42万円"],
        correctAnswerIndex: 2,
        explanation: "検査時間の比率を検査活動の原価に掛ける。180×200÷900＝40万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-083",
        question: "活動基準原価計算で段取り費120万円を60回、検査費180万円を900時間で配賦する。製品Xは段取り15回、検査200時間を使い、直接費は150万円。\nXに配賦する活動原価合計はいくらか。",
        choices: ["30万円", "65万円", "70万円", "69万円"],
        correctAnswerIndex: 2,
        explanation: "活動ごとに異なる配賦基準で求めた金額を合算する。120×15÷60＋180×200÷900＝70万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-084",
        question: "活動基準原価計算で段取り費120万円を60回、検査費180万円を900時間で配賦する。製品Xは段取り15回、検査200時間を使い、直接費は150万円。\nXの直接費を含む製造原価はいくらか。",
        choices: ["200万円", "220万円", "250万円", "270万円"],
        correctAnswerIndex: 1,
        explanation: "製品に直接集計した費用と活動原価を加える。150＋30＋40＝220万円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-085",
        question: "製品の目標売価は12,000円、目標利益率は売価の25％。現状の成行原価は10,200円。設計変更で材料費を700円、加工費を300円削減できる。\n製品1個当たりの目標利益はいくらか。",
        choices: ["9,000円", "3,000円", "2,900円", "2,500円"],
        correctAnswerIndex: 1,
        explanation: "目標利益率は販売価格を基準にする。12,000×0.25＝3,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-086",
        question: "製品の目標売価は12,000円、目標利益率は売価の25％。現状の成行原価は10,200円。設計変更で材料費を700円、加工費を300円削減できる。\n製品1個当たりの許容原価はいくらか。",
        choices: ["9,300円", "3,000円", "9,100円", "9,000円"],
        correctAnswerIndex: 3,
        explanation: "市場で見込む売価から目標利益を差し引く。12,000×（1−0.25）＝9,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-087",
        question: "製品の目標売価は12,000円、目標利益率は売価の25％。現状の成行原価は10,200円。設計変更で材料費を700円、加工費を300円削減できる。\n設計変更前に必要な原価低減額はいくらか。",
        choices: ["3,000円", "1,000円", "1,700円", "1,200円"],
        correctAnswerIndex: 3,
        explanation: "成行原価と許容原価を比較する。10,200−9,000＝1,200円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-088",
        question: "製品の目標売価は12,000円、目標利益率は売価の25％。現状の成行原価は10,200円。設計変更で材料費を700円、加工費を300円削減できる。\n設計変更後も不足する原価低減額はいくらか。",
        choices: ["200円", "230円", "150円", "220円"],
        correctAnswerIndex: 0,
        explanation: "削減策を織り込んだ原価から許容原価を引く。10,200−700−300−9,000＝200円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-089",
        question: "ある製品の実際販売量は1,200個、予算は1,000個。予算単価2,000円、実際単価1,900円、予算単位変動費1,200円、実際単位変動費1,150円。\n販売価格差異の不利額はいくらか。",
        choices: ["160,000円", "170,000円", "120,000円", "150,000円"],
        correctAnswerIndex: 2,
        explanation: "単価の下落を実際数量で測る。（2,000−1,900）×1,200＝120,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-090",
        question: "ある製品の実際販売量は1,200個、予算は1,000個。予算単価2,000円、実際単価1,900円、予算単位変動費1,200円、実際単位変動費1,150円。\n予算単位貢献利益で測る販売数量差異の有利額はいくらか。",
        choices: ["170,000円", "160,000円", "150,000円", "100,000円"],
        correctAnswerIndex: 1,
        explanation: "予算を上回った数量に予算単位貢献利益を掛ける。（1,200−1,000）×（2,000−1,200）＝160,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-091",
        question: "ある製品の実際販売量は1,200個、予算は1,000個。予算単価2,000円、実際単価1,900円、予算単位変動費1,200円、実際単位変動費1,150円。\n単位変動費の低下による有利額はいくらか。",
        choices: ["62,000円", "58,000円", "160,000円", "60,000円"],
        correctAnswerIndex: 3,
        explanation: "実際販売量を基準に単位当たりの節約額を集計する。（1,200−1,150）×1,200＝60,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-092",
        question: "ある製品の実際販売量は1,200個、予算は1,000個。予算単価2,000円、実際単価1,900円、予算単位変動費1,200円、実際単位変動費1,150円。\n実際貢献利益が予算貢献利益を上回る額はいくらか。",
        choices: ["100,000円", "90,000円", "80,000円", "120,000円"],
        correctAnswerIndex: 0,
        explanation: "実際と予算の貢献利益を直接比較する。1,200×（1,900−1,150）−1,000×（2,000−1,200）＝100,000円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-093",
        question: "材料の年間需要は12,000個、1回の発注費は3,000円、1個の年間保管費は200円。毎回600個ずつ発注し、需要は一定で安全在庫と品切れはない。補充は一括で行う。\n年間発注費合計はいくらか。",
        choices: ["60,000円", "62,000円", "65,000円", "120,000円"],
        correctAnswerIndex: 0,
        explanation: "年間需要を発注量で割って発注回数を求める。12,000÷600×3,000＝60,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-094",
        question: "材料の年間需要は12,000個、1回の発注費は3,000円、1個の年間保管費は200円。毎回600個ずつ発注し、需要は一定で安全在庫と品切れはない。補充は一括で行う。\n年間保管費合計はいくらか。",
        choices: ["60,000円", "62,000円", "63,000円", "150,000円"],
        correctAnswerIndex: 0,
        explanation: "在庫は600個からゼロまで均等に減るので平均は300個。600÷2×200＝60,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-095",
        question: "材料の年間需要は12,000個、1回の発注費は3,000円、1個の年間保管費は200円。毎回600個ずつ発注し、需要は一定で安全在庫と品切れはない。補充は一括で行う。\n年間の発注費と保管費の合計はいくらか。",
        choices: ["60,000円", "70,000円", "120,000円", "140,000円"],
        correctAnswerIndex: 2,
        explanation: "発注回数に比例する費用と平均在庫に比例する費用を合算する。12,000÷600×3,000＋600÷2×200＝120,000円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-096",
        question: "材料の年間需要は12,000個、1回の発注費は3,000円、1個の年間保管費は200円。毎回600個ずつ発注し、需要は一定で安全在庫と品切れはない。補充は一括で行う。\n発注量を1,200個に変更した場合の年間発注費と保管費の合計はいくらか。",
        choices: ["100,000円", "120,000円", "150,000円", "200,000円"],
        correctAnswerIndex: 2,
        explanation: "発注回数は半分、平均在庫は2倍になる。12,000÷1,200×3,000＋1,200÷2×200＝150,000円。",
        sourceQuizLevel: "grade1Cost"
    ),

    QuizQuestion(
        id: "boki-g1-cost-097",
        question: "ある工場の月間費用は、最高操業月が1,500時間で450万円、最低操業月が900時間で330万円。高低点法で固定費と変動費に分解する。\n最高操業月の変動費合計はいくらか。",
        choices: ["150万円", "250万円", "300万円", "280万円"],
        correctAnswerIndex: 2,
        explanation: "費用差を時間差で割り、1時間当たりの変動費を求めてから掛ける。1,500×（450−330）÷（1,500−900）＝300万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-098",
        question: "ある工場の月間費用は、最高操業月が1,500時間で450万円、最低操業月が900時間で330万円。高低点法で固定費と変動費に分解する。\n毎月の固定費はいくらか。",
        choices: ["150万円", "140万円", "370万円", "180万円"],
        correctAnswerIndex: 0,
        explanation: "最高操業月の総費用から同月の変動費を引く。450−1,500×0.2＝150万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-099",
        question: "ある工場の月間費用は、最高操業月が1,500時間で450万円、最低操業月が900時間で330万円。高低点法で固定費と変動費に分解する。\n1,100時間操業する月の予測総費用はいくらか。",
        choices: ["370万円", "300万円", "350万円", "320万円"],
        correctAnswerIndex: 0,
        explanation: "固定費に予測操業時間に比例する変動費を加える。150＋1,100×0.2＝370万円。",
        sourceQuizLevel: "grade1Cost"
    ),
    QuizQuestion(
        id: "boki-g1-cost-100",
        question: "ある工場の月間費用は、最高操業月が1,500時間で450万円、最低操業月が900時間で330万円。高低点法で固定費と変動費に分解する。\n操業時間が1,000時間から1,400時間に増えた場合の費用増加額はいくらか。",
        choices: ["79万円", "80万円", "81万円", "150万円"],
        correctAnswerIndex: 1,
        explanation: "関連範囲内では固定費は一定なので、増加した時間分の変動費だけを計算する。（1,400−1,000）×0.2＝80万円。",
        sourceQuizLevel: "grade1Cost"
    ),
]
