//
//  QuizInfoTechnologyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizInfoTechnologyListView: View {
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
            question: "貸借対照表において、流動資産に含まれないものはどれですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "商品"
            ],
            correctAnswerIndex: 2,
            explanation: "建物は固定資産に分類され、流動資産には含まれません。"
        ),
        QuizQuestion(
            question: "次のうち、決算整理仕訳で処理する項目はどれですか？",
            choices: [
                "現金",
                "売掛金",
                "減価償却費",
                "借入金"
            ],
            correctAnswerIndex: 2,
            explanation: "減価償却費は決算整理仕訳で処理される費用項目です。"
        ),
        QuizQuestion(
            question: "損益計算書において、当期純利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "費用",
                "売掛金",
                "棚卸資産"
            ],
            correctAnswerIndex: 1,
            explanation: "当期純利益は、収益から費用を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、未収収益を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "資産",
                "負債",
                "収益",
                "費用"
            ],
            correctAnswerIndex: 0,
            explanation: "未収収益は、提供済みのサービスや商品の対価として未だ受け取っていない金額であり、資産として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、純資産の部に含まれるものはどれですか？",
            choices: [
                "売掛金",
                "未払金",
                "資本金",
                "借入金"
            ],
            correctAnswerIndex: 2,
            explanation: "資本金は純資産の部に含まれる項目です。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書に含まれない項目はどれですか？",
            choices: [
                "売上高",
                "販売費及び一般管理費",
                "当期純利益",
                "固定資産"
            ],
            correctAnswerIndex: 3,
            explanation: "固定資産は貸借対照表に記載される項目です。損益計算書には、売上高、費用、純利益などが含まれます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前払費用」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "費用",
                "資産",
                "負債",
                "収益"
            ],
            correctAnswerIndex: 1,
            explanation: "前払費用は、支払い済みだがまだ提供されていないサービスや商品のために、資産として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動負債の項目はどれですか？",
            choices: [
                "長期借入金",
                "短期借入金",
                "建物",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "短期借入金は、1年以内に返済が必要な負債であり、流動負債に分類されます。"
        ),
        QuizQuestion(
            question: "損益計算書における営業外費用に該当する項目はどれですか？",
            choices: [
                "売上高",
                "支払利息",
                "販売費及び一般管理費",
                "仕入高"
            ],
            correctAnswerIndex: 1,
            explanation: "支払利息は営業外費用に該当し、本業以外の費用として計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、固定資産に該当する項目はどれですか？",
            choices: [
                "現金",
                "建物",
                "売掛金",
                "仕入高"
            ],
            correctAnswerIndex: 1,
            explanation: "建物は長期間にわたり使用される資産であり、固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、貸倒引当金を設定する理由は何ですか？",
            choices: [
                "売上の増加を記録するため",
                "費用の発生を記録するため",
                "将来の貸倒損失を見越すため",
                "現金の増加を記録するため"
            ],
            correctAnswerIndex: 2,
            explanation: "貸倒引当金は、将来の貸倒損失を見越して設定される勘定科目です。"
        ),
        QuizQuestion(
            question: "次のうち、流動資産に該当する項目はどれですか？",
            choices: [
                "建物",
                "設備",
                "現金",
                "長期借入金"
            ],
            correctAnswerIndex: 2,
            explanation: "現金は流動資産に該当し、短期間で現金化できる資産です。"
        ),
        QuizQuestion(
            question: "損益計算書において、売上高から売上原価を差し引いて計算されるものはどれですか？",
            choices: [
                "営業利益",
                "当期純利益",
                "売上総利益",
                "経常利益"
            ],
            correctAnswerIndex: 2,
            explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費を計上する理由は何ですか？",
            choices: [
                "固定資産の使用による価値の減少を反映するため",
                "売上の増加を記録するため",
                "現金の増加を記録するため",
                "費用の削減を記録するため"
            ],
            correctAnswerIndex: 0,
            explanation: "減価償却費は、固定資産の使用による価値の減少を反映するために計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定負債の項目はどれですか？",
            choices: [
                "短期借入金",
                "長期借入金",
                "売掛金",
                "現金"
            ],
            correctAnswerIndex: 1,
            explanation: "長期借入金は、1年以上の返済期間を持つ負債であり、固定負債に分類されます。"
        ),
        QuizQuestion(
            question: "損益計算書において、営業外費用に該当する項目はどれですか？",
            choices: [
                "売上高",
                "支払利息",
                "販売費及び一般管理費",
                "仕入高"
            ],
            correctAnswerIndex: 1,
            explanation: "支払利息は営業外費用に該当し、本業以外の費用として計上されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、「未収収益」を処理する理由は何ですか？",
            choices: [
                "現金の増加を記録するため",
                "将来の収益を見越すため",
                "収益の発生を記録するため",
                "費用の発生を記録するため"
            ],
            correctAnswerIndex: 2,
            explanation: "未収収益は、提供済みのサービスや商品の対価として未だ受け取っていない収益を記録するために処理されます。"
        ),
        QuizQuestion(
            question: "次のうち、固定資産に該当する項目はどれですか？",
            choices: [
                "現金",
                "建物",
                "売掛金",
                "仕入高"
            ],
            correctAnswerIndex: 1,
            explanation: "建物は長期間にわたり使用される資産であり、固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、流動負債に該当する項目はどれですか？",
            choices: [
                "長期借入金",
                "未払金",
                "資本金",
                "売掛金"
            ],
            correctAnswerIndex: 1,
            explanation: "未払金は、短期間で支払うべき負債であり、流動負債に分類されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前受収益」を処理する理由は何ですか？",
            choices: [
                "将来の収益を計上するため",
                "現金の増加を記録するため",
                "負債の増加を記録するため",
                "費用の発生を記録するため"
            ],
            correctAnswerIndex: 2,
            explanation: "前受収益は、将来提供するサービスや商品の対価として先に受け取った金額であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "損益計算書において、売上総利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "減価償却費",
                "販売費及び一般管理費",
                "営業外費用"
            ],
            correctAnswerIndex: 0,
            explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「未払費用」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "資産",
                "負債",
                "収益",
                "費用"
            ],
            correctAnswerIndex: 1,
            explanation: "未払費用は、発生したがまだ支払っていない費用であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、純資産の部に含まれない項目はどれですか？",
            choices: [
                "資本金",
                "利益剰余金",
                "未払金",
                "資本準備金"
            ],
            correctAnswerIndex: 2,
            explanation: "未払金は負債の部に含まれます。純資産の部には資本金、利益剰余金、資本準備金などが含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、費用に該当する項目はどれですか？",
            choices: [
                "売掛金",
                "仕入高",
                "資本金",
                "現金"
            ],
            correctAnswerIndex: 1,
            explanation: "仕入高は商品の購入にかかるコストであり、費用として計上されます。"
        ),
        QuizQuestion(
            question: "損益計算書における営業利益を計算する際に必要な項目はどれですか？",
            choices: [
                "売上高",
                "販売費及び一般管理費",
                "減価償却費",
                "仕入高"
            ],
            correctAnswerIndex: 1,
            explanation: "営業利益は、売上総利益から販売費及び一般管理費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動負債の項目はどれですか？",
            choices: [
                "長期借入金",
                "短期借入金",
                "建物",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "短期借入金は、1年以内に返済が必要な負債であり、流動負債に分類されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前払費用」を処理する理由は何ですか？",
            choices: [
                "将来の費用を計上するため",
                "現金の増加を記録するため",
                "資産の減少を記録するため",
                "収益の増加を記録するため"
            ],
            correctAnswerIndex: 0,
            explanation: "前払費用は、将来の費用を前もって支払った場合に資産として計上するために処理されます。"
        ),
        QuizQuestion(
            question: "損益計算書において、営業外収益に該当する項目はどれですか？",
            choices: [
                "受取利息",
                "仕入高",
                "売上高",
                "減価償却費"
            ],
            correctAnswerIndex: 0,
            explanation: "受取利息は営業外収益に該当し、本業以外の収益として計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定資産の項目はどれですか？",
            choices: [
                "現金",
                "建物",
                "売掛金",
                "未払費用"
            ],
            correctAnswerIndex: 1,
            explanation: "建物は固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、資産の部に含まれないものはどれですか？",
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
            question: "損益計算書において、営業外費用に該当する項目はどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "支払利息",
                "減価償却費"
            ],
            correctAnswerIndex: 3,
            explanation: "支払利息は営業外費用に該当し、本業以外の費用として計上されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、棚卸資産の評価替えを行う理由は何ですか？",
            choices: [
                "収益の増加を記録するため",
                "費用の発生を記録するため",
                "資産の実態を反映するため",
                "負債の減少を記録するため"
            ],
            correctAnswerIndex: 2,
            explanation: "棚卸資産の評価替えは、資産の実態を正確に反映するために行われます。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動資産の項目は次のうちどれですか？",
            choices: [
                "現金",
                "建物",
                "未払費用",
                "長期借入金"
            ],
            correctAnswerIndex: 0,
            explanation: "現金は流動資産に分類され、短期間で現金化できる資産です。"
        ),
        QuizQuestion(
            question: "次のうち、費用に該当する項目はどれですか？",
            choices: [
                "売掛金",
                "仕入高",
                "資本金",
                "現金"
            ],
            correctAnswerIndex: 1,
            explanation: "仕入高は費用に該当し、商品の購入にかかるコストです。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費を計上する場合、どの勘定科目を使いますか？",
            choices: [
                "費用",
                "負債",
                "資産",
                "収益"
            ],
            correctAnswerIndex: 0,
            explanation: "減価償却費は、費用として計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、純資産の部に含まれないものはどれですか？",
            choices: [
                "資本金",
                "利益剰余金",
                "売掛金",
                "資本準備金"
            ],
            correctAnswerIndex: 2,
            explanation: "売掛金は流動資産に該当し、純資産の部には含まれません。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書に含まれる項目はどれですか？",
            choices: [
                "現金",
                "借入金",
                "売上高",
                "資本金"
            ],
            correctAnswerIndex: 2,
            explanation: "売上高は損益計算書に含まれる項目です。"
        ),
        QuizQuestion(
            question: "貸借対照表における負債の部に含まれるものはどれですか？",
            choices: [
                "売掛金",
                "未払金",
                "現金",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "未払金は、短期間で支払うべき負債として、負債の部に含まれます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、売上原価を計算するために必要な項目はどれですか？",
            choices: [
                "期末商品棚卸高",
                "当期純利益",
                "未払費用",
                "資本金"
            ],
            correctAnswerIndex: 0,
            explanation: "売上原価は、期首商品棚卸高に当期仕入高を加え、期末商品棚卸高を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定資産の項目はどれですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "未払金"
            ],
            correctAnswerIndex: 2,
            explanation: "建物は固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、流動資産に含まれる項目はどれですか？",
            choices: [
                "長期借入金",
                "売掛金",
                "減価償却累計額",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "売掛金は、短期的に回収予定の資産であり、流動資産に分類されます。"
        ),
        QuizQuestion(
            question: "次のうち、固定資産に分類される項目はどれですか？",
            choices: [
                "現金",
                "建物",
                "売掛金",
                "支払手形"
            ],
            correctAnswerIndex: 1,
            explanation: "建物は、長期間にわたり使用される資産であり、固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「未収収益」を処理する理由は何ですか？",
            choices: [
                "収益の発生を記録するため",
                "費用の発生を記録するため",
                "資産の減少を記録するため",
                "負債の減少を記録するため"
            ],
            correctAnswerIndex: 0,
            explanation: "未収収益は、提供済みのサービスや商品の対価として未だ受け取っていない収益を記録するために処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、流動負債に含まれない項目はどれですか？",
            choices: [
                "短期借入金",
                "買掛金",
                "未払金",
                "長期借入金"
            ],
            correctAnswerIndex: 3,
            explanation: "長期借入金は、1年以上にわたって返済する負債であり、流動負債ではなく固定負債に分類されます。"
        ),
        QuizQuestion(
            question: "損益計算書における当期純利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "費用",
                "売掛金",
                "棚卸資産"
            ],
            correctAnswerIndex: 1,
            explanation: "当期純利益は、収益から費用を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における純資産の部に含まれない項目はどれですか？",
            choices: [
                "資本金",
                "利益剰余金",
                "未払金",
                "資本準備金"
            ],
            correctAnswerIndex: 2,
            explanation: "未払金は負債の部に含まれます。純資産の部には資本金、利益剰余金、資本準備金などが含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、費用に該当する項目はどれですか？",
            choices: [
                "売掛金",
                "仕入高",
                "資本金",
                "現金"
            ],
            correctAnswerIndex: 1,
            explanation: "仕入高は商品の購入にかかるコストであり、費用として計上されます。"
        ),
        QuizQuestion(
            question: "損益計算書における営業利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "販売費及び一般管理費",
                "減価償却費"
            ],
            correctAnswerIndex: 2,
            explanation: "営業利益は、売上総利益から販売費及び一般管理費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前払費用」を処理する理由は何ですか？",
            choices: [
                "将来の費用を計上するため",
                "現金の増加を記録するため",
                "資産の減少を記録するため",
                "収益の増加を記録するため"
            ],
            correctAnswerIndex: 0,
            explanation: "前払費用は、将来の費用を前もって支払った場合に資産として計上するために処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定負債の項目はどれですか？",
            choices: [
                "短期借入金",
                "未払費用",
                "長期借入金",
                "未収収益"
            ],
            correctAnswerIndex: 2,
            explanation: "長期借入金は、固定負債に分類され、1年以上にわたって返済する負債です。"
        ),
        QuizQuestion(
            question: "貸借対照表における現金の分類はどれですか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 0,
            explanation: "現金は流動資産に分類されます。流動資産は短期間で現金化できる資産を指します。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「未払費用」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "資産",
                "負債",
                "収益",
                "費用"
            ],
            correctAnswerIndex: 1,
            explanation: "未払費用は、発生したがまだ支払っていない費用であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書に記載される項目はどれですか？",
            choices: [
                "建物",
                "資本金",
                "当期純利益",
                "未払金"
            ],
            correctAnswerIndex: 2,
            explanation: "当期純利益は損益計算書に記載される項目です。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動負債の項目はどれですか？",
            choices: [
                "現金",
                "売掛金",
                "短期借入金",
                "建物"
            ],
            correctAnswerIndex: 2,
            explanation: "短期借入金は、1年以内に返済が必要な負債であり、流動負債に分類されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前受収益」を処理する理由は何ですか？",
            choices: [
                "将来の収益を計上するため",
                "現金の増加を記録するため",
                "負債の増加を記録するため",
                "費用の発生を記録するため"
            ],
            correctAnswerIndex: 2,
            explanation: "前受収益は、将来提供するサービスや商品の対価として先に受け取った金額であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定負債の項目はどれですか？",
            choices: [
                "長期借入金",
                "未払費用",
                "現金",
                "売掛金"
            ],
            correctAnswerIndex: 0,
            explanation: "長期借入金は、1年以上にわたって返済する負債であり、固定負債に分類されます。"
        ),
        QuizQuestion(
            question: "次のうち、費用に該当する項目はどれですか？",
            choices: [
                "売掛金",
                "販売費及び一般管理費",
                "未払金",
                "利益剰余金"
            ],
            correctAnswerIndex: 1,
            explanation: "販売費及び一般管理費は、営業活動にかかる費用であり、費用として計上されます。"
        ),
        QuizQuestion(
            question: "損益計算書における営業利益を計算する際に必要な項目はどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "減価償却費",
                "販売費及び一般管理費"
            ],
            correctAnswerIndex: 3,
            explanation: "営業利益は、売上総利益から販売費及び一般管理費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、売上原価を計算するために必要な項目はどれですか？",
            choices: [
                "期末商品棚卸高",
                "当期純利益",
                "未払費用",
                "資本金"
            ],
            correctAnswerIndex: 0,
            explanation: "売上原価は、期首商品棚卸高に当期仕入高を加え、期末商品棚卸高を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定資産の項目はどれですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "未払金"
            ],
            correctAnswerIndex: 2,
            explanation: "建物は固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における純資産の部に含まれるものはどれですか？",
            choices: [
                "未払金",
                "資本金",
                "売掛金",
                "仕入高"
            ],
            correctAnswerIndex: 1,
            explanation: "資本金は純資産の部に含まれます。未払金は負債の部、売掛金は資産の部、仕入高は費用です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「未収収益」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "資産",
                "負債",
                "収益",
                "費用"
            ],
            correctAnswerIndex: 0,
            explanation: "未収収益は、提供済みのサービスや商品の対価として未だ受け取っていない金額であり、資産として処理されます。"
        ),
        QuizQuestion(
            question: "次のうち、決算整理仕訳に関係するものはどれですか？",
            choices: [
                "減価償却費",
                "売掛金",
                "現金",
                "借入金"
            ],
            correctAnswerIndex: 0,
            explanation: "減価償却費は決算整理仕訳で計上される費用です。"
        ),
        QuizQuestion(
            question: "損益計算書における売上総利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "販売費及び一般管理費",
                "営業外収益",
                "営業外費用"
            ],
            correctAnswerIndex: 0,
            explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、長期借入金はどの部に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 3,
            explanation: "長期借入金は、1年以上の返済期間を持つ負債であり、固定負債に分類されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前払費用」を処理する理由は何ですか？",
            choices: [
                "将来の費用を計上するため",
                "現金の増加を記録するため",
                "資産の減少を記録するため",
                "収益の増加を記録するため"
            ],
            correctAnswerIndex: 0,
            explanation: "前払費用は、将来の費用を前もって支払った場合に資産として計上するために処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、資産の部に含まれないものはどれですか？",
            choices: [
                "現金",
                "売掛金",
                "未払金",
                "建物"
            ],
            correctAnswerIndex: 2,
            explanation: "未払金は負債の部に含まれます。他の選択肢はすべて資産の部に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、費用に該当する項目はどれですか？",
            choices: [
                "売上高",
                "販売費及び一般管理費",
                "資本金",
                "現金"
            ],
            correctAnswerIndex: 1,
            explanation: "販売費及び一般管理費は、営業活動にかかる費用であり、費用として計上されます。"
        ),
        QuizQuestion(
            question: "損益計算書における営業利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "販売費及び一般管理費",
                "減価償却費"
            ],
            correctAnswerIndex: 2,
            explanation: "営業利益は、売上総利益から販売費及び一般管理費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、売上原価を計算するために必要な項目はどれですか？",
            choices: [
                "期末商品棚卸高",
                "当期純利益",
                "固定資産",
                "負債"
            ],
            correctAnswerIndex: 0,
            explanation: "売上原価は、期首商品棚卸高に当期仕入高を加え、期末商品棚卸高を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動資産の項目は次のうちどれですか？",
            choices: [
                "現金",
                "建物",
                "未払費用",
                "長期借入金"
            ],
            correctAnswerIndex: 0,
            explanation: "現金は流動資産に分類され、短期間で現金化できる資産です。"
        ),
        QuizQuestion(
            question: "次のうち、費用に該当する項目はどれですか？",
            choices: [
                "売掛金",
                "仕入高",
                "資本金",
                "現金"
            ],
            correctAnswerIndex: 1,
            explanation: "仕入高は費用に該当し、商品の購入にかかるコストです。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費を計上する場合、どの勘定科目を使いますか？",
            choices: [
                "費用",
                "負債",
                "資産",
                "収益"
            ],
            correctAnswerIndex: 0,
            explanation: "減価償却費は、費用として計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、純資産の部に含まれないものはどれですか？",
            choices: [
                "資本金",
                "利益剰余金",
                "売掛金",
                "資本準備金"
            ],
            correctAnswerIndex: 2,
            explanation: "売掛金は流動資産に該当し、純資産の部には含まれません。"
        ),
        QuizQuestion(
            question: "損益計算書において、営業外収益に該当する項目はどれですか？",
            choices: [
                "売上高",
                "受取利息",
                "仕入高",
                "減価償却費"
            ],
            correctAnswerIndex: 1,
            explanation: "受取利息は営業外収益に該当し、本業以外の収益です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、棚卸資産の評価替えを行う理由は何ですか？",
            choices: [
                "収益の増加を記録するため",
                "費用の発生を記録するため",
                "資産の実態を反映するため",
                "負債の減少を記録するため"
            ],
            correctAnswerIndex: 2,
            explanation: "棚卸資産の評価替えは、資産の実態を正確に反映するために行われます。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書に含まれる項目はどれですか？",
            choices: [
                "現金",
                "借入金",
                "売上高",
                "資本金"
            ],
            correctAnswerIndex: 2,
            explanation: "売上高は損益計算書に含まれる項目です。"
        ),
        QuizQuestion(
            question: "貸借対照表における負債の部に含まれるものはどれですか？",
            choices: [
                "売掛金",
                "未払金",
                "現金",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "未払金は、短期間で支払うべき負債として、負債の部に含まれます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、前受収益を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "収益",
                "負債",
                "資産",
                "費用"
            ],
            correctAnswerIndex: 1,
            explanation: "前受収益は、将来提供するサービスや商品の対価として先に受け取った金額であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定負債の項目は次のうちどれですか？",
            choices: [
                "短期借入金",
                "未払費用",
                "長期借入金",
                "未収収益"
            ],
            correctAnswerIndex: 2,
            explanation: "長期借入金は、固定負債に分類され、1年以上にわたって返済する負債です。"
        ),
        QuizQuestion(
            question: "貸借対照表において、資産の部に含まれるものはどれですか？",
            choices: [
                "借入金",
                "売掛金",
                "未払費用",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "売掛金は、企業が顧客に対して商品やサービスを提供したが、まだ支払いを受け取っていない金額を示します。資産の部に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書に含まれない項目はどれですか？",
            choices: [
                "売上高",
                "販売費及び一般管理費",
                "当期純利益",
                "固定資産"
            ],
            correctAnswerIndex: 3,
            explanation: "固定資産は、貸借対照表に記載される項目です。損益計算書には、売上高、費用、純利益などが含まれます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「未払費用」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "費用",
                "資産",
                "負債",
                "収益"
            ],
            correctAnswerIndex: 2,
            explanation: "未払費用は、支払いがまだ行われていない費用であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動負債の項目は次のうちどれですか？",
            choices: [
                "長期借入金",
                "未払金",
                "減価償却累計額",
                "資本準備金"
            ],
            correctAnswerIndex: 1,
            explanation: "未払金は、短期的に支払うべき負債であり、流動負債に分類されます。"
        ),
        QuizQuestion(
            question: "損益計算書における売上総利益の計算に含まれる項目はどれですか？",
            choices: [
                "売上高",
                "販売費及び一般管理費",
                "営業外収益",
                "営業外費用"
            ],
            correctAnswerIndex: 0,
            explanation: "売上総利益は、売上高から売上原価を差し引いた金額です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、売上原価を計算するために必要な項目はどれですか？",
            choices: [
                "期末商品棚卸高",
                "当期純利益",
                "固定資産",
                "負債"
            ],
            correctAnswerIndex: 0,
            explanation: "売上原価は、期首商品棚卸高に当期仕入高を加え、期末商品棚卸高を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "次のうち、貸借対照表の純資産の部に含まれる項目はどれですか？",
            choices: [
                "資本金",
                "買掛金",
                "当期純利益",
                "売掛金"
            ],
            correctAnswerIndex: 0,
            explanation: "資本金は、貸借対照表の純資産の部に含まれる項目です。"
        ),
        QuizQuestion(
            question: "損益計算書で、営業利益を計算する際に必要な項目はどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "販売費及び一般管理費",
                "減価償却費"
            ],
            correctAnswerIndex: 2,
            explanation: "営業利益は、売上総利益から販売費及び一般管理費を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前受収益」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "収益",
                "負債",
                "資産",
                "費用"
            ],
            correctAnswerIndex: 1,
            explanation: "前受収益は、将来提供するサービスや商品の対価として先に受け取った金額であり、負債として処理されます。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定資産の項目は次のうちどれですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "未払費用"
            ],
            correctAnswerIndex: 2,
            explanation: "建物は、固定資産に分類されます。"
        ),
        QuizQuestion(
            question: "貸借対照表に含まれない項目はどれですか？",
            choices: [
                "現金",
                "売掛金",
                "当期純利益",
                "借入金"
            ],
            correctAnswerIndex: 2,
            explanation: "貸借対照表には、資産、負債、純資産が含まれますが、当期純利益は損益計算書に含まれる項目です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「前払費用」を処理する場合、どの勘定科目を使いますか？",
            choices: [
                "費用",
                "資産",
                "負債",
                "収益"
            ],
            correctAnswerIndex: 1,
            explanation: "前払費用は、支払い済みだがまだ提供されていないサービスや商品のために、資産として処理されます。"
        ),
        QuizQuestion(
            question: "損益計算書に表示される項目はどれですか？",
            choices: [
                "売上高",
                "現金",
                "未収収益",
                "借入金"
            ],
            correctAnswerIndex: 0,
            explanation: "損益計算書には、売上高、費用、利益などが表示されます。現金や未収収益、借入金は貸借対照表に表示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で「減価償却費」を計上する理由は何ですか？",
            choices: [
                "現金の流出を記録するため",
                "資産の減少を記録するため",
                "収益の増加を記録するため",
                "費用の発生を記録するため"
            ],
            correctAnswerIndex: 3,
            explanation: "減価償却費は、資産の使用に伴う費用を計上するため、決算整理仕訳で記録されます。"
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
            question: "決算整理仕訳で、当期純利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "費用",
                "売掛金",
                "棚卸資産"
            ],
            correctAnswerIndex: 1,
            explanation: "当期純利益は、収益から費用を差し引いて計算されます。"
        )


    ]
        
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
        QuizView(quizzes: shuffledQuizList, quizLevel: .infoTechnology, isInfiniteMode: isInfiniteMode, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizInfoTechnologyListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizInfoTechnologyListView(isPresenting: .constant(false))
    }
}
