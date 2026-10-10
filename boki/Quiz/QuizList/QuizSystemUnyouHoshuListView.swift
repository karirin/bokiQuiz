//
//  QuizITStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizSystemUnyouHoshuListView: View {
    @Binding var isPresenting: Bool
    
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
            question: "直接原価計算の特徴はどれですか？",
            choices: [
                "変動費のみを製品原価に含める",
                "固定費のみを製品原価に含める",
                "全ての製造原価を製品原価に含める",
                "製造間接費を除外する"
            ],
            correctAnswerIndex: 0,
            explanation: "直接原価計算は、変動費のみを製品原価に含め、固定費は期間費用として扱います。"
        ),

        QuizQuestion(
            question: "部門別原価計算の利点はどれですか？",
            choices: [
                "部門間の業績を比較できる",
                "総勘定元帳の作成が容易になる",
                "在庫管理が効率化される",
                "税務申告が簡単になる"
            ],
            correctAnswerIndex: 0,
            explanation: "部門別原価計算は、各部門の業績を明確にし、部門間の比較を可能にします。"
        ),

        QuizQuestion(
            question: "固定費と変動費の区別が重要な理由は何ですか？",
            choices: [
                "原価計算の精度を高めるため",
                "販売戦略を立てるため",
                "経営意思決定を支援するため",
                "財務報告の透明性を保つため"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費と変動費の区別は、経営意思決定を支援し、コスト管理の向上に寄与します。"
        ),

        QuizQuestion(
            question: "製造間接費の予算管理で考慮すべき要素はどれですか？",
            choices: [
                "直接材料費の変動",
                "労務費の変動",
                "製造間接費の変動要素",
                "販売費の変動"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費の予算管理では、製造間接費の変動要素を適切に考慮する必要があります。"
        ),

        QuizQuestion(
            question: "原価計算におけるジョブオーダーコストシステムの特徴はどれですか？",
            choices: [
                "大量生産品に適用される",
                "各ジョブ（注文）ごとに原価を計算する",
                "製品の販売価格を決定する",
                "固定費を除外する"
            ],
            correctAnswerIndex: 1,
            explanation: "ジョブオーダーコストシステムは、各ジョブ（注文）ごとに原価を計算し、個別原価計算に適しています。"
        ),
        QuizQuestion(
            question: "原価計算において、標準直接材料費差異はどのように計算されますか？",
            choices: [
                "実際の材料費 - 標準材料費",
                "標準材料費 - 実際の材料費",
                "実際の材料費 - 実際の労務費",
                "標準材料費 - 標準労務費"
            ],
            correctAnswerIndex: 1,
            explanation: "標準直接材料費差異は、標準材料費から実際の材料費を差し引いて計算されます。"
        ),

        QuizQuestion(
            question: "製造間接費の配賦に使用される基準として最も適切なのはどれですか？",
            choices: [
                "製品の販売価格",
                "製造時間",
                "直接労務費",
                "直接材料費"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費の配賦基準としては、直接労務費や機械稼働時間などがよく使用されます。"
        ),

        QuizQuestion(
            question: "変動費が高い場合の経営上のリスクは何ですか？",
            choices: [
                "売上高の変動に対する利益の変動が大きくなる",
                "固定費の削減が難しくなる",
                "在庫管理が複雑になる",
                "原価計算が難しくなる"
            ],
            correctAnswerIndex: 0,
            explanation: "変動費が高い場合、売上高の変動に対する利益の変動が大きくなり、経営上のリスクが増します。"
        ),

        QuizQuestion(
            question: "CVP分析において、損益分岐点の売上高はどのように計算されますか？",
            choices: [
                "固定費 / 貢献利益率",
                "変動費 / 貢献利益率",
                "総費用 / 売上高",
                "総収益 / 固定費"
            ],
            correctAnswerIndex: 0,
            explanation: "損益分岐点の売上高は、固定費を貢献利益率で割って計算されます。"
        ),

        QuizQuestion(
            question: "原価計算における固定費の例として適切なのはどれですか？",
            choices: [
                "原材料費",
                "製品の販売手数料",
                "工場の賃貸料",
                "直接労務費"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費の例としては、生産量に関わらず一定の費用である工場の賃貸料が挙げられます。"
        ),
        QuizQuestion(
            question: "製造間接費を配賦する際に使用される最も一般的な配賦基準はどれですか？",
            choices: [
                "直接材料費",
                "直接労務時間",
                "販売価格",
                "製造設備の稼働時間"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費の配賦基準として、最も一般的なのは直接労務時間です。"
        ),

        QuizQuestion(
            question: "原価計算における直接労務費とは何ですか？",
            choices: [
                "製品の製造に直接関わる労働者の賃金",
                "工場全体の労務費",
                "販売活動に関わる労務費",
                "管理部門の労務費"
            ],
            correctAnswerIndex: 0,
            explanation: "直接労務費は、製品の製造に直接関わる労働者の賃金を指します。"
        ),

        QuizQuestion(
            question: "部門別原価計算の目的の一つは何ですか？",
            choices: [
                "製品別の利益率を算出するため",
                "部門別の業績評価を行うため",
                "総勘定元帳を作成するため",
                "原価の削減を図るため"
            ],
            correctAnswerIndex: 1,
            explanation: "部門別原価計算の目的の一つは、部門別の業績評価を行うことです。"
        ),

        QuizQuestion(
            question: "変動費と固定費の違いは何ですか？",
            choices: [
                "変動費は製品の生産量に応じて変動し、固定費は一定である",
                "変動費は一定であり、固定費は変動する",
                "変動費は直接費であり、固定費は間接費である",
                "変動費は間接費であり、固定費は直接費である"
            ],
            correctAnswerIndex: 0,
            explanation: "変動費は製品の生産量に応じて変動し、固定費は生産量に関わらず一定です。"
        ),

        QuizQuestion(
            question: "原価計算における標準原価とは何ですか？",
            choices: [
                "実際に発生した原価",
                "将来の計画に基づいて設定された原価",
                "市場価格に基づいて設定された原価",
                "製品の販売価格"
            ],
            correctAnswerIndex: 1,
            explanation: "標準原価は、将来の計画に基づいて設定された原価であり、原価管理の基準として使用されます。"
        ),
        QuizQuestion(
            question: "CVP分析における貢献利益率とは何ですか？",
            choices: [
                "総収益から固定費を差し引いた利益の割合",
                "総収益から変動費を差し引いた利益の割合",
                "総収益から直接材料費を差し引いた利益の割合",
                "総収益から製造間接費を差し引いた利益の割合"
            ],
            correctAnswerIndex: 1,
            explanation: "貢献利益率は、総収益から変動費を差し引いた利益の割合です。"
        ),

        QuizQuestion(
            question: "標準原価計算の利点はどれですか？",
            choices: [
                "原価管理の基準を提供する",
                "販売促進の手段となる",
                "製品の品質を保証する",
                "財務報告の正確性を高める"
            ],
            correctAnswerIndex: 0,
            explanation: "標準原価計算は、原価管理の基準を提供し、コストコントロールを容易にします。"
        ),

        QuizQuestion(
            question: "変動費と固定費の区別が重要である理由は何ですか？",
            choices: [
                "原価計算の正確性を高めるため",
                "財務報告の正確性を保つため",
                "経営意思決定を支援するため",
                "税務申告を正確に行うため"
            ],
            correctAnswerIndex: 2,
            explanation: "変動費と固定費の区別は、経営意思決定において重要な情報を提供するためです。"
        ),

        QuizQuestion(
            question: "原価計算において、製造間接費の予算を立てる際に考慮すべき要素は何ですか？",
            choices: [
                "直接労務費",
                "製造間接費の変動要素",
                "販売促進費",
                "営業利益"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費の予算を立てる際には、製造間接費の変動要素を考慮する必要があります。"
        ),

        QuizQuestion(
            question: "管理会計の目的の一つに該当するのはどれですか？",
            choices: [
                "法定監査の実施",
                "税務申告の支援",
                "内部統制の強化",
                "経営意思決定の支援"
            ],
            correctAnswerIndex: 3,
            explanation: "管理会計の目的の一つは、経営意思決定の支援です。"
        ),
        QuizQuestion(
            question: "標準原価計算における労務費率差異は何によって生じますか？",
            choices: [
                "労働時間の差異",
                "賃率の差異",
                "製品の品質の差異",
                "生産量の差異"
            ],
            correctAnswerIndex: 1,
            explanation: "労務費率差異は、実際の賃率と標準賃率の差異によって生じます。"
        ),

        QuizQuestion(
            question: "間接費配賦率を計算するために最も一般的に使用される基準はどれですか？",
            choices: [
                "労働時間",
                "機械稼働時間",
                "直接材料費",
                "製品の販売価格"
            ],
            correctAnswerIndex: 1,
            explanation: "間接費配賦率は、通常、機械稼働時間や直接労務費などを基準にして計算されます。"
        ),

        QuizQuestion(
            question: "原価計算における直接費と間接費の違いは何ですか？",
            choices: [
                "直接費は製品ごとに追跡可能な費用で、間接費は共通の費用",
                "直接費は固定費で、間接費は変動費",
                "直接費は変動費で、間接費は固定費",
                "直接費は管理費で、間接費は製造費"
            ],
            correctAnswerIndex: 0,
            explanation: "直接費は製品ごとに直接追跡可能な費用で、間接費は複数の製品に共通する費用です。"
        ),

        QuizQuestion(
            question: "変動費が固定費に比べて高い場合の企業の経営上の課題は何ですか？",
            choices: [
                "利益率の安定化が難しい",
                "在庫管理が複雑になる",
                "資本コストが増加する",
                "経営管理が困難になる"
            ],
            correctAnswerIndex: 0,
            explanation: "変動費が高い場合、売上高の変動に敏感になり、利益率の安定化が難しくなります。"
        ),

        QuizQuestion(
            question: "標準原価計算における直接労務費差異の原因は何ですか？",
            choices: [
                "労働時間の差異と賃率の差異",
                "材料費の差異",
                "間接費の差異",
                "販売価格の差異"
            ],
            correctAnswerIndex: 0,
            explanation: "直接労務費差異は、労働時間の差異と賃率の差異の両方によって生じます。"
        ),
        QuizQuestion(
            question: "工業簿記における仕掛品勘定とは何ですか？",
            choices: [
                "完成品の在庫を管理する勘定",
                "製造過程にある未完成品の在庫を管理する勘定",
                "原材料の在庫を管理する勘定",
                "製造間接費を管理する勘定"
            ],
            correctAnswerIndex: 1,
            explanation: "仕掛品勘定は、製造過程にある未完成品の在庫を管理するための勘定です。"
        ),

        QuizQuestion(
            question: "製造間接費の配賦基準として適切なものはどれですか？",
            choices: [
                "直接労務費",
                "製品の販売価格",
                "営業費用",
                "資本金"
            ],
            correctAnswerIndex: 0,
            explanation: "製造間接費は、通常、直接労務費や機械の稼働時間などを基準にして配賦されます。"
        ),

        QuizQuestion(
            question: "原価計算における吸収原価計算の特徴はどれですか？",
            choices: [
                "変動費のみを原価に含める",
                "全ての製造原価を製品原価に含める",
                "固定費のみを原価に含める",
                "原価を部門別に分けて計算する"
            ],
            correctAnswerIndex: 1,
            explanation: "吸収原価計算は、固定費と変動費の両方を含む全ての製造原価を製品原価に含める方法です。"
        ),

        QuizQuestion(
            question: "標準直接材料費と実際直接材料費との差異を分析する場合、その原因となる主な2つの要素はどれですか？",
            choices: [
                "材料の使用量と販売数量",
                "材料の価格と使用量",
                "製品の販売価格と販売量",
                "固定費予算と販売量"
            ],
            correctAnswerIndex: 1,
            explanation: "直接材料費差異は、材料価格の違いによる価格差異と、実際消費量と実際生産量に対する標準消費量の違いによる数量差異に分けて分析します。"
        ),

        QuizQuestion(
            question: "管理会計の目的は何ですか？",
            choices: [
                "外部報告用の財務諸表の作成",
                "税務申告のための書類作成",
                "経営意思決定の支援",
                "投資家への情報提供"
            ],
            correctAnswerIndex: 2,
            explanation: "管理会計の主な目的は、経営者の意思決定を支援するための情報提供です。"
        ),
        QuizQuestion(
            question: "標準原価計算における材料数量差異の原因は何ですか？",
            choices: [
                "材料の価格変動",
                "材料の使用量の変動",
                "製品の販売価格の変動",
                "製造間接費の変動"
            ],
            correctAnswerIndex: 1,
            explanation: "材料数量差異は、実際の材料使用量と標準材料使用量の差異から生じます。"
        ),

        QuizQuestion(
            question: "操業度差異は何によって引き起こされますか？",
            choices: [
                "実際の操業度と予算された操業度の差異",
                "実際の材料費と標準材料費の差異",
                "実際の労務費と標準労務費の差異",
                "実際の製品販売価格と予算された販売価格の差異"
            ],
            correctAnswerIndex: 0,
            explanation: "操業度差異は、実際の操業度（生産量）と予算された操業度の差異によって引き起こされます。"
        ),

        QuizQuestion(
            question: "ジョブオーダーコストシステムの特徴はどれですか？",
            choices: [
                "大量生産の環境で使用される",
                "各ジョブごとに原価を計算する",
                "一定期間ごとに原価を計算する",
                "すべての製品に平均原価を適用する"
            ],
            correctAnswerIndex: 1,
            explanation: "ジョブオーダーコストシステムは、各ジョブ（注文）ごとに原価を計算する方法です。"
        ),

        QuizQuestion(
            question: "固定費の例として適切なのはどれですか？",
            choices: [
                "原材料費",
                "労務費",
                "販売手数料",
                "工場の賃貸料"
            ],
            correctAnswerIndex: 3,
            explanation: "固定費は生産量に関わらず一定の費用であり、工場の賃貸料がその一例です。"
        ),

        QuizQuestion(
            question: "変動費率が高い場合の企業のリスクは何ですか？",
            choices: [
                "売上高の変動に敏感である",
                "固定費の削減が困難である",
                "資本コストが増加する",
                "生産効率が低下する"
            ],
            correctAnswerIndex: 0,
            explanation: "変動費率が高い場合、売上高の変動に対して敏感になり、利益の変動が大きくなるリスクがあります。"
        ),
        QuizQuestion(
            question: "直接原価計算の利点はどれですか？",
            choices: [
                "製造間接費の詳細な分析が可能になる",
                "固定費と変動費を明確に区別できる",
                "全社的な原価削減が容易になる",
                "在庫の評価が簡単になる"
            ],
            correctAnswerIndex: 1,
            explanation: "直接原価計算は、固定費と変動費を明確に区別することで、変動費の管理が容易になります。"
        ),

        QuizQuestion(
            question: "予算統制の目的は何ですか？",
            choices: [
                "資金調達の計画を立てるため",
                "部門ごとの業績を評価するため",
                "経営戦略を策定するため",
                "市場シェアを拡大するため"
            ],
            correctAnswerIndex: 1,
            explanation: "予算統制は、部門ごとの業績を評価し、目標達成のための調整を行うことを目的とします。"
        ),

        QuizQuestion(
            question: "加算価格法における「加算」とは何を意味しますか？",
            choices: [
                "直接費用に固定費を加算すること",
                "製造原価に利益を加算すること",
                "販売価格に税金を加算すること",
                "材料費に労務費を加算すること"
            ],
            correctAnswerIndex: 1,
            explanation: "加算価格法における「加算」とは、製造原価に一定の利益を加算して販売価格を決定することを意味します。"
        ),

        QuizQuestion(
            question: "ABC分析の「A」は何を指しますか？",
            choices: [
                "重要な項目",
                "中程度の重要性の項目",
                "ほとんど重要でない項目",
                "すべての項目"
            ],
            correctAnswerIndex: 0,
            explanation: "ABC分析において、「A」は特に重要な項目を指します。"
        ),

        QuizQuestion(
            question: "直接労務費とは何ですか？",
            choices: [
                "製品の製造に直接従事する労働者の賃金",
                "管理部門の従業員の賃金",
                "販売部門の従業員の賃金",
                "製品の間接的な製造に関わる労働者の賃金"
            ],
            correctAnswerIndex: 0,
            explanation: "直接労務費は、製品の製造に直接従事する労働者の賃金を指します。"
        ),
        QuizQuestion(
            question: "変動費の例として適切なのはどれですか？",
            choices: [
                "工場の賃貸料",
                "原材料費",
                "管理者の給与",
                "固定資産税"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費は生産量に応じて変動する費用であり、原材料費がその一例です。"
        ),

        QuizQuestion(
            question: "原価計算における製品別原価計算の主な目的は何ですか？",
            choices: [
                "製品ごとの原価を正確に把握するため",
                "在庫を管理するため",
                "製品の販売価格を設定するため",
                "市場調査を行うため"
            ],
            correctAnswerIndex: 0,
            explanation: "製品別原価計算は、各製品ごとの原価を正確に把握するために行われます。"
        ),

        QuizQuestion(
            question: "直接材料費とは何ですか？",
            choices: [
                "製品の製造に直接関わる材料費",
                "工場の光熱費",
                "製品の販売促進費",
                "管理部門の経費"
            ],
            correctAnswerIndex: 0,
            explanation: "直接材料費は、製品の製造に直接関わる材料費を指します。"
        ),

        QuizQuestion(
            question: "利益率を計算するために必要な要素はどれですか？",
            choices: [
                "売上高と原価",
                "売上高と利益",
                "利益と原価",
                "売上高と売掛金"
            ],
            correctAnswerIndex: 1,
            explanation: "利益率は、売上高に対する利益の割合を示す指標であり、売上高と利益が必要です。"
        ),

        QuizQuestion(
            question: "間接費配賦率を計算するために必要な情報は何ですか？",
            choices: [
                "直接材料費と直接労務費",
                "予算と実際の費用",
                "間接費総額と配賦基準の総量",
                "固定費と変動費"
            ],
            correctAnswerIndex: 2,
            explanation: "間接費配賦率は、間接費総額を配賦基準の総量で割って計算します。予定配賦率であれば、予定間接費総額と予定操業度などを用います。"
        ),
        QuizQuestion(
            question: "原価計算における損益分岐点分析の主な目的は何ですか？",
            choices: [
                "売上高を最大化するため",
                "損益分岐点の売上高を把握するため",
                "原価を削減するため",
                "利益を最大化するため"
            ],
            correctAnswerIndex: 1,
            explanation: "損益分岐点分析は、売上高がどの時点で利益と損失がゼロになるかを把握するために行います。"
        ),

        QuizQuestion(
            question: "標準原価と実際原価の差異を分析する目的は何ですか？",
            choices: [
                "原価管理の改善",
                "売上高の予測",
                "在庫管理の効率化",
                "会計監査のため"
            ],
            correctAnswerIndex: 0,
            explanation: "標準原価と実際原価の差異を分析することで、原価管理の改善点を明らかにし、効率的な生産活動を促進します。"
        ),

        QuizQuestion(
            question: "原価計算における製造間接費とは何ですか？",
            choices: [
                "製品ごとに直接追跡できる費用",
                "製品に直接割り当てられない共通の製造費用",
                "販売活動に関連する費用",
                "管理活動に関連する費用"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費は、製品に直接割り当てられない共通の製造費用（例：工場の光熱費）です。"
        ),

        QuizQuestion(
            question: "標準原価制度を導入する利点はどれですか？",
            choices: [
                "製品の品質向上",
                "原価管理の効率化",
                "在庫管理の最適化",
                "販売促進の強化"
            ],
            correctAnswerIndex: 1,
            explanation: "標準原価制度は、実際の原価と標準原価を比較することで、原価管理の効率化を図ることができます。"
        ),

        QuizQuestion(
            question: "CVP分析における貢献利益とは何ですか？",
            choices: [
                "総収益から総費用を差し引いた利益",
                "総収益から変動費を差し引いた利益",
                "総収益から固定費を差し引いた利益",
                "総収益から販売費を差し引いた利益"
            ],
            correctAnswerIndex: 1,
            explanation: "貢献利益は、総収益から変動費を差し引いた利益であり、固定費の支払いと利益の源泉となります。"
        ),
        QuizQuestion(
            question: "加算価格法による製品原価計算で重要となる要素は何ですか？",
            choices: [
                "直接材料費",
                "変動製造費",
                "営業利益",
                "労務費"
            ],
            correctAnswerIndex: 2,
            explanation: "加算価格法では、製品原価に一定の営業利益を加算して価格を設定します。"
        ),

        QuizQuestion(
            question: "変動費率を計算するために必要な要素はどれですか？",
            choices: [
                "固定費と売上高",
                "変動費と売上高",
                "総費用と固定費",
                "販売価格と固定費"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費率は変動費÷売上高で計算します。総費用に占める変動費の割合ではありません。"
        ),

        QuizQuestion(
            question: "予算差異の分析で重要な要素は何ですか？",
            choices: [
                "予算と実際の販売数量の差異",
                "予算と実際の価格の差異",
                "予算と実際の材料使用量の差異",
                "以上すべて"
            ],
            correctAnswerIndex: 3,
            explanation: "予算差異の分析では、数量差異、価格差異、使用量差異のすべてが重要です。"
        ),

        QuizQuestion(
            question: "管理会計において用いられるCVP分析とは何の略ですか？",
            choices: [
                "Cost-Volume-Profit Analysis",
                "Cost-Value-Price Analysis",
                "Cost-Volume-Performance Analysis",
                "Cost-Value-Profit Analysis"
            ],
            correctAnswerIndex: 0,
            explanation: "CVP分析はCost-Volume-Profit Analysis（費用-数量-利益分析）の略です。"
        ),

        QuizQuestion(
            question: "活動基準原価計算（ABC）の主な目的は何ですか？",
            choices: [
                "間接費の正確な配賦",
                "直接費の管理",
                "在庫の最適化",
                "売上の最大化"
            ],
            correctAnswerIndex: 0,
            explanation: "活動基準原価計算（ABC）は、間接費を正確に製品やサービスに配賦するために使用されます。"
        ),
        QuizQuestion(
            question: "固定費と変動費の違いは何ですか？",
            choices: [
                "固定費は操業度が変わっても関連範囲内では総額が一定で、変動費は操業度に比例して総額が変動する",
                "固定費は製品の原材料費で、変動費は工場の家賃である",
                "固定費は営業費で、変動費は販売費である",
                "固定費は操業度に比例して総額が変動し、変動費は総額が一定である"
            ],
            correctAnswerIndex: 0,
            explanation: "固定費は生産量に関わらず一定の費用（例：家賃）、変動費は生産量に応じて変動する費用（例：原材料費）です。"
        ),

        QuizQuestion(
            question: "標準原価計算の目的は何ですか？",
            choices: [
                "製品の原価を低減するため",
                "製品の品質を向上させるため",
                "原価管理のための基準を設定するため",
                "在庫の管理を効率化するため"
            ],
            correctAnswerIndex: 2,
            explanation: "標準原価計算は、原価管理のための基準を設定し、実際の原価との差異を分析するために使用されます。"
        ),

        QuizQuestion(
            question: "部門別原価計算の主な目的は何ですか？",
            choices: [
                "各部門の業績を評価するため",
                "全社的な原価削減を図るため",
                "製品の品質を向上させるため",
                "在庫管理を効率化するため"
            ],
            correctAnswerIndex: 0,
            explanation: "部門別原価計算は、各部門の業績を評価し、効率的な原価管理を行うために使用されます。"
        ),

        QuizQuestion(
            question: "部門別原価計算における補助部門費の直接配賦法とはどれですか？",
            choices: [
                "補助部門相互の用役提供をすべて反復計算する方法",
                "補助部門相互の用役提供を考慮せず、補助部門費を製造部門に直接配賦する方法",
                "直接材料費だけを補助部門に配賦する方法",
                "販売費を製造部門に配賦する方法"
            ],
            correctAnswerIndex: 1,
            explanation: "直接配賦法では、補助部門相互間の用役提供を無視し、補助部門費を製造部門へ直接配賦します。階梯式配賦法や相互配賦法とは補助部門相互の用役提供の扱いが異なります。"
        )

    ] + ReviewedBookkeeping2026Questions.grade2CostDirect + ChatGPTBookkeeping2026Questions.grade2CostDirect
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(initialValue: quizBeginnerList.shuffled())
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .unyouhoshu, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizSystemUnyouHoshuListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizSystemUnyouHoshuListView(isPresenting: .constant(false))
    }
}
