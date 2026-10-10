//
//  QuizAppliedTechnologyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizAppliedTechnologyListView: View {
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
          question: "仕訳で「借方：仕入、貸方：買掛金」となる取引はどれですか？",
          choices: [
            "商品を仕入れて現金で支払った",
            "商品を仕入れて掛けで支払った",
            "商品を売上げて現金で受け取った",
            "商品を売上げて掛けで受け取った"
          ],
          correctAnswerIndex: 1,
          explanation: "「借方：仕入、貸方：買掛金」は、商品を仕入れて掛けで支払ったときの仕訳です。"
        ),
        QuizQuestion(
          question: "当期純利益を計算するために必要な項目はどれですか？",
          choices: [
            "売上高、売上原価、営業利益、法人税等",
            "売上高、売上原価、仕入、現金",
            "売上高、売掛金、仕入、法人税等",
            "売上高、売上原価、営業外収益、営業外費用"
          ],
          correctAnswerIndex: 0,
          explanation: "当期純利益を計算するためには、売上高、売上原価、営業利益、法人税等を考慮する必要があります。"
        ),
        QuizQuestion(
          question: "固定資産税はどの勘定科目に分類されますか？",
          choices: [
            "費用",
            "資産",
            "負債",
            "収益"
          ],
          correctAnswerIndex: 0,
          explanation: "固定資産税は費用として分類されます。"
        ),
        QuizQuestion(
          question: "仕訳で「借方：現金、貸方：売掛金」となる取引はどれですか？",
          choices: [
            "商品を現金で売り上げた",
            "商品を掛けで売り上げた",
            "売掛金を現金で回収した",
            "買掛金を現金で支払った"
          ],
          correctAnswerIndex: 2,
          explanation: "「借方：現金、貸方：売掛金」は、売掛金を現金で回収したときの仕訳です。"
        ),
        QuizQuestion(
          question: "決算日における未払法人税等の処理として適切なものはどれですか？",
          choices: [
            "未払法人税等を費用として計上する",
            "未払法人税等を収益として計上する",
            "未払法人税等を負債として計上する",
            "未払法人税等を資産として計上する"
          ],
          correctAnswerIndex: 2,
          explanation: "未払法人税等は負債として計上されます。"
        ),
        QuizQuestion(
          question: "企業の利益計画において重要な役割を果たすのはどれですか？",
          choices: [
            "売上予測",
            "資産管理",
            "負債管理",
            "現金管理"
          ],
          correctAnswerIndex: 0,
          explanation: "利益計画には、売上予測が重要な役割を果たします。"
        ),
        QuizQuestion(
          question: "未払費用の決算整理仕訳として正しいものはどれですか？",
          choices: [
            "未払費用 / 現金",
            "現金 / 未払費用",
            "費用 / 未払費用",
            "未払費用 / 費用"
          ],
          correctAnswerIndex: 2,
          explanation: "未払費用の決算整理仕訳は、費用を借方に、未払費用（負債）を貸方に計上します。"
        ),
        QuizQuestion(
          question: "売上高から売上原価を差し引いた金額は何と呼ばれますか？",
          choices: [
            "営業利益",
            "経常利益",
            "売上総利益",
            "純利益"
          ],
          correctAnswerIndex: 2,
          explanation: "売上高から売上原価を差し引いた金額は売上総利益と呼ばれます。"
        ),
        QuizQuestion(
          question: "貸倒損失を計上する際の仕訳として正しいものはどれですか？",
          choices: [
            "貸倒損失 / 売掛金",
            "売掛金 / 貸倒損失",
            "貸倒損失 / 現金",
            "現金 / 貸倒損失"
          ],
          correctAnswerIndex: 0,
          explanation: "貸倒損失を計上する際は、貸倒損失を借方に、売掛金を貸方に計上します。"
        ),
        QuizQuestion(
          question: "決算日における棚卸資産の評価替えの目的として最も適切なものはどれですか？",
          choices: [
            "税金対策",
            "利益操作",
            "適正な財務状態の表示",
            "キャッシュフローの改善"
          ],
          correctAnswerIndex: 2,
          explanation: "棚卸資産の評価替えは、適正な財務状態を表示するために行います。"
        ),
        QuizQuestion(
          question: "減価償却費の計算方法で「定額法」とは何ですか？",
          choices: [
            "毎期同じ金額を減価償却費として計上する方法",
            "毎期増加する金額を減価償却費として計上する方法",
            "毎期減少する金額を減価償却費として計上する方法",
            "耐用年数に基づいて減価償却費を計上する方法"
          ],
          correctAnswerIndex: 0,
          explanation: "定額法は、毎期同じ金額を減価償却費として計上する方法です。"
        ),
        QuizQuestion(
          question: "営業外収益に含まれるものはどれですか？",
          choices: [
            "売上高",
            "受取利息",
            "仕入割引",
            "給与手当"
          ],
          correctAnswerIndex: 1,
          explanation: "営業外収益には受取利息が含まれます。売上高は営業収益、仕入割引は売上原価の控除項目、給与手当は費用に分類されます。"
        ),
        QuizQuestion(
          question: "決算整理仕訳として正しいものはどれですか？",
          choices: [
            "売掛金 / 売上",
            "仕入 / 買掛金",
            "減価償却費 / 減価償却累計額",
            "現金 / 売上"
          ],
          correctAnswerIndex: 2,
          explanation: "減価償却費は費用として計上し、減価償却累計額は資産の控除項目として計上します。"
        ),
        QuizQuestion(
          question: "有形固定資産の購入に関する支出をどのように処理するべきですか？",
          choices: [
            "費用として一括計上する",
            "資産として計上し、減価償却する",
            "負債として計上する",
            "収益として計上する"
          ],
          correctAnswerIndex: 1,
          explanation: "固定資産の購入に関する支出は資産として計上し、減価償却を通じて費用として計上します。"
        ),
        QuizQuestion(
          question: "仕訳で「現金 / 売上」となるのはどのような取引ですか？",
          choices: [
            "現金で商品を売り上げた",
            "現金で商品を仕入れた",
            "売掛金を現金で回収した",
            "前払金を現金で支払った"
          ],
          correctAnswerIndex: 0,
          explanation: "「現金 / 売上」は現金で商品を売り上げたときの仕訳です。"
        ),
        QuizQuestion(
          question: "財務諸表における「資本剰余金」に該当するものはどれですか？",
          choices: [
            "利益剰余金",
            "資本金",
            "株式申込証拠金",
            "株式払込剰余金"
          ],
          correctAnswerIndex: 3,
          explanation: "株式払込剰余金は資本剰余金に該当します。"
        ),
        QuizQuestion(
          question: "現在の日本の会計基準で、棚卸資産の評価方法として認められていないものはどれですか？",
          choices: [
            "先入先出法",
            "後入先出法",
            "総平均法",
            "移動平均法"
          ],
          correctAnswerIndex: 1,
          explanation: "後入先出法は、日本の棚卸資産の評価に関する会計基準では選択できる評価方法から削除されています。先入先出法、総平均法、移動平均法は認められています。"
        ),
        QuizQuestion(
          question: "法人税等を計上する際の仕訳として適切なものはどれですか？",
          choices: [
            "法人税等 / 現金",
            "法人税等 / 未払法人税等",
            "未払法人税等 / 法人税等",
            "現金 / 法人税等"
          ],
          correctAnswerIndex: 1,
          explanation: "法人税等を計上する際には、法人税等（費用）を借方に、未払法人税等（負債）を貸方に計上します。"
        ),
        QuizQuestion(
          question: "キャッシュフロー計算書の作成方法として正しいものはどれですか？",
          choices: [
            "営業活動、投資活動、財務活動の区分に分けて作成する",
            "資産の部、負債の部、純資産の部に分けて作成する",
            "収益と費用を直接法で計上する",
            "期末残高のみに基づいて作成する"
          ],
          correctAnswerIndex: 0,
          explanation: "キャッシュフロー計算書は、営業活動、投資活動、財務活動の区分に分けて作成します。"
        ),
        QuizQuestion(
          question: "株主資本等変動計算書において、純資産の部の変動要因として正しいものはどれですか？",
          choices: [
            "当期純利益の計上",
            "資産の減少",
            "負債の増加",
            "現金の支出"
          ],
          correctAnswerIndex: 0,
          explanation: "当期純利益の計上は、株主資本等変動計算書において純資産の部の変動要因となります。"
        ),
        QuizQuestion(
          question: "企業の支払利息の計上先として適切なものはどれですか？",
          choices: [
            "資産",
            "負債",
            "費用",
            "収益"
          ],
          correctAnswerIndex: 2,
          explanation: "支払利息は費用として計上されます。"
        ),
        QuizQuestion(
          question: "決算日における前払費用の処理として適切なものはどれですか？",
          choices: [
            "前払費用を資産として計上する",
            "前払費用を負債として計上する",
            "前払費用を収益として計上する",
            "前払費用を費用として計上する"
          ],
          correctAnswerIndex: 0,
          explanation: "前払費用は資産として計上し、実際に費用が発生したときに費用として認識します。"
        ),
        QuizQuestion(
          question: "貸倒引当金の戻入れを行う際の仕訳として適切なものはどれですか？",
          choices: [
            "貸倒引当金 / 費用",
            "収益 / 貸倒引当金",
            "貸倒引当金 / 収益",
            "費用 / 貸倒引当金"
          ],
          correctAnswerIndex: 2,
          explanation: "貸倒引当金の戻入れを行う際には、貸倒引当金（負債）を減少させ、収益を増加させる仕訳を行います。"
        ),
        QuizQuestion(
          question: "固定資産の購入に関する支出をどのように処理するべきですか？",
          choices: [
            "費用として一括計上する",
            "資産として計上し、減価償却する",
            "負債として計上する",
            "収益として計上する"
          ],
          correctAnswerIndex: 1,
          explanation: "固定資産の購入に関する支出は資産として計上し、減価償却を通じて費用として計上します。"
        ),
        QuizQuestion(
          question: "流動負債に該当しないものはどれですか？",
          choices: [
            "買掛金",
            "未払費用",
            "長期借入金",
            "短期借入金"
          ],
          correctAnswerIndex: 2,
          explanation: "長期借入金は固定負債に分類され、流動負債には該当しません。"
        ),
        QuizQuestion(
          question: "決算日における未収収益の処理として適切なものはどれですか？",
          choices: [
            "未収収益を収益として計上する",
            "未収収益を負債として計上する",
            "未収収益を資産として計上する",
            "未収収益を費用として計上する"
          ],
          correctAnswerIndex: 2,
          explanation: "未収収益は資産として計上し、収益が発生したときに収益として認識します。"
        ),
        QuizQuestion(
          question: "売掛金の回収に成功したときの仕訳として適切なものはどれですか？",
          choices: [
            "売掛金 / 現金",
            "現金 / 売掛金",
            "売掛金 / 売上",
            "売上 / 売掛金"
          ],
          correctAnswerIndex: 1,
          explanation: "売掛金の回収に成功したときは、現金（資産）を増加させ、売掛金（資産）を減少させる仕訳を行います。"
        ),
        QuizQuestion(
          question: "当期純利益が増加する要因として最も適切なものはどれですか？",
          choices: [
            "費用の増加",
            "収益の減少",
            "税金の増加",
            "収益の増加"
          ],
          correctAnswerIndex: 3,
          explanation: "当期純利益は収益の増加により増加します。"
        ),
        QuizQuestion(
          question: "決算整理後試算表において、資産の部に計上される項目として正しいものはどれですか？",
          choices: [
            "支払手形",
            "売掛金",
            "未払費用",
            "繰延税金負債"
          ],
          correctAnswerIndex: 1,
          explanation: "売掛金は資産の部に計上されます。他の選択肢は負債の部に計上されます。"
        ),
        QuizQuestion(
          question: "企業が発行する財務諸表のうち、企業の収益性を把握するために最も適したものはどれですか？",
          choices: [
            "貸借対照表",
            "損益計算書",
            "キャッシュフロー計算書",
            "株主資本等変動計算書"
          ],
          correctAnswerIndex: 1,
          explanation: "損益計算書は企業の収益性を把握するために最も適しています。"
        ),
        QuizQuestion(
          question: "仕入れた商品を売上原価として計上するためにはどのような仕訳が必要ですか？",
          choices: [
            "仕入 / 売掛金",
            "売掛金 / 仕入",
            "仕入 / 仕入債務",
            "売上原価 / 仕入"
          ],
          correctAnswerIndex: 3,
          explanation: "仕入れた商品を売上原価として計上するためには、仕入れを売上原価として振り替える仕訳が必要です。"
        ),
        QuizQuestion(
          question: "引当金の計上要件に該当するものはどれですか？",
          choices: [
            "将来の収益が確定していること",
            "過去に発生した費用の金額が確定していること",
            "将来の特定の費用や損失が当期以前の事象に起因し、発生の可能性が高く、金額を合理的に見積もれること",
            "将来の資産増加が見込まれること"
          ],
          correctAnswerIndex: 2,
          explanation: "引当金は、将来の特定の費用や損失が当期以前の事象に起因し、発生の可能性が高く、金額を合理的に見積もれる場合に、当期の負担に属する金額を計上します。"
        ),
        QuizQuestion(
          question: "当期純利益を計算するためにはどのような項目を考慮する必要がありますか？",
          choices: [
            "売上高 - 売上原価",
            "営業利益 + 営業外収益 - 営業外費用",
            "税引前当期純利益 - 法人税等",
            "すべての選択肢"
          ],
          correctAnswerIndex: 3,
          explanation: "当期純利益を計算するためには、売上高、売上原価、営業利益、営業外収益、営業外費用、税引前当期純利益、法人税等を考慮する必要があります。"
        ),
        QuizQuestion(
          question: "減価償却累計額の意味として正しいものはどれですか？",
          choices: [
            "資産の原価を超えた金額",
            "資産の取得原価から減価償却費を控除した金額",
            "資産の減価償却費の累積額",
            "資産の市場価値から減価償却費を控除した金額"
          ],
          correctAnswerIndex: 2,
          explanation: "減価償却累計額は、資産の減価償却費の累積額を指します。"
        ),
        QuizQuestion(
          question: "財務諸表において、流動負債に該当しないものはどれですか？",
          choices: [
            "支払手形",
            "短期借入金",
            "未払金",
            "長期借入金"
          ],
          correctAnswerIndex: 3,
          explanation: "長期借入金は流動負債ではなく固定負債に分類されます。他の選択肢はすべて流動負債に該当します。"
        ),
        QuizQuestion(
          question: "売上総利益の計算式として正しいものはどれですか？",
          choices: [
            "売上高 - 売上原価",
            "売上高 - 販売費",
            "売上高 - 一般管理費",
            "売上高 - 販売費及び一般管理費"
          ],
          correctAnswerIndex: 0,
          explanation: "売上総利益は売上高から売上原価を差し引いて計算します。"
        ),
        QuizQuestion(
          question: "貸倒引当金の繰入額の計算方法として適切なものはどれですか？",
          choices: [
            "期末の売掛金残高に一定の割合を掛ける",
            "期末の売上高に一定の割合を掛ける",
            "期末の現金残高に一定の割合を掛ける",
            "期末の仕入高に一定の割合を掛ける"
          ],
          correctAnswerIndex: 0,
          explanation: "貸倒引当金の繰入額は、通常、期末の売掛金残高に一定の割合を掛けて計算します。"
        ),
        QuizQuestion(
          question: "株主資本等変動計算書の役割として正しいものはどれですか？",
          choices: [
            "当期純利益を計算するため",
            "株主資本の変動状況を示すため",
            "資産と負債のバランスを確認するため",
            "キャッシュフローの動きを把握するため"
          ],
          correctAnswerIndex: 1,
          explanation: "株主資本等変動計算書は、株主資本の変動状況を示すために作成されます。"
        ),
        QuizQuestion(
          question: "有形固定資産の減価償却方法として適切でないものはどれですか？",
          choices: [
            "定額法",
            "定率法",
            "一括償却法",
            "市場価値法"
          ],
          correctAnswerIndex: 3,
          explanation: "市場価値法は減価償却方法として適切ではありません。有形固定資産の減価償却には定額法や定率法が用いられます。"
        ),
        QuizQuestion(
          question: "決算日における前受収益の処理として適切なものはどれですか？",
          choices: [
            "前受収益を収益として計上する",
            "前受収益を負債として計上する",
            "前受収益を資産として計上する",
            "前受収益を資本として計上する"
          ],
          correctAnswerIndex: 1,
          explanation: "前受収益は負債として計上し、実際のサービス提供や商品引渡しが行われるまで収益として認識しません。"
        ),
        QuizQuestion(
          question: "決算日において未払費用を計上するための仕訳はどれか。",
          choices: [
            "未払費用 / 現金",
            "現金 / 未払費用",
            "未払費用 / 費用",
            "費用 / 未払費用"
          ],
          correctAnswerIndex: 3,
          explanation: "決算日に未払費用を計上する際には、費用を借方に、未払費用（負債）を貸方に計上します。"
        ),
        QuizQuestion(
          question: "減価償却費の計算方法でないものはどれか。",
          choices: [
            "定額法",
            "定率法",
            "一括償却法",
            "貯蔵品法"
          ],
          correctAnswerIndex: 3,
          explanation: "減価償却費の計算方法には、定額法、定率法、一括償却法などがありますが、貯蔵品法は含まれません。"
        ),
        QuizQuestion(
          question: "決算整理で前払費用を調整する際の仕訳はどれか。",
          choices: [
            "前払費用 / 費用",
            "費用 / 前払費用",
            "前払費用 / 現金",
            "現金 / 前払費用"
          ],
          correctAnswerIndex: 1,
          explanation: "前払費用を調整する際には、前払費用（資産）を減少させ、費用を計上します。"
        ),
        QuizQuestion(
          question: "企業が決算日において棚卸資産の評価替えを行う理由として最も適切なものはどれか。",
          choices: [
            "税金対策のため",
            "売上を増やすため",
            "適正な財務状況を表示するため",
            "資産の隠蔽のため"
          ],
          correctAnswerIndex: 2,
          explanation: "棚卸資産の評価替えは、適正な財務状況を表示するために行われます。"
        ),
        QuizQuestion(
          question: "収益認識のタイミングとして最も適切なものはどれか。",
          choices: [
            "現金を受け取ったとき",
            "契約が締結されたとき",
            "サービスが提供されたとき",
            "請求書を発行したとき"
          ],
          correctAnswerIndex: 2,
          explanation: "収益はサービスが提供されたときに認識されるのが一般的です。"
        ),
        QuizQuestion(
          question: "貸借対照表における資産の部に含まれないものはどれですか？",
          choices: [
            "現金",
            "売掛金",
            "支払手形",
            "建物"
          ],
          correctAnswerIndex: 2,
          explanation: "支払手形は負債の部に含まれます。他の選択肢はすべて資産の部に含まれます。"
        ),
        QuizQuestion(
          question: "利益剰余金が増加する原因として最も適切なものはどれか。",
          choices: [
            "純利益の発生",
            "新株発行",
            "固定資産の購入",
            "借入金の返済"
          ],
          correctAnswerIndex: 0,
          explanation: "利益剰余金は純利益の発生によって増加します。"
        ),
        QuizQuestion(
          question: "決算日において未収収益を計上するための仕訳はどれか。",
          choices: [
            "未収収益 / 売上",
            "売上 / 未収収益",
            "未収収益 / 受取利息",
            "受取利息 / 未収収益"
          ],
          correctAnswerIndex: 2,
          explanation: "決算日に未収収益を計上する際には、未収収益（資産）を増加させ、受取利息（収益）を増加させます。"
        ),
        QuizQuestion(
          question: "貸倒引当金の設定に関する仕訳はどれか。",
          choices: [
            "貸倒引当金 / 売上",
            "貸倒引当金繰入 / 貸倒引当金",
            "貸倒引当金 / 貸倒引当金繰入",
            "貸倒引当金 / 現金"
          ],
          correctAnswerIndex: 1,
          explanation: "貸倒引当金の設定時には、貸倒引当金繰入（費用）を借方に、貸倒引当金（負債）を貸方に計上します。"
        ),
        QuizQuestion(
          question: "決算整理後の試算表において、費用が過少計上されていた場合、どの項目に影響が出るか。",
          choices: [
            "資産",
            "負債",
            "純資産",
            "収益"
          ],
          correctAnswerIndex: 2,
          explanation: "費用が過少計上されていた場合、純資産が過大に計上されることになります。"
        )


    ] + ReviewedBookkeeping2026Questions.grade2CommercialComprehensive + ChatGPTBookkeeping2026Questions.grade2CommercialComprehensive
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(initialValue: quizBeginnerList.shuffled())
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .appliedTechnology, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizAppliedTechnologyListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizAppliedTechnologyListView(isPresenting: .constant(false))
    }
}
