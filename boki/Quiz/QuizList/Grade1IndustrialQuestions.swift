import Foundation

let grade1IndustrialQuestions: [QuizQuestion] = [
    QuizQuestion(
        id: "boki-g1-industrial-001",
        question: "補助部門Aの自己部門費は80万円、Bは90万円。Aの用役の20％をBに、Bの用役の10％をAに提供した。相互配賦法の連立方程式法でAの配賦前総額を求める式はどれか。",
        choices: ["A＝80＋0.2×（90＋0.1A）", "A＝80＋0.1×（90＋0.2A）", "A＝80−0.1×（90＋0.2A）", "A＝80＋0.1×90"],
        correctAnswerIndex: 1,
        explanation: "AはB総額の10％を受け取る。Bの総額は90万円にA総額の20％を足すので、これをAの式に代入する。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-002",
        question: "補助部門費120万円を直接配賦法で配る。用役の提供比率は製造部門Xに50％、Yに30％、他の補助部門に20％。Xへの配賦額はいくらか。",
        choices: ["60万円", "75万円", "72万円", "90万円"],
        correctAnswerIndex: 1,
        explanation: "製造部門向けの比率だけで割り直す。120×50÷（50＋30）＝75万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-003",
        question: "階梯式配賦法で動力部門から修繕部門へ18万円を配賦した。修繕部門の自己部門費は72万円。次に製造部門甲と乙に3対2で全額を配る。甲への配賦額はいくらか。",
        choices: ["43.2万円", "36万円", "54万円", "60万円"],
        correctAnswerIndex: 2,
        explanation: "受け取った18万円を加えて90万円とし、甲に90×3÷5＝54万円を配賦する。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-004",
        question: "補助部門費を複数基準配賦法で計算する。固定費予算60万円のうち甲の能力比は40％。変動費率は1時間300円、甲の実際利用は500時間。甲への配賦額はいくらか。",
        choices: ["39万円", "24万円", "15万円", "45万円"],
        correctAnswerIndex: 0,
        explanation: "固定費60×40％＝24万円に変動費300円×500時間＝15万円を加える。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-005",
        question: "工程別総合原価計算で、前工程費は当工程の始点で全額投入される。月末仕掛品300個の加工進捗度が40％なら、月末の前工程費の完成品換算量は何個か。",
        choices: ["120個", "180個", "750個", "300個"],
        correctAnswerIndex: 3,
        explanation: "前工程費は当工程に入った時点で全額を負担するため、加工進捗度を掛けずに300個とする。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-006",
        question: "先入先出法で月初仕掛品200個の加工進捗度は60％。完成品900個、月末仕掛品100個の加工進捗度は30％。仕損がない場合、当月の加工換算量は何個か。",
        choices: ["930個", "830個", "780個", "810個"],
        correctAnswerIndex: 3,
        explanation: "月初分の残り80個、当月着手・完成分700個、月末分30個を合計する。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-007",
        question: "平均法で月初仕掛品の加工費は12万円、当月加工費は78万円。完成品800個、月末仕掛品200個の加工進捗度は50％。減損がなければ月末仕掛品の加工費はいくらか。",
        choices: ["9万円", "18万円", "10万円", "20万円"],
        correctAnswerIndex: 2,
        explanation: "加工換算量は800＋100＝900個。90万円のうち100個分の10万円が月末仕掛品に残る。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-008",
        question: "材料を始点で投入し、終点で正常仕損が発生する。月末仕掛品の進捗度は70％。度外視法で正常仕損費を負担するのはどれか。",
        choices: ["完成品のみ", "月末仕掛品のみ", "完成品と月末仕掛品の両方", "翌月の投入品のみ"],
        correctAnswerIndex: 0,
        explanation: "月末仕掛品は仕損発生点に達していない。終点を通過した完成品だけが正常仕損費を負担する。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-009",
        question: "正常仕損品50個の評価額は1個120円。仕損品の評価額を材料費から控除する場合、控除額はいくらか。",
        choices: ["2,400円", "6,000円", "5,000円", "12,000円"],
        correctAnswerIndex: 1,
        explanation: "回収できる価値は50個×120円＝6,000円。その分を良品に負担させる材料費から除く。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-010",
        question: "連産品AとBの分離点での販売価値はそれぞれ300万円、200万円。結合原価350万円を分離点販売価値法で配分するとAの負担額はいくらか。",
        choices: ["140万円", "210万円", "175万円", "250万円"],
        correctAnswerIndex: 1,
        explanation: "販売価値の合計500万円に対するAの割合は60％。350×60％＝210万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-011",
        question: "連産品Xの最終売価総額は480万円、追加加工費は120万円。Yは売価総額300万円、追加加工費60万円。見積正常市価により結合原価450万円を配るとYの負担額はいくらか。",
        choices: ["180万円", "270万円", "150万円", "225万円"],
        correctAnswerIndex: 0,
        explanation: "分離点での見積価値はXが360万円、Yが240万円。450×240÷600＝180万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-012",
        question: "等級別総合原価計算で上級品400個の等価係数は1.5、普通品600個は1。完成品総合原価が96万円のとき、上級品1個の原価はいくらか。",
        choices: ["1,200円", "800円", "960円", "1,440円"],
        correctAnswerIndex: 0,
        explanation: "積数は上級品600、普通品600。上級品の配分額48万円を実際の400個で割る。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-013",
        question: "副産物を売価総額15万円で販売できる。追加加工費4万円、販売費2万円、通常の利益相当額1万円を差し引く場合、主産物の原価から控除する額はいくらか。",
        choices: ["9万円", "11万円", "8万円", "15万円"],
        correctAnswerIndex: 2,
        explanation: "副産物の評価額は15−4−2−1＝8万円。これを主産物の製造原価から差し引く。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-014",
        question: "材料AとBの標準配合比は6対4。実際の総投入量が1,100kgなら、配合差異の計算に使う標準配合でのAの数量はいくらか。",
        choices: ["440kg", "600kg", "720kg", "660kg"],
        correctAnswerIndex: 3,
        explanation: "実際の総投入量を標準比率で配り直す。1,100×60％＝660kg。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-015",
        question: "標準配合での材料Aは660kg、Bは440kg。実際はAが700kg、Bが400kg。標準単価はAが300円、Bが200円。配合差異の合計はどれか。",
        choices: ["4,000円の有利差異", "12,000円の不利差異", "4,000円の不利差異", "8,000円の有利差異"],
        correctAnswerIndex: 2,
        explanation: "高いAを40kg余分に使い、安いBを40kg節約した。差額100円×40kg＝4,000円だけ原価が増える。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-016",
        question: "実際産出量に対する標準投入量は960kg、実際投入量は1,000kg。標準配合の平均単価は250円。材料歩留差異はどれか。",
        choices: ["10,000円の有利差異", "9,600円の不利差異", "40,000円の不利差異", "10,000円の不利差異"],
        correctAnswerIndex: 3,
        explanation: "同じ産出量に標準より40kg多く使った。40×250＝10,000円の不利差異となる。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-017",
        question: "製造間接費の変動費率は1時間400円、固定費率は600円。標準作業時間800時間、実際作業時間850時間。変動費だけで求める能率差異はどれか。",
        choices: ["2万円の不利差異", "2万円の有利差異", "3万円の不利差異", "5万円の不利差異"],
        correctAnswerIndex: 0,
        explanation: "実際時間が標準を50時間超えた。変動費率だけを使うため、50×400＝20,000円の不利差異。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-018",
        question: "基準操業度は月2,000時間、固定製造間接費予算は120万円。実際操業度1,800時間と基準操業度の差に基づく操業度差異はどれか。",
        choices: ["12万円の有利差異", "20万円の不利差異", "10万円の有利差異", "12万円の不利差異"],
        correctAnswerIndex: 3,
        explanation: "固定費率は120万円÷2,000＝600円。操業不足200時間分の12万円が未配賦になる。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-019",
        question: "標準原価計算のパーシャル・プランでは、仕掛品勘定の借方と貸方にそれぞれどの原価を記入するか。",
        choices: ["借方も貸方も標準原価", "借方は標準原価、貸方は実際原価", "借方は実際原価、貸方は標準原価", "借方も貸方も実際原価"],
        correctAnswerIndex: 2,
        explanation: "投入を実際原価、完成品への振替などを標準原価で記録するため、仕掛品勘定で差異を把握できる。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-020",
        question: "全部原価計算で期首製品に含まれる固定製造間接費は12万円、期末製品には19万円ある。仕掛品がなく他に差がないとき、全部原価計算の営業利益は直接原価計算よりどうなるか。",
        choices: ["7万円少ない", "7万円多い", "19万円多い", "31万円少ない"],
        correctAnswerIndex: 1,
        explanation: "固定費の繰延額が19−12＝7万円増えた。全部原価計算ではその分だけ当期の費用が少なくなる。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-021",
        question: "動力部門の部門個別費は83万円、修繕部門は60万円。動力の25％を修繕に、修繕の20％を動力に提供し、残りは製造部門に提供する。連立方程式法を用いる。\n動力部門の部門費総額はいくらか。",
        choices: ["68万円", "100万円", "110万円", "120万円"],
        correctAnswerIndex: 1,
        explanation: "動力をX、修繕をYとすると、X＝83＋0.2Y、Y＝60＋0.25X。代入して0.95X＝95となる。95÷0.95＝100万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-022",
        question: "動力部門の部門個別費は83万円、修繕部門は60万円。動力の25％を修繕に、修繕の20％を動力に提供し、残りは製造部門に提供する。連立方程式法を用いる。\n修繕部門の部門費総額はいくらか。",
        choices: ["85万円", "88万円", "80万円", "68万円"],
        correctAnswerIndex: 0,
        explanation: "修繕の部門個別費に動力の部門費総額の25％を加える。60＋100×0.25＝85万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-023",
        question: "動力部門の部門個別費は83万円、修繕部門は60万円。動力の25％を修繕に、修繕の20％を動力に提供し、残りは製造部門に提供する。連立方程式法を用いる。\n製造部門に配賦する動力部門費はいくらか。",
        choices: ["74万円", "75万円", "77万円", "100万円"],
        correctAnswerIndex: 1,
        explanation: "動力の部門費総額のうち修繕部門に対する25％を除く。100×0.75＝75万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-024",
        question: "動力部門の部門個別費は83万円、修繕部門は60万円。動力の25％を修繕に、修繕の20％を動力に提供し、残りは製造部門に提供する。連立方程式法を用いる。\n製造部門に配賦する修繕部門費はいくらか。",
        choices: ["63万円", "68万円", "70万円", "75万円"],
        correctAnswerIndex: 1,
        explanation: "修繕の部門費総額から動力部門への提供分を除く。85×0.8＝68万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-025",
        question: "修繕部門の固定費予算は月160万円。製造部門AとBの用役消費能力比は5対3。変動費率は1時間2,000円、当月の実際利用はAが240時間、Bが160時間。複数基準配賦法を使う。\nAへの固定費配賦額はいくらか。",
        choices: ["100万円", "148万円", "80万円", "130万円"],
        correctAnswerIndex: 0,
        explanation: "固定費は実際利用時間ではなく消費能力比で配る。160×5÷8＝100万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-026",
        question: "修繕部門の固定費予算は月160万円。製造部門AとBの用役消費能力比は5対3。変動費率は1時間2,000円、当月の実際利用はAが240時間、Bが160時間。複数基準配賦法を使う。\nBへの変動費配賦額はいくらか。",
        choices: ["27万円", "30万円", "32万円", "92万円"],
        correctAnswerIndex: 2,
        explanation: "変動費率にBの実際利用時間を掛ける。2,000×160÷10,000＝32万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-027",
        question: "修繕部門の固定費予算は月160万円。製造部門AとBの用役消費能力比は5対3。変動費率は1時間2,000円、当月の実際利用はAが240時間、Bが160時間。複数基準配賦法を使う。\nAへの配賦額合計はいくらか。",
        choices: ["168万円", "148万円", "92万円", "138万円"],
        correctAnswerIndex: 1,
        explanation: "固定費配賦額に実際利用に応じた変動費を加える。100＋2,000×240÷10,000＝148万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-028",
        question: "修繕部門の固定費予算は月160万円。製造部門AとBの用役消費能力比は5対3。変動費率は1時間2,000円、当月の実際利用はAが240時間、Bが160時間。複数基準配賦法を使う。\nBへの配賦額合計はいくらか。",
        choices: ["32万円", "92万円", "93万円", "95万円"],
        correctAnswerIndex: 1,
        explanation: "能力に応じた固定費60万円と変動費を足す。160×3÷8＋32＝92万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-029",
        question: "階梯式配賦法で、先に給水部門費90万円を動力・製造甲・製造乙に2対4対3で配る。動力部門の部門個別費は130万円。次に動力部門費を製造甲・乙へ3対2で全額配る。\n給水から動力への配賦額はいくらか。",
        choices: ["25万円", "18万円", "23万円", "20万円"],
        correctAnswerIndex: 3,
        explanation: "最初の段階では後順位の補助部門も配賦先になる。90×2÷9＝20万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-030",
        question: "階梯式配賦法で、先に給水部門費90万円を動力・製造甲・製造乙に2対4対3で配る。動力部門の部門個別費は130万円。次に動力部門費を製造甲・乙へ3対2で全額配る。\n動力部門の配賦対象額はいくらか。",
        choices: ["140万円", "130万円", "150万円", "100万円"],
        correctAnswerIndex: 2,
        explanation: "部門個別費に先順位部門から受けた用役費を加える。130＋90×2÷9＝150万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-031",
        question: "階梯式配賦法で、先に給水部門費90万円を動力・製造甲・製造乙に2対4対3で配る。動力部門の部門個別費は130万円。次に動力部門費を製造甲・乙へ3対2で全額配る。\n製造甲が負担する補助部門費の合計はいくらか。",
        choices: ["80万円", "90万円", "130万円", "140万円"],
        correctAnswerIndex: 2,
        explanation: "給水から直接受ける額と動力からの額を足す。90×4÷9＋150×3÷5＝130万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-032",
        question: "階梯式配賦法で、先に給水部門費90万円を動力・製造甲・製造乙に2対4対3で配る。動力部門の部門個別費は130万円。次に動力部門費を製造甲・乙へ3対2で全額配る。\n製造乙が負担する補助部門費の合計はいくらか。",
        choices: ["93万円", "130万円", "90万円", "91万円"],
        correctAnswerIndex: 2,
        explanation: "第1段階と第2段階で受けた配賦額を合計する。90×3÷9＋150×2÷5＝90万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-033",
        question: "製造指図書別に部門別予定配賦を行う。切削部門は機械1時間につき3,000円、組立部門は直接作業1時間につき2,000円。指図書Aは切削120時間、組立80時間。直接材料費45万円、直接労務費32万円。\n切削部門からの予定配賦額はいくらか。",
        choices: ["16万円", "36万円", "39万円", "41万円"],
        correctAnswerIndex: 1,
        explanation: "機械時間を基準に予定配賦率を適用する。3,000×120÷10,000＝36万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-034",
        question: "製造指図書別に部門別予定配賦を行う。切削部門は機械1時間につき3,000円、組立部門は直接作業1時間につき2,000円。指図書Aは切削120時間、組立80時間。直接材料費45万円、直接労務費32万円。\n組立部門からの予定配賦額はいくらか。",
        choices: ["17万円", "36万円", "16万円", "14万円"],
        correctAnswerIndex: 2,
        explanation: "組立部門は直接作業時間を配賦基準にする。2,000×80÷10,000＝16万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-035",
        question: "製造指図書別に部門別予定配賦を行う。切削部門は機械1時間につき3,000円、組立部門は直接作業1時間につき2,000円。指図書Aは切削120時間、組立80時間。直接材料費45万円、直接労務費32万円。\n指図書Aに集計する加工費はいくらか。",
        choices: ["129万円", "83万円", "84万円", "89万円"],
        correctAnswerIndex: 2,
        explanation: "直接労務費と両部門の製造間接費を足す。32＋36＋16＝84万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-036",
        question: "製造指図書別に部門別予定配賦を行う。切削部門は機械1時間につき3,000円、組立部門は直接作業1時間につき2,000円。指図書Aは切削120時間、組立80時間。直接材料費45万円、直接労務費32万円。\n指図書Aの製造原価はいくらか。",
        choices: ["84万円", "129万円", "149万円", "179万円"],
        correctAnswerIndex: 1,
        explanation: "直接材料費、直接労務費、各部門の配賦額を合計する。45＋32＋36＋16＝129万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-037",
        question: "個別原価計算で製造指図書甲の一部に正常仕損が生じた。補修指図書に材料費9万円、労務費6万円と労務費の50％の間接費を集計。回収価値2万円を控除し甲に直接賦課する。甲の補修前原価は120万円。\n補修の製造間接費はいくらか。",
        choices: ["3万円", "1万円", "6万円", "8万円"],
        correctAnswerIndex: 0,
        explanation: "補修作業分の労務費に配賦率を掛ける。6×0.5＝3万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-038",
        question: "個別原価計算で製造指図書甲の一部に正常仕損が生じた。補修指図書に材料費9万円、労務費6万円と労務費の50％の間接費を集計。回収価値2万円を控除し甲に直接賦課する。甲の補修前原価は120万円。\n回収価値控除前の補修原価はいくらか。",
        choices: ["18万円", "13万円", "19万円", "16万円"],
        correctAnswerIndex: 0,
        explanation: "補修指図書に集計した3費目を合計する。9＋6＋3＝18万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-039",
        question: "個別原価計算で製造指図書甲の一部に正常仕損が生じた。補修指図書に材料費9万円、労務費6万円と労務費の50％の間接費を集計。回収価値2万円を控除し甲に直接賦課する。甲の補修前原価は120万円。\n甲に直接賦課する仕損費はいくらか。",
        choices: ["17万円", "11万円", "18万円", "16万円"],
        correctAnswerIndex: 3,
        explanation: "補修に要した原価から回収できる価値を控除する。18−2＝16万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-040",
        question: "個別原価計算で製造指図書甲の一部に正常仕損が生じた。補修指図書に材料費9万円、労務費6万円と労務費の50％の間接費を集計。回収価値2万円を控除し甲に直接賦課する。甲の補修前原価は120万円。\n甲の最終製造原価はいくらか。",
        choices: ["126万円", "136万円", "156万円", "186万円"],
        correctAnswerIndex: 1,
        explanation: "補修前の原価に正味の仕損費を加える。120＋18−2＝136万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-041",
        question: "第2工程で平均法を採用。月初仕掛品の前工程費20万円、加工費10万円。当月の前工程費180万円、加工費80万円。完成800個、月末200個、月末加工進捗度50％。減損なし。\n月末仕掛品に配分する前工程費はいくらか。",
        choices: ["43万円", "45万円", "40万円", "39万円"],
        correctAnswerIndex: 2,
        explanation: "前工程費は加工進捗度にかかわらず実際数量で配分する。200×200÷1,000＝40万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-042",
        question: "第2工程で平均法を採用。月初仕掛品の前工程費20万円、加工費10万円。当月の前工程費180万円、加工費80万円。完成800個、月末200個、月末加工進捗度50％。減損なし。\n月末仕掛品に配分する加工費はいくらか。",
        choices: ["5万円", "10万円", "9万円", "11万円"],
        correctAnswerIndex: 1,
        explanation: "月末の加工換算量は100個。加工費全額を換算量で配分する。90×100÷900＝10万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-043",
        question: "第2工程で平均法を採用。月初仕掛品の前工程費20万円、加工費10万円。当月の前工程費180万円、加工費80万円。完成800個、月末200個、月末加工進捗度50％。減損なし。\n完成品に配分する前工程費はいくらか。",
        choices: ["160万円", "190万円", "110万円", "240万円"],
        correctAnswerIndex: 0,
        explanation: "月初と当月の前工程費合計に完成品の数量比を掛ける。200×800÷1,000＝160万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-044",
        question: "第2工程で平均法を採用。月初仕掛品の前工程費20万円、加工費10万円。当月の前工程費180万円、加工費80万円。完成800個、月末200個、月末加工進捗度50％。減損なし。\n当工程の完成品総合原価はいくらか。",
        choices: ["240万円", "290万円", "160万円", "260万円"],
        correctAnswerIndex: 0,
        explanation: "完成品の前工程費に加工換算量800個分の加工費を加える。160＋90×800÷900＝240万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-045",
        question: "先入先出法を採用。月初仕掛品300個の加工進捗度は40％。当月着手1,200個、完成1,100個、月末400個の進捗度は25％。材料は始点投入で仕損なし。\n月初仕掛品を仕上げる当月加工換算量は何個か。",
        choices: ["100個", "180個", "190個", "230個"],
        correctAnswerIndex: 1,
        explanation: "月初時点で未加工だった60％だけが当月作業になる。300×0.6＝180個。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-046",
        question: "先入先出法を採用。月初仕掛品300個の加工進捗度は40％。当月着手1,200個、完成1,100個、月末400個の進捗度は25％。材料は始点投入で仕損なし。\n当月に着手し当月中に完成した数量は何個か。",
        choices: ["830個", "1,080個", "850個", "800個"],
        correctAnswerIndex: 3,
        explanation: "完成品から先に完成させた月初仕掛品を除く。1,100−300＝800個。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-047",
        question: "先入先出法を採用。月初仕掛品300個の加工進捗度は40％。当月着手1,200個、完成1,100個、月末400個の進捗度は25％。材料は始点投入で仕損なし。\n月末仕掛品の当月加工換算量は何個か。",
        choices: ["50個", "110個", "180個", "100個"],
        correctAnswerIndex: 3,
        explanation: "月末数量に加工進捗度を掛ける。400×0.25＝100個。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-048",
        question: "先入先出法を採用。月初仕掛品300個の加工進捗度は40％。当月着手1,200個、完成1,100個、月末400個の進捗度は25％。材料は始点投入で仕損なし。\n当月の加工費配分に使う換算量合計は何個か。",
        choices: ["800個", "1,380個", "1,080個", "1,280個"],
        correctAnswerIndex: 2,
        explanation: "月初残作業、当月着手完成、月末加工分の3つを合計する。180＋800＋100＝1,080個。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-049",
        question: "総合原価計算で材料を始点に一括投入した。月初仕掛品なし、当月投入1,200個、完成900個、月末200個、終点で正常仕損100個。月末加工進捗度50％。材料費120万円、加工費110万円。仕損品評価額はゼロで非度外視法を使う。\n正常仕損品に集計する材料費はいくらか。",
        choices: ["9万円", "10万円", "15万円", "30万円"],
        correctAnswerIndex: 1,
        explanation: "材料は始点投入なので仕損品も1個分を負担する。120×100÷1,200＝10万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-050",
        question: "総合原価計算で材料を始点に一括投入した。月初仕掛品なし、当月投入1,200個、完成900個、月末200個、終点で正常仕損100個。月末加工進捗度50％。材料費120万円、加工費110万円。仕損品評価額はゼロで非度外視法を使う。\n正常仕損品に集計する加工費はいくらか。",
        choices: ["30万円", "9万円", "11万円", "10万円"],
        correctAnswerIndex: 3,
        explanation: "終点の仕損は加工進捗度100％。総加工換算量は1,100個。110×100÷1,100＝10万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-051",
        question: "総合原価計算で材料を始点に一括投入した。月初仕掛品なし、当月投入1,200個、完成900個、月末200個、終点で正常仕損100個。月末加工進捗度50％。材料費120万円、加工費110万円。仕損品評価額はゼロで非度外視法を使う。\n正常仕損費を負担しない月末仕掛品の原価はいくらか。",
        choices: ["25万円", "28万円", "30万円", "10万円"],
        correctAnswerIndex: 2,
        explanation: "月末品は仕損発生点に達しておらず、材料200個分と加工100個分を負担する。120×200÷1,200＋110×100÷1,100＝30万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-052",
        question: "総合原価計算で材料を始点に一括投入した。月初仕掛品なし、当月投入1,200個、完成900個、月末200個、終点で正常仕損100個。月末加工進捗度50％。材料費120万円、加工費110万円。仕損品評価額はゼロで非度外視法を使う。\n正常仕損費を負担した後の完成品原価はいくらか。",
        choices: ["190万円", "200万円", "230万円", "250万円"],
        correctAnswerIndex: 1,
        explanation: "終点仕損の費用は完成品だけが負担する。総原価から月末分を引く。230−30＝200万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-053",
        question: "工程の始点で材料A、進捗度60％の地点で材料Bを投入。月初仕掛品はなく完成800個、月末200個の加工進捗度40％、減損なし。材料Aは50万円、Bは40万円、加工費は88万円。\n月末品に配分する材料Aの金額はいくらか。",
        choices: ["10万円", "13万円", "12万円", "8万円"],
        correctAnswerIndex: 0,
        explanation: "始点投入のAは月末品にも全量投入済み。50×200÷1,000＝10万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-054",
        question: "工程の始点で材料A、進捗度60％の地点で材料Bを投入。月初仕掛品はなく完成800個、月末200個の加工進捗度40％、減損なし。材料Aは50万円、Bは40万円、加工費は88万円。\n完成品に配分する材料Bの金額はいくらか。",
        choices: ["40万円", "45万円", "39万円", "41万円"],
        correctAnswerIndex: 0,
        explanation: "月末品はBの投入点に達しておらず、Bは全額を完成品に配分する。答えは40万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-055",
        question: "工程の始点で材料A、進捗度60％の地点で材料Bを投入。月初仕掛品はなく完成800個、月末200個の加工進捗度40％、減損なし。材料Aは50万円、Bは40万円、加工費は88万円。\n月末品に配分する加工費はいくらか。",
        choices: ["6万円", "7万円", "8万円", "10万円"],
        correctAnswerIndex: 2,
        explanation: "月末の加工換算量は200個の40％、総加工換算量は880個。88×80÷880＝8万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-056",
        question: "工程の始点で材料A、進捗度60％の地点で材料Bを投入。月初仕掛品はなく完成800個、月末200個の加工進捗度40％、減損なし。材料Aは50万円、Bは40万円、加工費は88万円。\n完成品の総合原価はいくらか。",
        choices: ["160万円", "110万円", "140万円", "170万円"],
        correctAnswerIndex: 0,
        explanation: "材料Aと加工費の月末分を総費用から差し引く。Bは全額が完成品分。50＋40＋88−10−8＝160万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-057",
        question: "等級別総合原価計算で、特級品200個の等価係数は2、上級品400個は1.5、普通品500個は1。完成品総合原価は300万円。\n特級品への原価配分額はいくらか。",
        choices: ["100万円", "82万円", "79万円", "80万円"],
        correctAnswerIndex: 3,
        explanation: "特級品の積数は400、全等級の積数合計は1,500。300×400÷1,500＝80万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-058",
        question: "等級別総合原価計算で、特級品200個の等価係数は2、上級品400個は1.5、普通品500個は1。完成品総合原価は300万円。\n上級品への原価配分額はいくらか。",
        choices: ["130万円", "100万円", "140万円", "120万円"],
        correctAnswerIndex: 3,
        explanation: "上級品の積数は400×1.5＝600。300×600÷1,500＝120万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-059",
        question: "等級別総合原価計算で、特級品200個の等価係数は2、上級品400個は1.5、普通品500個は1。完成品総合原価は300万円。\n普通品への原価配分額はいくらか。",
        choices: ["100万円", "50万円", "150万円", "120万円"],
        correctAnswerIndex: 0,
        explanation: "普通品は等価係数が1なので、積数は500。300×500÷1,500＝100万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-060",
        question: "等級別総合原価計算で、特級品200個の等価係数は2、上級品400個は1.5、普通品500個は1。完成品総合原価は300万円。\n特級品と普通品の配分額の差の絶対値はいくらか。",
        choices: ["20万円", "19万円", "22万円", "21万円"],
        correctAnswerIndex: 0,
        explanation: "積数の差100に積数1単位当たりの原価を掛ける。300×（500−400）÷1,500＝20万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-061",
        question: "連産品甲と乙の結合原価は560万円。甲の最終販売価値600万円、追加加工費120万円。乙の最終販売価値400万円、追加加工費80万円。分離点の見積販売価値で配分する。\n分離点での甲の見積販売価値はいくらか。",
        choices: ["480万円", "530万円", "500万円", "224万円"],
        correctAnswerIndex: 0,
        explanation: "最終的な販売価値から分離後の追加加工費を引き戻す。600−120＝480万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-062",
        question: "連産品甲と乙の結合原価は560万円。甲の最終販売価値600万円、追加加工費120万円。乙の最終販売価値400万円、追加加工費80万円。分離点の見積販売価値で配分する。\n乙に配分する結合原価はいくらか。",
        choices: ["224万円", "254万円", "174万円", "96万円"],
        correctAnswerIndex: 0,
        explanation: "乙の見積販売価値320万円を両製品の合計800万円で割って配分する。560×320÷800＝224万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-063",
        question: "連産品甲と乙の結合原価は560万円。甲の最終販売価値600万円、追加加工費120万円。乙の最終販売価値400万円、追加加工費80万円。分離点の見積販売価値で配分する。\n甲の追加加工後の製造原価はいくらか。",
        choices: ["456万円", "480万円", "446万円", "476万円"],
        correctAnswerIndex: 0,
        explanation: "結合原価の配分額に分離後の加工費を加える。560×480÷800＋120＝456万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-064",
        question: "連産品甲と乙の結合原価は560万円。甲の最終販売価値600万円、追加加工費120万円。乙の最終販売価値400万円、追加加工費80万円。分離点の見積販売価値で配分する。\n乙を全量売却したときの売上総利益はいくらか。",
        choices: ["96万円", "224万円", "101万円", "95万円"],
        correctAnswerIndex: 0,
        explanation: "最終売上から結合原価配分額と追加加工費を控除する。400−224−80＝96万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-065",
        question: "製品1個に材料3kg、標準単価1kg当たり500円。実際生産量800個に対し、材料2,500kgを1kg当たり520円で消費した。価格差異を消費時に把握する。\n実際生産量に対する標準材料費はいくらか。",
        choices: ["700,000円", "1,100,000円", "1,200,000円", "1,400,000円"],
        correctAnswerIndex: 2,
        explanation: "標準消費量に標準単価を掛ける。800×3×500＝1,200,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-066",
        question: "製品1個に材料3kg、標準単価1kg当たり500円。実際生産量800個に対し、材料2,500kgを1kg当たり520円で消費した。価格差異を消費時に把握する。\n材料価格差異の不利額はいくらか。",
        choices: ["51,000円", "100,000円", "52,000円", "50,000円"],
        correctAnswerIndex: 3,
        explanation: "実際消費量を使って単価の上昇分を計算する。（520−500）×2,500＝50,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-067",
        question: "製品1個に材料3kg、標準単価1kg当たり500円。実際生産量800個に対し、材料2,500kgを1kg当たり520円で消費した。価格差異を消費時に把握する。\n材料数量差異の不利額はいくらか。",
        choices: ["51,000円", "55,000円", "100,000円", "50,000円"],
        correctAnswerIndex: 3,
        explanation: "標準消費量を超えた分を標準単価で評価する。（2,500−800×3）×500＝50,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-068",
        question: "製品1個に材料3kg、標準単価1kg当たり500円。実際生産量800個に対し、材料2,500kgを1kg当たり520円で消費した。価格差異を消費時に把握する。\n材料費総差異の不利額はいくらか。",
        choices: ["100,000円", "50,000円", "120,000円", "80,000円"],
        correctAnswerIndex: 0,
        explanation: "実際材料費から実際生産量に対する標準材料費を引く。2,500×520−800×3×500＝100,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-069",
        question: "製品1個の標準作業時間は2時間、標準賃率は1時間1,600円。生産量300個に対し実際作業時間は570時間、実際賃率は1,700円。\n実際生産量に対する標準直接労務費はいくらか。",
        choices: ["910,000円", "980,000円", "1,010,000円", "960,000円"],
        correctAnswerIndex: 3,
        explanation: "標準時間600時間を標準賃率で評価する。300×2×1,600＝960,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-070",
        question: "製品1個の標準作業時間は2時間、標準賃率は1時間1,600円。生産量300個に対し実際作業時間は570時間、実際賃率は1,700円。\n賃率差異の不利額はいくらか。",
        choices: ["48,000円", "56,000円", "57,000円", "59,000円"],
        correctAnswerIndex: 2,
        explanation: "実際作業時間に賃率の上昇分を掛ける。（1,700−1,600）×570＝57,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-071",
        question: "製品1個の標準作業時間は2時間、標準賃率は1時間1,600円。生産量300個に対し実際作業時間は570時間、実際賃率は1,700円。\n作業時間差異の有利額はいくらか。",
        choices: ["48,000円", "50,000円", "51,000円", "57,000円"],
        correctAnswerIndex: 0,
        explanation: "短縮した作業時間を標準賃率で評価する。（600−570）×1,600＝48,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-072",
        question: "製品1個の標準作業時間は2時間、標準賃率は1時間1,600円。生産量300個に対し実際作業時間は570時間、実際賃率は1,700円。\n直接労務費総差異の不利額はいくらか。",
        choices: ["8,900円", "9,000円", "9,100円", "9,200円"],
        correctAnswerIndex: 1,
        explanation: "実際労務費から標準労務費を引く。賃率上昇の影響が時間短縮を上回る。570×1,700−600×1,600＝9,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-073",
        question: "製造間接費の基準操業度は月2,000時間、固定費予算120万円、変動費率は時間当たり500円。実際操業度は1,800時間、実際発生額は220万円。\n基準操業度での製造間接費予算はいくらか。",
        choices: ["200万円", "220万円", "250万円", "210万円"],
        correctAnswerIndex: 1,
        explanation: "固定費予算に基準操業度での変動費を加える。120＋2,000×500÷10,000＝220万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-074",
        question: "製造間接費の基準操業度は月2,000時間、固定費予算120万円、変動費率は時間当たり500円。実際操業度は1,800時間、実際発生額は220万円。\n実際操業度での予算許容額はいくらか。",
        choices: ["200万円", "230万円", "220万円", "210万円"],
        correctAnswerIndex: 3,
        explanation: "固定費は据え置き、変動費だけを実際時間に合わせる。120＋1,800×500÷10,000＝210万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-075",
        question: "製造間接費の基準操業度は月2,000時間、固定費予算120万円、変動費率は時間当たり500円。実際操業度は1,800時間、実際発生額は220万円。\n予算差異の不利額はいくらか。",
        choices: ["10万円", "11万円", "12万円", "8万円"],
        correctAnswerIndex: 0,
        explanation: "実際発生額が実際操業度の予算許容額を超えた部分を求める。220−210＝10万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-076",
        question: "製造間接費の基準操業度は月2,000時間、固定費予算120万円、変動費率は時間当たり500円。実際操業度は1,800時間、実際発生額は220万円。\n固定費の操業度差異の不利額はいくらか。",
        choices: ["10万円", "12万円", "14万円", "15万円"],
        correctAnswerIndex: 1,
        explanation: "基準に届かなかった時間に固定費率を掛ける。120×（2,000−1,800）÷2,000＝12万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-077",
        question: "材料AとBの標準配合比は3対2。標準単価はAが400円、Bが250円。実際投入はAが640kg、Bが360kg。実際生産量に対する標準総投入量は950kg。\nAの配合差異の不利額はいくらか。",
        choices: ["21,000円", "17,000円", "19,000円", "16,000円"],
        correctAnswerIndex: 3,
        explanation: "実際総投入量1,000kgを標準比率で配るとAは600kg。（640−600）×400＝16,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-078",
        question: "材料AとBの標準配合比は3対2。標準単価はAが400円、Bが250円。実際投入はAが640kg、Bが360kg。実際生産量に対する標準総投入量は950kg。\nBの配合差異の有利額はいくらか。",
        choices: ["10,000円", "8,000円", "9,000円", "17,000円"],
        correctAnswerIndex: 0,
        explanation: "実際総投入量に占めるBが標準配合より40kg少ない。（400−360）×250＝10,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-079",
        question: "材料AとBの標準配合比は3対2。標準単価はAが400円、Bが250円。実際投入はAが640kg、Bが360kg。実際生産量に対する標準総投入量は950kg。\n両材料の配合差異を合算した不利額はいくらか。",
        choices: ["5,500円", "17,000円", "6,100円", "6,000円"],
        correctAnswerIndex: 3,
        explanation: "Aの超過額からBの節約額を引く。16,000−10,000＝6,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-080",
        question: "材料AとBの標準配合比は3対2。標準単価はAが400円、Bが250円。実際投入はAが640kg、Bが360kg。実際生産量に対する標準総投入量は950kg。\n歩留差異の不利額はいくらか。",
        choices: ["18,000円", "10,000円", "17,000円", "19,000円"],
        correctAnswerIndex: 2,
        explanation: "標準配合による加重平均単価に総投入量の超過分を掛ける。（1,000−950）×（400×0.6＋250×0.4）＝17,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-081",
        question: "製品1個の変動製造原価は700円、固定製造間接費配賦額は300円。期首在庫200個、当期生産1,000個、当期販売900個。仕掛品や配賦差異はなく、期首品も同じ単価。\n直接原価計算による期末製品原価はいくらか。",
        choices: ["220,000円", "240,000円", "210,000円", "300,000円"],
        correctAnswerIndex: 2,
        explanation: "期末数量300個を変動製造原価だけで評価する。300×700＝210,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-082",
        question: "製品1個の変動製造原価は700円、固定製造間接費配賦額は300円。期首在庫200個、当期生産1,000個、当期販売900個。仕掛品や配賦差異はなく、期首品も同じ単価。\n全部原価計算による期末製品原価はいくらか。",
        choices: ["250,000円", "300,000円", "210,000円", "280,000円"],
        correctAnswerIndex: 1,
        explanation: "固定製造間接費を含む単位原価を使う。300×（700＋300）＝300,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-083",
        question: "製品1個の変動製造原価は700円、固定製造間接費配賦額は300円。期首在庫200個、当期生産1,000個、当期販売900個。仕掛品や配賦差異はなく、期首品も同じ単価。\n期首製品に含まれる固定製造間接費はいくらか。",
        choices: ["30,000円", "55,000円", "60,000円", "59,000円"],
        correctAnswerIndex: 2,
        explanation: "前期から繰り延べた固定費は期首数量に比例する。200×300＝60,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-084",
        question: "製品1個の変動製造原価は700円、固定製造間接費配賦額は300円。期首在庫200個、当期生産1,000個、当期販売900個。仕掛品や配賦差異はなく、期首品も同じ単価。\n全部原価計算の営業利益が直接原価計算を上回る額はいくらか。",
        choices: ["33,000円", "60,000円", "32,000円", "30,000円"],
        correctAnswerIndex: 3,
        explanation: "増加した在庫100個に含まれる固定費が当期費用から翌期へ繰り延べられる。（300−200）×300＝30,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-085",
        question: "本社工場会計で工場は本社から材料90万円の送付を受けた。工場の賃金60万円と経費20万円は本社が支払った。工場は完成品150万円を本社に振り替えた。期首の本社勘定残高はゼロ。\n工場側で賃金と経費の本社払いにより増える本社勘定の貸方合計はいくらか。",
        choices: ["82万円", "80万円", "85万円", "150万円"],
        correctAnswerIndex: 1,
        explanation: "工場負担の費用を本社が支払ったため本社勘定の貸方に記帳する。60＋20＝80万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-086",
        question: "本社工場会計で工場は本社から材料90万円の送付を受けた。工場の賃金60万円と経費20万円は本社が支払った。工場は完成品150万円を本社に振り替えた。期首の本社勘定残高はゼロ。\n工場側の本社勘定の当期貸方合計はいくらか。",
        choices: ["150万円", "160万円", "170万円", "220万円"],
        correctAnswerIndex: 2,
        explanation: "材料の受入額と本社が負担した支払いを合計する。90＋60＋20＝170万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-087",
        question: "本社工場会計で工場は本社から材料90万円の送付を受けた。工場の賃金60万円と経費20万円は本社が支払った。工場は完成品150万円を本社に振り替えた。期首の本社勘定残高はゼロ。\n工場側の本社勘定の当期借方合計はいくらか。",
        choices: ["80万円", "100万円", "150万円", "160万円"],
        correctAnswerIndex: 2,
        explanation: "完成品を本社に送ると本社勘定を借方に記入する。答えは150万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-088",
        question: "本社工場会計で工場は本社から材料90万円の送付を受けた。工場の賃金60万円と経費20万円は本社が支払った。工場は完成品150万円を本社に振り替えた。期首の本社勘定残高はゼロ。\n工場側の本社勘定の期末貸方残高はいくらか。",
        choices: ["18万円", "20万円", "22万円", "25万円"],
        correctAnswerIndex: 1,
        explanation: "本社から受けた額から完成品の振替額を控除する。90＋60＋20−150＝20万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-089",
        question: "月初材料は200kg、単価400円。当月に800kgを単価500円で仕入れた後、製造に750kg払い出した。月末実地数量は240kg。総平均法を使い、棚卸減耗は別に処理する。\n当月払出前の材料総額はいくらか。",
        choices: ["360,000円", "490,000円", "530,000円", "480,000円"],
        correctAnswerIndex: 3,
        explanation: "月初材料費と仕入金額を合計する。200×400＋800×500＝480,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-090",
        question: "月初材料は200kg、単価400円。当月に800kgを単価500円で仕入れた後、製造に750kg払い出した。月末実地数量は240kg。総平均法を使い、棚卸減耗は別に処理する。\n製造に払い出した材料の消費額はいくらか。",
        choices: ["310,000円", "480,000円", "390,000円", "360,000円"],
        correctAnswerIndex: 3,
        explanation: "総平均単価は480,000円÷1,000kgで480円となる。750×480＝360,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-091",
        question: "月初材料は200kg、単価400円。当月に800kgを単価500円で仕入れた後、製造に750kg払い出した。月末実地数量は240kg。総平均法を使い、棚卸減耗は別に処理する。\n月末の棚卸減耗費はいくらか。",
        choices: ["4,800円", "5,300円", "4,900円", "4,600円"],
        correctAnswerIndex: 0,
        explanation: "帳簿数量と実地数量の差を総平均単価で評価する。（1,000−750−240）×480＝4,800円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-092",
        question: "月初材料は200kg、単価400円。当月に800kgを単価500円で仕入れた後、製造に750kg払い出した。月末実地数量は240kg。総平均法を使い、棚卸減耗は別に処理する。\n実地棚卸後の材料残高はいくらか。",
        choices: ["65,200円", "145,200円", "115,200円", "125,200円"],
        correctAnswerIndex: 2,
        explanation: "実際に残る240kgを総平均単価で評価する。240×480＝115,200円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-093",
        question: "組別総合原価計算で、組間接費150万円を機械時間比で配分。甲組は600時間、乙組は400時間。組直接費は甲組210万円、乙組160万円。仕掛品なし。\n甲組に配賦する組間接費はいくらか。",
        choices: ["91万円", "90万円", "60万円", "88万円"],
        correctAnswerIndex: 1,
        explanation: "総機械時間に対する甲組の割合で配分する。150×600÷1,000＝90万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-094",
        question: "組別総合原価計算で、組間接費150万円を機械時間比で配分。甲組は600時間、乙組は400時間。組直接費は甲組210万円、乙組160万円。仕掛品なし。\n乙組に配賦する組間接費はいくらか。",
        choices: ["59万円", "61万円", "60万円", "90万円"],
        correctAnswerIndex: 2,
        explanation: "機械時間の40％を使った乙組に対応する間接費を配る。150×400÷1,000＝60万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-095",
        question: "組別総合原価計算で、組間接費150万円を機械時間比で配分。甲組は600時間、乙組は400時間。組直接費は甲組210万円、乙組160万円。仕掛品なし。\n甲組の完成品総原価はいくらか。",
        choices: ["220万円", "350万円", "320万円", "300万円"],
        correctAnswerIndex: 3,
        explanation: "甲組の直接費と配賦された間接費を集計する。210＋150×0.6＝300万円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-096",
        question: "組別総合原価計算で、組間接費150万円を機械時間比で配分。甲組は600時間、乙組は400時間。組直接費は甲組210万円、乙組160万円。仕掛品なし。\n乙組の完成品総原価はいくらか。",
        choices: ["90万円", "210万円", "250万円", "220万円"],
        correctAnswerIndex: 3,
        explanation: "乙組に直接集計した額に乙組の間接費配賦額を加える。160＋150×0.4＝220万円。",
        sourceQuizLevel: "grade1Industrial"
    ),

    QuizQuestion(
        id: "boki-g1-industrial-097",
        question: "材料の標準投入は製品1個当たり5kg、標準単価は1kg当たり200円。実際生産量400個。材料を2,300kg、単価210円で購入し、2,100kg消費した。購入時に価格差異を把握し、月初材料はない。\n購入価格差異の不利額はいくらか。",
        choices: ["26,000円", "23,000円", "40,000円", "25,000円"],
        correctAnswerIndex: 1,
        explanation: "購入時点で把握するので購入量全体を使う。2,300×（210−200）＝23,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-098",
        question: "材料の標準投入は製品1個当たり5kg、標準単価は1kg当たり200円。実際生産量400個。材料を2,300kg、単価210円で購入し、2,100kg消費した。購入時に価格差異を把握し、月初材料はない。\n標準単価で記帳する当月の材料受入額はいくらか。",
        choices: ["440,000円", "450,000円", "460,000円", "480,000円"],
        correctAnswerIndex: 2,
        explanation: "購入価格差異を分離した残りが材料勘定の受入額。2,300×200＝460,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-099",
        question: "材料の標準投入は製品1個当たり5kg、標準単価は1kg当たり200円。実際生産量400個。材料を2,300kg、単価210円で購入し、2,100kg消費した。購入時に価格差異を把握し、月初材料はない。\n消費数量差異の不利額はいくらか。",
        choices: ["19,000円", "40,000円", "15,000円", "20,000円"],
        correctAnswerIndex: 3,
        explanation: "実際生産量に許容される標準消費量を超えた分を標準単価で測る。（2,100−400×5）×200＝20,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
    QuizQuestion(
        id: "boki-g1-industrial-100",
        question: "材料の標準投入は製品1個当たり5kg、標準単価は1kg当たり200円。実際生産量400個。材料を2,300kg、単価210円で購入し、2,100kg消費した。購入時に価格差異を把握し、月初材料はない。\n標準単価で記帳する月末材料残高はいくらか。",
        choices: ["23,000円", "38,000円", "39,000円", "40,000円"],
        correctAnswerIndex: 3,
        explanation: "購入量から消費量を引き、残量を標準単価で評価する。（2,300−2,100）×200＝40,000円。",
        sourceQuizLevel: "grade1Industrial"
    ),
]
