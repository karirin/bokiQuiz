//
//  QuizAppliedManagementListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizAppliedManagementListView: View {
    @Binding var isPresenting: Bool
//    let quizBeginnerList: [QuizQuestion] = [
//        QuizQuestion(
//            question: "ビジネスモデルで、顧客との長期的な関係を築くことを重視し、継続的なサービス提供を行うモデルは？あああああああああああああああああああ",
//            choices: [
//                "B2B",
//                "B2C",
//                "C2C",
//                "CRM"
//            ],
//            correctAnswerIndex: 3,
//            explanation: "ビジネスモデルで、顧客との長期的な関係を築くことを重視し、継続的なサービス提供を行うモデルは？ああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああ"
//        ),
//        QuizQuestion(
//            question: "ビジネスモデルで、顧客との長期的な関係を築くことを重視し、継続的なサービス提供を行うモデルは？あああああああああああああああああああ",
//            choices: [
//                "B2B",
//                "B2C",
//                "C2C",
//                "CRM"
//            ],
//            correctAnswerIndex: 3,
//            explanation: "ビジネスモデルで、顧客との長期的な関係を築くことを重視し、継続的なサービス提供を行うモデルは？ああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああ"
//        )
//        ]
//    let quizBeginnerList: [QuizQuestion] = [
//        QuizQuestion(
//            question: "ネットワークのアドレスで、インターネット上のコンピュータやネットワークを一意に識別するための番号は？",
//            choices: [
//                "MACアドレス",
//                "IPアドレス",
//                "URL",
//                "DNS"
//            ],
//            correctAnswerIndex: 1,
//            explanation: "インターネット上のコンピュータやネットワークを一意に識別するための番号は「IPアドレス」といいます。"
//        )
//    ]
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
            question: "原価計算における直接費と間接費の違いとして正しいものはどれですか？",
            choices: [
                "直接費は製品に直接関連する費用、間接費は製品に直接関連しない費用",
                "直接費は変動費、間接費は固定費",
                "直接費は原材料費、間接費は労務費",
                "直接費は製造費用、間接費は販売費用"
            ],
            correctAnswerIndex: 0,
            explanation: "直接費は製品に直接関連する費用であり、間接費は製品に直接関連しない費用です。"
        ),

        QuizQuestion(
            question: "次のうち、原価計算における活動基準原価計算 (ABC) の目的はどれですか？",
            choices: [
                "間接費の配賦を詳細に行う",
                "直接材料費の削減",
                "固定費の削減",
                "売上高の増加"
            ],
            correctAnswerIndex: 0,
            explanation: "活動基準原価計算 (ABC) の目的は、間接費の配賦を詳細に行い、正確な原価計算を行うことです。"
        ),

        QuizQuestion(
            question: "製造間接費の予定配賦率を計算するために必要な要素はどれですか？",
            choices: [
                "予定製造間接費と予定操業度",
                "実際製造間接費と実際操業度",
                "予定製造間接費と実際操業度",
                "実際製造間接費と予定操業度"
            ],
            correctAnswerIndex: 0,
            explanation: "製造間接費の予定配賦率は、予定製造間接費を予定操業度で割ることで計算されます。"
        ),

        QuizQuestion(
            question: "次のうち、管理会計におけるバランスト・スコアカードの視点として含まれないものはどれですか？",
            choices: [
                "財務の視点",
                "顧客の視点",
                "内部プロセスの視点",
                "社会貢献の視点"
            ],
            correctAnswerIndex: 3,
            explanation: "バランスト・スコアカードの視点には、財務、顧客、内部プロセス、学習と成長の4つがあり、社会貢献の視点は含まれません。"
        ),

        QuizQuestion(
            question: "原価計算において、損益分岐点売上高を計算するために必要な情報はどれですか？",
            choices: [
                "固定費と変動費率",
                "売上高と変動費率",
                "固定費と売上高",
                "変動費と売上高"
            ],
            correctAnswerIndex: 0,
            explanation: "損益分岐点売上高を計算するためには、固定費と変動費率の情報が必要です。"
        ),
        QuizQuestion(
            question: "原価計算において、固定費が全く変動しない生産量の範囲を何と呼びますか？",
            choices: [
                "範囲固定費",
                "許容生産範囲",
                "関連範囲",
                "弾力範囲"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費が変動しない生産量の範囲は「関連範囲」と呼ばれます。"
        ),

        QuizQuestion(
            question: "次のうち、変動費に該当するものはどれですか？",
            choices: [
                "製造設備の減価償却費",
                "工場の固定資産税",
                "製品の直接材料費",
                "経理部門の人件費"
            ],
            correctAnswerIndex: 2,
            explanation: "変動費は生産量に比例して変動する費用であり、直接材料費が該当します。"
        ),

        QuizQuestion(
            question: "原価計算における仕損品の処理方法として正しいものはどれですか？",
            choices: [
                "製品原価に含める",
                "営業外費用として計上する",
                "製造間接費として処理する",
                "販管費として処理する"
            ],
            correctAnswerIndex: 2,
            explanation: "仕損品の処理方法としては、通常、製造間接費として処理されます。"
        ),

        QuizQuestion(
            question: "管理会計における差異分析で「能率差異」を計算する際に必要な要素はどれですか？",
            choices: [
                "標準労務時間と実際労務時間",
                "標準労務賃率と実際労務賃率",
                "標準材料費と実際材料費",
                "標準製造間接費と実際製造間接費"
            ],
            correctAnswerIndex: 0,
            explanation: "能率差異は、標準労務時間と実際労務時間の差を基に計算されます。"
        ),

        QuizQuestion(
            question: "次のうち、直接原価計算を採用することで得られる利点はどれですか？",
            choices: [
                "固定費の詳細な管理",
                "利益の短期的な予測が容易になる",
                "製品の品質向上",
                "税務申告の簡素化"
            ],
            correctAnswerIndex: 1,
            explanation: "直接原価計算は、変動費と固定費を分けて計算するため、利益の短期的な予測が容易になります。"
        ),
        QuizQuestion(
            question: "次のうち、直接費に該当しないものはどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "工場の光熱費",
                "製品の運搬費"
            ],
            correctAnswerIndex: 2,
            explanation: "工場の光熱費は製造間接費に該当し、直接費ではありません。"
        ),

        QuizQuestion(
            question: "原価計算における直接原価計算の特徴は何ですか？",
            choices: [
                "全ての製造原価を製品原価に含める",
                "変動費のみを製品原価に含める",
                "固定費のみを製品原価に含める",
                "間接費を全て除外する"
            ],
            correctAnswerIndex: 1,
            explanation: "直接原価計算では、変動費のみを製品原価に含め、固定費は期間費用として扱います。"
        ),

        QuizQuestion(
            question: "管理会計の目的は次のうちどれですか？",
            choices: [
                "財務報告書の作成",
                "税務申告の準備",
                "経営意思決定の支援",
                "法的遵守の確認"
            ],
            correctAnswerIndex: 2,
            explanation: "管理会計の主な目的は、経営者の意思決定を支援することです。"
        ),

        QuizQuestion(
            question: "次のうち、標準原価計算の利点はどれですか？",
            choices: [
                "実際の原価を計算する手間が省ける",
                "コストコントロールが容易になる",
                "製品の品質が向上する",
                "資金繰りが改善される"
            ],
            correctAnswerIndex: 1,
            explanation: "標準原価計算は、標準を基にした原価管理が可能になり、コストコントロールが容易になります。"
        ),

        QuizQuestion(
            question: "機械による加工が中心の製造部門で、製造間接費は機械の運転時間に応じて発生すると見込まれる。最も合理的な配賦基準はどれですか？",
            choices: [
                "売上高",
                "直接材料費",
                "機械稼働時間",
                "完成品の数量"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費の発生と機械の運転時間に関連があるため、この条件では機械稼働時間を配賦基準とするのが合理的です。配賦基準は製造工程や費用の発生原因に応じて選びます。"
        ),
        QuizQuestion(
            question: "製造間接費の配賦基準として次のうち適切でないものはどれですか？",
            choices: [
                "機械稼働時間",
                "直接労務時間",
                "製品の重量",
                "販売数量"
            ],
            correctAnswerIndex: 3,
            explanation: "製造間接費の配賦基準としては、機械稼働時間、直接労務時間、製品の重量などが適切であり、販売数量は適切ではありません。"
        ),

        QuizQuestion(
            question: "次のうち、原価計算における等級別計算の適用が適切な製品はどれですか？",
            choices: [
                "衣料品",
                "化学薬品",
                "自動車",
                "家具"
            ],
            correctAnswerIndex: 1,
            explanation: "等級別計算は、同一の製品でも品質や等級によって価格が異なる化学薬品のような製品に適用されます。"
        ),

        QuizQuestion(
            question: "予算編成において、ゼロベース予算の特徴として正しいものはどれですか？",
            choices: [
                "前年の予算を基準にする",
                "全ての支出項目をゼロから精査する",
                "過去の実績を参考にする",
                "一定の割合で予算を増減させる"
            ],
            correctAnswerIndex: 1,
            explanation: "ゼロベース予算は、全ての支出項目をゼロから精査して予算を編成する手法です。"
        ),

        QuizQuestion(
            question: "管理会計における差異分析の目的は何ですか？",
            choices: [
                "予算と実績の差異を明確にする",
                "損益計算書を作成する",
                "キャッシュフローを分析する",
                "市場の競争力を評価する"
            ],
            correctAnswerIndex: 0,
            explanation: "差異分析の目的は、予算と実績の差異を明確にし、その原因を分析することです。"
        ),

        QuizQuestion(
            question: "次のうち、間接原価の配賦が最も複雑になる製品はどれですか？",
            choices: [
                "単一の製品を大量生産する工場",
                "多品種少量生産の工場",
                "自動車部品を大量生産する工場",
                "標準化された部品を大量生産する工場"
            ],
            correctAnswerIndex: 1,
            explanation: "多品種少量生産の工場では、多くの異なる製品が少量ずつ生産されるため、間接原価の配賦が最も複雑になります。"
        ),
        QuizQuestion(
            question: "次のうち、原価計算における仕損品の処理方法として適切なものはどれですか？",
            choices: [
                "製品の原価に含める",
                "売上高から控除する",
                "直接費として計上する",
                "製造間接費として計上する"
            ],
            correctAnswerIndex: 3,
            explanation: "仕損品の処理方法としては、通常、製造間接費として計上されます。"
        ),

        QuizQuestion(
            question: "次のうち、管理会計における部門別会計の目的として適切なものはどれですか？",
            choices: [
                "部門ごとの業績評価",
                "会社全体の利益計算",
                "税務申告の準備",
                "株主への報告"
            ],
            correctAnswerIndex: 0,
            explanation: "部門別会計の目的は、部門ごとの業績を評価し、経営の改善に役立てることです。"
        ),

        QuizQuestion(
            question: "原価計算において、次のうち間接材料費に該当するものはどれですか？",
            choices: [
                "製品の主要原材料",
                "製造過程で使用する補助材料",
                "製品の包装材料",
                "工場の電気代"
            ],
            correctAnswerIndex: 1,
            explanation: "間接材料費とは、製造過程で使用するが製品に直接関与しない補助材料の費用です。"
        ),

        QuizQuestion(
            question: "次のうち、損益分岐点分析の前提条件として適切でないものはどれですか？",
            choices: [
                "固定費は一定である",
                "変動費は売上高に比例する",
                "売上高は一定の販売価格で決まる",
                "全ての費用は直接費として計上される"
            ],
            correctAnswerIndex: 3,
            explanation: "損益分岐点分析では、費用は固定費と変動費に分けられ、全ての費用が直接費として計上されるわけではありません。"
        ),

        QuizQuestion(
            question: "管理会計におけるROI（投資利益率）の計算式として正しいものはどれですか？",
            choices: [
                "営業利益 / 売上高",
                "営業利益 / 総資産",
                "純利益 / 売上高",
                "純利益 / 自己資本"
            ],
            correctAnswerIndex: 1,
            explanation: "ROI（投資利益率）は、営業利益を総資産で割ることで計算されます。"
        ),
        QuizQuestion(
            question: "次のうち、仕掛品勘定に含まれないものはどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "製造間接費",
                "販売費"
            ],
            correctAnswerIndex: 3,
            explanation: "仕掛品勘定には、直接材料費、直接労務費、製造間接費が含まれますが、販売費は含まれません。"
        ),

        QuizQuestion(
            question: "変動費率の計算に必要な要素はどれですか？",
            choices: [
                "総変動費と固定費",
                "総変動費と売上高",
                "総固定費と売上高",
                "変動費と製造原価"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費率は、総変動費を売上高で割ることで計算されます。"
        ),

        QuizQuestion(
            question: "次のうち、固定費に該当するものはどれですか？",
            choices: [
                "原材料費",
                "直接労務費",
                "減価償却費",
                "運送費"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費は、生産量に関係なく一定の費用であり、減価償却費が該当します。"
        ),

        QuizQuestion(
            question: "製造間接費の実際発生額と予定配賦額との差異を何と呼びますか？",
            choices: [
                "変動費差異",
                "配賦差異",
                "能率差異",
                "価格差異"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費の実際発生額と予定配賦額との差異は、配賦差異と呼ばれます。"
        ),

        QuizQuestion(
            question: "次のうち、直接原価計算において製品原価に含まれるのはどれですか？",
            choices: [
                "固定製造間接費",
                "変動製造間接費",
                "販売費及び一般管理費",
                "資本コスト"
            ],
            correctAnswerIndex: 1,
            explanation: "直接原価計算では、変動製造間接費が製品原価に含まれます。固定製造間接費は期間費用として扱われます。"
        ),
        QuizQuestion(
            question: "原価計算における標準直接労務費の計算に必要な情報はどれですか？",
            choices: [
                "標準労務時間と標準労務賃率",
                "標準労務時間と実際労務賃率",
                "実際労務時間と標準労務賃率",
                "実際労務時間と実際労務賃率"
            ],
            correctAnswerIndex: 0,
            explanation: "標準直接労務費は、標準労務時間と標準労務賃率を基に計算されます。"
        ),

        QuizQuestion(
            question: "管理会計において、バランスト・スコアカードの4つの視点に含まれないものはどれですか？",
            choices: [
                "財務の視点",
                "顧客の視点",
                "内部プロセスの視点",
                "法務の視点"
            ],
            correctAnswerIndex: 3,
            explanation: "バランスト・スコアカードの4つの視点は、財務の視点、顧客の視点、内部プロセスの視点、学習と成長の視点です。法務の視点は含まれません。"
        ),

        QuizQuestion(
            question: "予算管理におけるフレキシブル・バジェットの特徴として正しいものはどれですか？",
            choices: [
                "固定的な予算を設定する",
                "活動量の変化に応じて予算を調整する",
                "期間の終わりにのみ予算を設定する",
                "予算と実績の差異を無視する"
            ],
            correctAnswerIndex: 1,
            explanation: "フレキシブル・バジェットは、活動量の変化に応じて予算を調整する特徴があります。"
        ),

        QuizQuestion(
            question: "次のうち、原価計算の基本的な手法として正しいものはどれですか？",
            choices: [
                "直接原価計算",
                "税効果会計",
                "キャッシュフロー計算",
                "利益剰余計算"
            ],
            correctAnswerIndex: 0,
            explanation: "原価計算の基本的な手法の一つは、直接原価計算です。"
        ),

        QuizQuestion(
            question: "管理会計において、活動基準原価計算 (ABC) の目的として正しいものはどれですか？",
            choices: [
                "活動ごとの原価を詳細に把握する",
                "原価の計算を簡素化する",
                "固定費を削減する",
                "製品の品質を向上させる"
            ],
            correctAnswerIndex: 0,
            explanation: "活動基準原価計算 (ABC) の目的は、活動ごとの原価を詳細に把握することです。"
        ),
        QuizQuestion(
            question: "次のうち、標準原価計算の目的として正しいものはどれですか？",
            choices: [
                "原価の削減",
                "製品の販売価格設定",
                "業績評価の基準",
                "在庫の評価"
            ],
            correctAnswerIndex: 2,
            explanation: "標準原価計算の目的の一つは、業績評価の基準として使用することです。"
        ),

        QuizQuestion(
            question: "管理会計におけるCVP分析の目的として正しいものはどれですか？",
            choices: [
                "会社の長期的戦略を策定するため",
                "会社の資金繰りを改善するため",
                "利益計画を策定するため",
                "財務諸表を作成するため"
            ],
            correctAnswerIndex: 2,
            explanation: "CVP分析の主な目的は、利益計画を策定するためです。"
        ),

        QuizQuestion(
            question: "次のうち、原価計算において直接費に該当するものはどれですか？",
            choices: [
                "工場の電気代",
                "製品の包装費",
                "製造作業員の賃金",
                "管理部門の人件費"
            ],
            correctAnswerIndex: 2,
            explanation: "直接費とは、特定の製品に直接関係する費用であり、製造作業員の賃金が該当します。"
        ),

        QuizQuestion(
            question: "損益分岐点分析において、損益分岐点を下げるためにはどうすればよいですか？",
            choices: [
                "固定費を増やす",
                "販売価格を下げる",
                "変動費を下げる",
                "製品の生産量を減らす"
            ],
            correctAnswerIndex: 2,
            explanation: "損益分岐点を下げるためには、変動費を下げることが効果的です。"
        ),

        QuizQuestion(
            question: "原価管理の目的として正しいものはどれですか？",
            choices: [
                "原価の計算を簡単にするため",
                "原価の削減と業績の改善を図るため",
                "製品の品質を向上させるため",
                "市場での競争力を維持するため"
            ],
            correctAnswerIndex: 1,
            explanation: "原価管理の主な目的は、原価の削減と業績の改善を図ることです。"
        ),
        QuizQuestion(
            question: "原価計算において、次のうち変動費に該当するものはどれですか？",
            choices: [
                "賃借料",
                "減価償却費",
                "原材料費",
                "役員報酬"
            ],
            correctAnswerIndex: 2,
            explanation: "変動費は生産量に応じて変動する費用であり、原材料費が該当します。"
        ),

        QuizQuestion(
            question: "標準原価計算において、材料費の差異を分析するために必要な情報はどれですか？",
            choices: [
                "標準材料単価と実際材料単価",
                "標準材料単価と標準材料使用量",
                "実際材料単価と実際材料使用量",
                "標準材料使用量と実際材料使用量"
            ],
            correctAnswerIndex: 0,
            explanation: "材料費の差異分析には、標準材料単価と実際材料単価の情報が必要です。"
        ),

        QuizQuestion(
            question: "製造間接費の予定配賦率を計算するために必要な要素はどれですか？",
            choices: [
                "予定製造間接費と実際製造間接費",
                "予定製造間接費と予定操業度",
                "実際製造間接費と実際操業度",
                "予定製造間接費と実際操業度"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費の予定配賦率は、予定製造間接費を予定操業度で割ることで計算されます。"
        ),

        QuizQuestion(
            question: "次のうち、管理会計の目的として適切なものはどれですか？",
            choices: [
                "財務諸表の作成",
                "会社の戦略的意思決定の支援",
                "税務申告の準備",
                "会社の法的遵守の確認"
            ],
            correctAnswerIndex: 1,
            explanation: "管理会計は、会社の戦略的意思決定を支援するための内部報告を目的としています。"
        ),

        QuizQuestion(
            question: "部門別原価計算において、部門共通費の配賦基準として適切なものはどれですか？",
            choices: [
                "売上高",
                "製造時間",
                "労働時間",
                "部門別の直接費"
            ],
            correctAnswerIndex: 3,
            explanation: "部門共通費は、各部門の直接費に基づいて配賦されるのが一般的です。"
        ),
        QuizQuestion(
            question: "原価計算において、製品原価に含まれないものはどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "製造間接費",
                "販売費及び一般管理費"
            ],
            correctAnswerIndex: 3,
            explanation: "製品原価には直接材料費、直接労務費、製造間接費が含まれますが、販売費及び一般管理費は含まれません。"
        ),

        QuizQuestion(
            question: "次のうち、直接原価計算の特徴として正しいものはどれですか？",
            choices: [
                "全ての製造原価を製品原価に含める",
                "変動費のみを製品原価に含める",
                "固定費のみを製品原価に含める",
                "販売費及び一般管理費を製品原価に含める"
            ],
            correctAnswerIndex: 1,
            explanation: "直接原価計算では、変動費のみを製品原価に含めます。固定費は期間費用として扱われます。"
        ),

        QuizQuestion(
            question: "製品の標準原価を計算する際に使用される標準とは何ですか？",
            choices: [
                "実際の製造原価",
                "過去の平均原価",
                "目標とする効率的な製造原価",
                "市場価格"
            ],
            correctAnswerIndex: 2,
            explanation: "標準原価計算では、効率的な製造活動を基にした目標原価を使用します。"
        ),

        QuizQuestion(
            question: "原価計算における副産物の処理方法として正しいものはどれですか？",
            choices: [
                "副産物の販売収入を主製品の原価から控除する",
                "副産物の製造原価を主製品の原価に加算する",
                "副産物の製造原価を販売費に含める",
                "副産物の製造原価を費用として計上する"
            ],
            correctAnswerIndex: 0,
            explanation: "副産物の販売収入は通常、主製品の原価から控除されます。"
        ),

        QuizQuestion(
            question: "管理会計において、予算の達成度を評価するために使用される分析手法はどれですか？",
            choices: [
                "CVP分析",
                "差異分析",
                "キャッシュフロー分析",
                "財務諸表分析"
            ],
            correctAnswerIndex: 1,
            explanation: "管理会計では、予算と実績の差異を分析する差異分析が使用されます。"
        ),
        QuizQuestion(
            question: "製品Aの直接材料費は10,000円、直接労務費は20,000円、製造間接費は5,000円です。製品Aの原価はいくらですか？",
            choices: [
                "30,000円",
                "35,000円",
                "25,000円",
                "15,000円"
            ],
            correctAnswerIndex: 1,
            explanation: "製品Aの原価は、直接材料費10,000円、直接労務費20,000円、製造間接費5,000円の合計である35,000円です。"
        ),

        QuizQuestion(
            question: "製造間接費の配賦基準として適切なのはどれですか？",
            choices: [
                "製品の売上高",
                "直接材料費",
                "直接労務時間",
                "完成品の数量"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費は、通常、直接労務時間を基準にして配賦されます。"
        ),

        QuizQuestion(
            question: "固定費と変動費の違いとして正しいものはどれですか？",
            choices: [
                "固定費は生産量に比例して変動する費用、変動費は一定の費用",
                "固定費は一定の費用、変動費は生産量に比例して変動する費用",
                "固定費も変動費も生産量に比例して変動する費用",
                "固定費も変動費も一定の費用"
            ],
            correctAnswerIndex: 1,
            explanation: "固定費は生産量に関係なく一定の費用であり、変動費は生産量に比例して変動する費用です。"
        ),

        QuizQuestion(
            question: "次のうち、原価計算の目的として適切でないものはどれですか？",
            choices: [
                "製品の価格設定のため",
                "在庫評価のため",
                "利益計算のため",
                "従業員の評価のため"
            ],
            correctAnswerIndex: 3,
            explanation: "原価計算の主な目的は、製品の価格設定、在庫評価、利益計算ですが、従業員の評価は直接の目的ではありません。"
        ),

        QuizQuestion(
            question: "CVP分析において、損益分岐点の売上高を計算するために必要な要素はどれですか？",
            choices: [
                "変動費率と固定費",
                "固定費と直接材料費",
                "売上高と直接労務費",
                "販売価格と直接材料費"
            ],
            correctAnswerIndex: 0,
            explanation: "損益分岐点の売上高は、変動費率と固定費を使用して計算されます。"
        )
    ] + ReviewedBookkeeping2026Questions.grade2CostOverhead + ChatGPTBookkeeping2026Questions.grade2CostOverhead
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(
            initialValue: (quizBeginnerList + grade2CostElementsOverheadQuestions).shuffled()
        )
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .appliedManagement, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizAppliedManagementListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizAppliedManagementListView(isPresenting: .constant(false))
    }
}
