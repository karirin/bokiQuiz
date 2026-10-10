//
//  QuizInfoManagementListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizInfoManagementListView: View {
    @Binding var isPresenting: Bool
    let isInfiniteMode: Bool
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
            question: "原価計算における『直接労務費』の例として最も適切なのは次のうちどれですか？",
            choices: [
                "工場の清掃スタッフの賃金",
                "営業部門のスタッフの賃金",
                "製品を組み立てる作業員の賃金",
                "事務スタッフの賃金"
            ],
            correctAnswerIndex: 2,
            explanation: "製品を組み立てる作業員の賃金は直接労務費の例です。"
        ),
        QuizQuestion(
            question: "損益分岐点分析において、損益分岐点を下げるために最も効果的な方法は次のうちどれですか？",
            choices: [
                "売上高を増やす",
                "固定費を削減する",
                "変動費を増やす",
                "製品の価格を下げる"
            ],
            correctAnswerIndex: 1,
            explanation: "固定費を削減することで損益分岐点を下げることができます。"
        ),
        QuizQuestion(
            question: "管理会計における『予算差異』とは次のうちどれですか？",
            choices: [
                "予算と実際の支出の差",
                "予算と売上高の差",
                "予算と利益の差",
                "予算と固定費の差"
            ],
            correctAnswerIndex: 0,
            explanation: "予算差異とは、予算と実際の支出の差を指します。"
        ),
        QuizQuestion(
            question: "製造原価の内訳に含まれないものは次のうちどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "製造間接費",
                "販売費"
            ],
            correctAnswerIndex: 3,
            explanation: "製造原価には、直接材料費、直接労務費、製造間接費が含まれ、販売費は含まれません。"
        ),
        QuizQuestion(
            question: "原価計算における『限界利益』の計算式は次のうちどれですか？",
            choices: [
                "売上高 - 変動費",
                "売上高 - 固定費",
                "売上高 - 売上原価",
                "売上高 - 販売費及び一般管理費"
            ],
            correctAnswerIndex: 0,
            explanation: "限界利益は、売上高から変動費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "管理会計における原価管理の主な目的は次のうちどれですか？",
            choices: [
                "財務諸表の作成",
                "税務申告の準備",
                "経営者の意思決定支援",
                "監査の実施"
            ],
            correctAnswerIndex: 2,
            explanation: "管理会計における原価管理の主な目的は、経営者の意思決定を支援することです。"
        ),
        QuizQuestion(
            question: "製造業における『直接材料費』の例として最も適切なのは次のうちどれですか？",
            choices: [
                "工場の賃貸料",
                "製品の部品代",
                "営業部門の人件費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 1,
            explanation: "製品の部品代は直接材料費の一例です。"
        ),
        QuizQuestion(
            question: "固定費の特性として正しいものは次のうちどれですか？",
            choices: [
                "生産量に比例して変動する",
                "一定の期間にわたり変動しない",
                "売上高に応じて変動する",
                "市場価格に基づいて変動する"
            ],
            correctAnswerIndex: 1,
            explanation: "固定費は、一定の期間にわたり変動しない費用です。"
        ),
        QuizQuestion(
            question: "変動費の特性として正しいものは次のうちどれですか？",
            choices: [
                "生産量に比例して変動する",
                "一定の期間にわたり変動しない",
                "売上高に応じて変動する",
                "市場価格に基づいて変動する"
            ],
            correctAnswerIndex: 0,
            explanation: "変動費は、生産量に比例して変動する費用です。"
        ),
        QuizQuestion(
            question: "製造間接費に該当するのは次のうちどれですか？",
            choices: [
                "製品の原材料費",
                "工場の光熱費",
                "販売手数料",
                "広告宣伝費"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費には、工場の光熱費などが含まれます。"
        ),
        QuizQuestion(
            question: "製造原価の計算に含まれる項目は次のうちどれですか？",
            choices: [
                "広告宣伝費",
                "直接材料費",
                "販売手数料",
                "事務所賃貸料"
            ],
            correctAnswerIndex: 1,
            explanation: "製造原価には、直接材料費、直接労務費、製造間接費が含まれます。"
        ),
        QuizQuestion(
            question: "製造業における原価計算の目的は次のうちどれですか？",
            choices: [
                "税金の計算を簡素化する",
                "製品の適正な原価を算定する",
                "販売戦略を決定する",
                "株主への報告を行う"
            ],
            correctAnswerIndex: 1,
            explanation: "製造業における原価計算の主な目的は、製品の適正な原価を算定することです。"
        ),
        QuizQuestion(
            question: "製造間接費の配賦において最も一般的な基準は次のうちどれですか？",
            choices: [
                "売上高",
                "機械稼働時間",
                "広告費",
                "市場シェア"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費の配賦には、機械稼働時間が一般的に使用されます。"
        ),
        QuizQuestion(
            question: "損益分岐点分析の目的は次のうちどれですか？",
            choices: [
                "利益の最大化を図る",
                "製品の品質を向上させる",
                "コスト削減策を見つける",
                "売上高が費用と等しくなる点を見つける"
            ],
            correctAnswerIndex: 3,
            explanation: "損益分岐点分析の目的は、売上高が費用と等しくなる点を見つけることです。"
        ),
        QuizQuestion(
            question: "変動費の例として最も適切なのは次のうちどれですか？",
            choices: [
                "工場の固定賃借料",
                "製品の直接材料費",
                "経営者の報酬",
                "事務所の維持費"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費の例として、製品の直接材料費が最も適切です。生産量に応じて変動する費用です。"
        ),
        QuizQuestion(
            question: "管理会計の主な目的は次のうちどれですか？",
            choices: [
                "財務諸表の作成",
                "経営者の意思決定支援",
                "税務申告の準備",
                "監査の実施"
            ],
            correctAnswerIndex: 1,
            explanation: "管理会計の主な目的は、経営者の意思決定を支援することです。"
        ),
        QuizQuestion(
            question: "原価計算において、『固定費』とは次のうちどれですか？",
            choices: [
                "生産量に比例して変動する費用",
                "生産量に関係なく一定の費用",
                "売上高に比例して変動する費用",
                "市場価格に応じて変動する費用"
            ],
            correctAnswerIndex: 1,
            explanation: "固定費とは、生産量に関係なく一定の費用を指します。"
        ),
        QuizQuestion(
            question: "製造業における『間接労務費』の例として最も適切なのは次のうちどれですか？",
            choices: [
                "製造ラインで働く作業員の賃金",
                "工場の清掃スタッフの賃金",
                "営業スタッフの賃金",
                "事務所の管理スタッフの賃金"
            ],
            correctAnswerIndex: 1,
            explanation: "間接労務費は、製造過程に間接的に関わる労務費を指し、工場の清掃スタッフの賃金が該当します。"
        ),
        QuizQuestion(
            question: "標準原価計算において、『標準原価』を設定する主な目的は次のうちどれですか？",
            choices: [
                "実際原価を記録するため",
                "原価管理と業績評価を行うため",
                "市場調査を行うため",
                "財務諸表を作成するため"
            ],
            correctAnswerIndex: 1,
            explanation: "標準原価を設定する主な目的は、原価管理と業績評価を行うためです。"
        ),
        QuizQuestion(
            question: "損益計算書における『売上総利益』の計算方法は次のうちどれですか？",
            choices: [
                "売上高 - 売上原価",
                "売上高 - 販売費",
                "売上高 - 一般管理費",
                "売上高 - 変動費"
            ],
            correctAnswerIndex: 0,
            explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "製造間接費の配賦基準として一般的に用いられるものは次のうちどれですか？",
            choices: [
                "販売数量",
                "機械稼働時間",
                "原材料費",
                "広告費"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費の配賦基準として、機械稼働時間が一般的に用いられます。"
        ),
        QuizQuestion(
            question: "管理会計の一環として、部門別損益計算書の作成を行う理由は次のうちどれですか？",
            choices: [
                "各部門の業績を評価するため",
                "全社の税務申告を簡素化するため",
                "監査のための資料を準備するため",
                "市場シェアを拡大するため"
            ],
            correctAnswerIndex: 0,
            explanation: "部門別損益計算書の作成は、各部門の業績を評価するために行います。"
        ),
        QuizQuestion(
            question: "予算差異の分析において、差異が生じる主な原因は次のうちどれですか？",
            choices: [
                "市場の競争状況の変化",
                "予算の立て方の違い",
                "実際の経済状況の変動",
                "以上のすべて"
            ],
            correctAnswerIndex: 3,
            explanation: "予算差異の原因には、市場の競争状況の変化、予算の立て方の違い、実際の経済状況の変動などが含まれます。"
        ),
        QuizQuestion(
            question: "損益分岐点の分析において、固定費が高い場合の影響は次のうちどれですか？",
            choices: [
                "損益分岐点が低くなる",
                "損益分岐点が高くなる",
                "変動費が減少する",
                "売上高が増加する"
            ],
            correctAnswerIndex: 1,
            explanation: "固定費が高い場合、損益分岐点が高くなります。"
        ),
        QuizQuestion(
            question: "原価計算における『直接費』の特徴は次のうちどれですか？",
            choices: [
                "製品に直接関連する費用",
                "間接的に製品に関連する費用",
                "製品の販売に関連する費用",
                "企業全体の運営に関連する費用"
            ],
            correctAnswerIndex: 0,
            explanation: "直接費は、製品に直接関連する費用を指します。"
        ),
        QuizQuestion(
            question: "変動費の例として最も適切なのは次のうちどれですか？",
            choices: [
                "工場の賃借料",
                "直接材料費",
                "固定資産税",
                "減価償却費"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費の例として、直接材料費が最も適切です。生産量に応じて変動する費用です。"
        ),
        QuizQuestion(
            question: "管理会計における『バランスト・スコアカード』に含まれる視点として最も適切でないものは次のうちどれですか？",
            choices: [
                "財務の視点",
                "顧客の視点",
                "内部プロセスの視点",
                "市場のシェアの視点"
            ],
            correctAnswerIndex: 3,
            explanation: "バランスト・スコアカードは、財務、顧客、内部プロセス、学習と成長の視点で構成されます。市場のシェアの視点は含まれません。"
        ),
        QuizQuestion(
            question: "固定費の特徴は次のうちどれですか？",
            choices: [
                "生産量に関係なく一定である",
                "生産量に比例して変動する",
                "売上高に比例して変動する",
                "短期間で変動する"
            ],
            correctAnswerIndex: 0,
            explanation: "固定費は、生産量に関係なく一定である費用を指します。"
        ),
        QuizQuestion(
            question: "直接労務費に含まれるのは次のうちどれですか？",
            choices: [
                "工場で働く作業員の賃金",
                "管理部門のスタッフの給与",
                "営業部門のスタッフの給与",
                "役員報酬"
            ],
            correctAnswerIndex: 0,
            explanation: "直接労務費には、工場で働く作業員の賃金が含まれます。"
        ),
        QuizQuestion(
            question: "原価計算において、『限界利益』とは次のうちどれですか？",
            choices: [
                "売上高から固定費を差し引いた額",
                "売上高から変動費を差し引いた額",
                "売上高から売上原価を差し引いた額",
                "売上高から販売費及び一般管理費を差し引いた額"
            ],
            correctAnswerIndex: 1,
            explanation: "限界利益は、売上高から変動費を差し引いた額を指します。"
        ),
        QuizQuestion(
            question: "製造原価の内訳に含まれるものは次のうちどれですか？",
            choices: [
                "販売費及び一般管理費",
                "直接材料費",
                "広告宣伝費",
                "役員報酬"
            ],
            correctAnswerIndex: 1,
            explanation: "製造原価の内訳には、直接材料費、直接労務費、製造間接費が含まれます。"
        ),
        QuizQuestion(
            question: "原価計算における限界利益の計算式は次のうちどれですか？",
            choices: [
                "売上高 - 変動費",
                "売上高 - 固定費",
                "売上高 - 売上原価",
                "売上高 - 販売費及び一般管理費"
            ],
            correctAnswerIndex: 0,
            explanation: "限界利益は、売上高から変動費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "製造間接費の配賦において、適切な基準を選ぶ理由は次のうちどれですか？",
            choices: [
                "配賦基準が簡単だから",
                "配賦基準が経済的だから",
                "配賦基準が公正で合理的だから",
                "配賦基準が伝統的だから"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費の配賦基準は、公正で合理的な基準を選ぶことが重要です。"
        ),
        QuizQuestion(
            question: "原価管理の目的として最も適切なものは次のうちどれですか？",
            choices: [
                "利益の最大化",
                "売上高の増加",
                "コストの削減",
                "市場シェアの拡大"
            ],
            correctAnswerIndex: 2,
            explanation: "原価管理の主な目的は、コストの削減です。"
        ),
        QuizQuestion(
            question: "予算管理において、実際の業績と予算との差異を分析することの重要性は次のうちどれですか？",
            choices: [
                "予算の修正を行うため",
                "業績評価を行うため",
                "資金調達を行うため",
                "会計監査を行うため"
            ],
            correctAnswerIndex: 1,
            explanation: "予算管理において、実際の業績と予算との差異を分析することは、業績評価を行うために重要です。"
        ),
        QuizQuestion(
            question: "予算実績差異の分析において、差異の原因として最も考えられないものは次のうちどれですか？",
            choices: [
                "販売価格の変動",
                "生産量の変動",
                "予算編成のミス",
                "従業員の転勤"
            ],
            correctAnswerIndex: 3,
            explanation: "予算実績差異の分析において、従業員の転勤は直接的な原因として考えられません。"
        ),
        QuizQuestion(
            question: "直接費と間接費の違いとして最も適切な説明は次のうちどれですか？",
            choices: [
                "直接費は製品に直接関連する費用であり、間接費は製造過程全体に関連する費用である",
                "直接費は変動費であり、間接費は固定費である",
                "直接費は製品の販売に関連する費用であり、間接費は製造に関連する費用である",
                "直接費は短期的な費用であり、間接費は長期的な費用である"
            ],
            correctAnswerIndex: 0,
            explanation: "直接費は製品に直接関連する費用であり、間接費は製造過程全体に関連する費用です。"
        ),
        QuizQuestion(
            question: "標準原価計算において、標準原価を設定する際に最も重要な要素は次のうちどれですか？",
            choices: [
                "市場の競争状況",
                "過去の実績データ",
                "企業のブランド価値",
                "従業員の満足度"
            ],
            correctAnswerIndex: 1,
            explanation: "標準原価を設定する際には、過去の実績データが最も重要な要素となります。"
        ),
        QuizQuestion(
            question: "変動費の総額は次のうちどのように変動しますか？",
            choices: [
                "生産量に関係なく一定",
                "生産量に比例して変動",
                "販売量に比例して変動",
                "経済状況に応じて変動"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費の総額は生産量に比例して変動します。"
        ),
        QuizQuestion(
            question: "管理会計において、コストセンターの役割は次のうちどれですか？",
            choices: [
                "売上の最大化を図る",
                "コストの管理と削減を図る",
                "資金調達を行う",
                "製品開発を行う"
            ],
            correctAnswerIndex: 1,
            explanation: "コストセンターは、コストの管理と削減を主な役割としています。"
        ),
        QuizQuestion(
            question: "直接労務費の例として最も適切なのは次のうちどれですか？",
            choices: [
                "工場で働く作業員の賃金",
                "営業部門のスタッフの給与",
                "間接材料費",
                "事務所の賃借料"
            ],
            correctAnswerIndex: 0,
            explanation: "直接労務費は、製品の製造に直接関与する作業員の賃金を指します。"
        ),
        QuizQuestion(
            question: "製造原価の構成要素に含まれないものは次のうちどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "販売費",
                "製造間接費"
            ],
            correctAnswerIndex: 2,
            explanation: "製造原価は、直接材料費、直接労務費、製造間接費から構成され、販売費は含まれません。"
        ),
        QuizQuestion(
            question: "原価計算において、直接費とはどのような費用を指しますか？",
            choices: [
                "製品の製造に直接関わる費用",
                "企業全体の運営にかかる費用",
                "製品の販売にかかる費用",
                "広告宣伝費"
            ],
            correctAnswerIndex: 0,
            explanation: "直接費とは、製品の製造に直接関わる費用を指します。"
        ),
        QuizQuestion(
            question: "固定費の例として最も適切なのは次のうちどれですか？",
            choices: [
                "原材料費",
                "販売手数料",
                "工場の賃借料",
                "配送料"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費は、生産量に関係なく一定の費用であり、工場の賃借料が該当します。"
        ),
        QuizQuestion(
            question: "部門別原価計算において、部門費の配賦基準として適切なのは次のうちどれですか？",
            choices: [
                "売上高",
                "部門の面積",
                "部門の人件費",
                "部門の機械稼働時間"
            ],
            correctAnswerIndex: 3,
            explanation: "部門費の配賦基準として、部門の機械稼働時間が適切です。"
        ),
        QuizQuestion(
            question: "標準原価計算における差異分析の目的は次のうちどれですか？",
            choices: [
                "実際原価を計算する",
                "原価の計算を簡略化する",
                "標準原価と実際原価の差異を分析する",
                "財務諸表を作成する"
            ],
            correctAnswerIndex: 2,
            explanation: "差異分析の目的は、標準原価と実際原価の差異を分析することです。"
        ),
        QuizQuestion(
            question: "製造業において、間接材料費とは次のうちどれですか？",
            choices: [
                "製品に直接組み込まれる材料費",
                "製造過程で使用されるが製品に直接組み込まれない材料費",
                "販売のために必要な材料費",
                "運送費として計上される材料費"
            ],
            correctAnswerIndex: 1,
            explanation: "間接材料費は製造過程で使用されるが、製品に直接組み込まれない材料費です。"
        ),
        QuizQuestion(
            question: "経営者が原価管理を行う際に最も重視する指標は次のうちどれですか？",
            choices: [
                "売上高",
                "利益率",
                "原価率",
                "投資回収率"
            ],
            correctAnswerIndex: 2,
            explanation: "経営者は原価管理を行う際に、原価率を重視します。"
        ),
        QuizQuestion(
            question: "損益分岐点分析において、損益分岐点とは何ですか？",
            choices: [
                "利益が最大になる売上高",
                "売上高と費用が等しくなる売上高",
                "固定費が変動費を上回る売上高",
                "費用が最小になる売上高"
            ],
            correctAnswerIndex: 1,
            explanation: "損益分岐点とは、売上高と費用が等しくなる売上高を指します。"
        ),
        QuizQuestion(
            question: "管理会計のツールの一つであるバランスト・スコアカードに含まれない視点は次のうちどれですか？",
            choices: [
                "財務の視点",
                "顧客の視点",
                "内部プロセスの視点",
                "市場シェアの視点"
            ],
            correctAnswerIndex: 3,
            explanation: "バランスト・スコアカードは、財務、顧客、内部プロセス、学習と成長の視点から構成されています。市場シェアの視点は含まれません。"
        ),
        QuizQuestion(
            question: "予算編成の目的として最も適切なものは次のうちどれですか？",
            choices: [
                "財務諸表の作成",
                "税務申告の準備",
                "経営計画の策定",
                "会計監査の実施"
            ],
            correctAnswerIndex: 2,
            explanation: "予算編成は、経営計画の策定を目的としています。"
        ),
        QuizQuestion(
            question: "減価償却費を計算するために必要な情報は次のうちどれですか？",
            choices: [
                "取得原価、耐用年数、残存価値",
                "販売価格、販売数量、売上原価",
                "購入価格、保管費用、運搬費",
                "市場価格、需要予測、供給予測"
            ],
            correctAnswerIndex: 0,
            explanation: "減価償却費を計算するためには、取得原価、耐用年数、残存価値が必要です。"
        ),
        QuizQuestion(
            question: "標準原価計算における「標準原価」とは何ですか？",
            choices: [
                "実際に発生した原価",
                "予算に基づいて設定された原価",
                "市場価格に基づいて設定された原価",
                "固定費と変動費の合計原価"
            ],
            correctAnswerIndex: 1,
            explanation: "標準原価とは、予算に基づいて設定された原価です。"
        ),
        QuizQuestion(
            question: "配賦基準の選定において考慮すべき要因は次のうちどれですか？",
            choices: [
                "企業のブランド価値",
                "製品の売上高",
                "配賦基準の公平性と合理性",
                "製品のデザイン"
            ],
            correctAnswerIndex: 2,
            explanation: "配賦基準の選定では、公平性と合理性が重要な要因です。"
        ),
        QuizQuestion(
            question: "変動費と固定費の違いとして最も適切なものは次のうちどれですか？",
            choices: [
                "変動費は生産量に関係なく一定であり、固定費は生産量に比例して変動する",
                "変動費は生産量に比例して変動し、固定費は生産量に関係なく一定である",
                "変動費は短期的に固定され、固定費は長期的に変動する",
                "変動費は管理費に含まれ、固定費は販売費に含まれる"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費は生産量に比例して変動し、固定費は生産量に関係なく一定であるため、この違いが最も適切です。"
        ),
        QuizQuestion(
            question: "直接材料費として計上されるべき金額は次のうちどれですか？",
            choices: [
                "間接材料費",
                "製造間接費",
                "直接材料費",
                "販売費"
            ],
            correctAnswerIndex: 2,
            explanation: "直接材料費は製品の製造に直接かかる材料費を指します。"
        ),
        QuizQuestion(
            question: "製造間接費の配賦基準として一般的に使用されるのはどれですか？",
            choices: [
                "機械稼働時間",
                "販売数量",
                "製品の重さ",
                "原材料の価格"
            ],
            correctAnswerIndex: 0,
            explanation: "製造間接費は通常、機械稼働時間を基準に配賦されます。"
        ),
        QuizQuestion(
            question: "変動費の特徴は次のうちどれですか？",
            choices: [
                "生産量に関係なく一定",
                "生産量に比例して変動",
                "固定費と同じ扱い",
                "売上に関係なく一定"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費は生産量に比例して変動します。"
        ),
        QuizQuestion(
            question: "固定費の例として最も適切なのは次のうちどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "機械の減価償却費",
                "販売手数料"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費の例として、機械の減価償却費が挙げられます。これは生産量に関係なく一定の費用です。"
        ),
        QuizQuestion(
            question: "損益計算書において、営業利益を求めるために必要な項目は次のうちどれですか？",
            choices: [
                "売上高と売上原価",
                "売上高と販管費",
                "売上総利益と販管費",
                "売上総利益と固定費"
            ],
            correctAnswerIndex: 2,
            explanation: "営業利益は、売上総利益から販管費を差し引いて求めます。"
        ),
        QuizQuestion(
            question: "製品Bの原価計算において、直接材料費が300円、直接労務費が200円、製造間接費が150円かかっています。製品Bの総原価はどれですか？",
            choices: [
                "600円",
                "650円",
                "700円",
                "750円"
            ],
            correctAnswerIndex: 1,
            explanation: "製品Bの総原価は直接材料費300円、直接労務費200円、製造間接費150円を合計した650円です。"
        ),
        QuizQuestion(
            question: "管理会計の目的の一つはどれですか？",
            choices: [
                "税務申告書の作成",
                "財務諸表の作成",
                "経営者の意思決定支援",
                "監査の実施"
            ],
            correctAnswerIndex: 2,
            explanation: "管理会計の主な目的の一つは、経営者の意思決定を支援することです。"
        ),
        QuizQuestion(
            question: "原価計算における製造間接費の配賦基準として適切なのはどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "機械稼働時間",
                "売上高"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費は通常、機械稼働時間や直接労務費などの基準に基づいて配賦されます。"
        ),
        QuizQuestion(
            question: "標準原価計算において、実際原価と標準原価の差異を何と呼びますか？",
            choices: [
                "原価差異",
                "予算差異",
                "利益差異",
                "製造差異"
            ],
            correctAnswerIndex: 0,
            explanation: "標準原価計算では、実際原価と標準原価の差異を原価差異と呼びます。"
        ),
        QuizQuestion(
            question: "次のうち、原価計算の目的として適切でないものはどれですか？",
            choices: [
                "製品の原価を算定する",
                "経営計画の策定",
                "税務申告書の作成",
                "コスト管理のためのデータ提供"
            ],
            correctAnswerIndex: 2,
            explanation: "原価計算の目的には、製品の原価算定やコスト管理のためのデータ提供が含まれますが、税務申告書の作成は含まれません。"
        )
    ] + ReviewedBookkeeping2026Questions.grade2CostManagement + ChatGPTBookkeeping2026Questions.grade2CostManagement
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>, isInfiniteMode: Bool = false) {
        _isPresenting = isPresenting
        self.isInfiniteMode = isInfiniteMode
        _shuffledQuizList = State(initialValue: quizBeginnerList.shuffled())
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .infoManagement, isInfiniteMode: isInfiniteMode, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizInfoManagementListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizInfoManagementListView(isPresenting: .constant(false))
    }
}
