//
//  QuizITTechnologyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizITTechnologyListView: View {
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
            question: "貸借対照表において、流動負債に該当するものはどれですか？",
            choices: [
                "長期借入金",
                "買掛金",
                "建物",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "買掛金は流動負債に該当します。他の選択肢は固定負債や資産、資本に該当します。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の販売費および一般管理費に含まれるものはどれですか？",
            choices: [
                "売上高",
                "減価償却費",
                "支払利息",
                "未払金"
            ],
            correctAnswerIndex: 1,
            explanation: "減価償却費は販売費および一般管理費に含まれます。他の選択肢は収益項目や負債項目です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、前払費用の計上が必要となるのはどのような場合ですか？",
            choices: [
                "サービスが提供されておらず、現金が既に支払われている場合",
                "サービスが提供されており、現金がまだ支払われていない場合",
                "サービスが提供されており、現金が既に支払われている場合",
                "サービスが提供されておらず、現金がまだ支払われていない場合"
            ],
            correctAnswerIndex: 0,
            explanation: "前払費用は、サービスが提供されておらず、現金が既に支払われている場合に計上されます。"
        ),
        QuizQuestion(
            question: "財務諸表において、キャッシュフロー計算書が示すものは何ですか？",
            choices: [
                "企業の収益性",
                "企業の財政状態",
                "企業の資金の流れ",
                "企業の純資産の変動"
            ],
            correctAnswerIndex: 3,
            explanation: "キャッシュフロー計算書は、企業の資金の流れを示します。他の選択肢は異なる財務諸表で示されます。"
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
        ),
        QuizQuestion(
            question: "貸借対照表において、資本の部に該当するものはどれですか？",
            choices: [
                "資本金",
                "売掛金",
                "社債",
                "未払金"
            ],
            correctAnswerIndex: 0,
            explanation: "資本金は資本の部に該当します。他の選択肢は資産や負債に該当します。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の営業外収益に含まれるものはどれですか？",
            choices: [
                "受取利息",
                "売上高",
                "支払利息",
                "仕入高"
            ],
            correctAnswerIndex: 0,
            explanation: "受取利息は営業外収益に含まれます。他の選択肢は営業収益や営業費用に該当します。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費を計上する目的は何ですか？",
            choices: [
                "現金の増加",
                "資産の減少",
                "費用の計上",
                "負債の減少"
            ],
            correctAnswerIndex: 2,
            explanation: "減価償却費を計上する目的は、資産の使用に伴う費用を計上することです。"
        ),
        QuizQuestion(
            question: "財務諸表において、損益計算書が示すものは何ですか？",
            choices: [
                "企業の資産の状況",
                "企業の収益性",
                "企業のキャッシュフロー",
                "企業の純資産の変動"
            ],
            correctAnswerIndex: 1,
            explanation: "損益計算書は、企業の収益性を示します。他の選択肢は異なる財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、未収収益の計上が必要となるのはどのような場合ですか？",
            choices: [
                "収益が発生しており、現金がまだ受け取られていない場合",
                "費用が発生しており、現金がまだ支払われていない場合",
                "収益が発生しており、現金が既に受け取られている場合",
                "費用が発生しておらず、現金が支払われている場合"
            ],
            correctAnswerIndex: 0,
            explanation: "未収収益は、収益が発生しており、現金がまだ受け取られていない場合に計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、流動資産に含まれるものはどれですか？",
            choices: [
                "建物",
                "売掛金",
                "資本金",
                "社債"
            ],
            correctAnswerIndex: 1,
            explanation: "売掛金は流動資産に含まれます。他の選択肢は固定資産や負債、資本に該当します。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の営業費用に含まれるものはどれですか？",
            choices: [
                "売上高",
                "減価償却費",
                "受取手形",
                "繰越利益剰余金"
            ],
            correctAnswerIndex: 1,
            explanation: "減価償却費は営業費用に含まれます。他の選択肢は収益項目や資産項目です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、前受収益を計上するのはどのような場合ですか？",
            choices: [
                "収益が発生しておらず、現金が受け取られている場合",
                "収益が発生しており、現金がまだ受け取られていない場合",
                "費用が発生しており、現金が支払われている場合",
                "費用が発生しておらず、現金が支払われている場合"
            ],
            correctAnswerIndex: 0,
            explanation: "前受収益は、収益が発生しておらず、現金が受け取られている場合に計上されます。"
        ),
        QuizQuestion(
            question: "財務諸表における株主資本等変動計算書が示すものは何ですか？",
            choices: [
                "企業の収益性",
                "企業の財政状態",
                "企業の資金の流れ",
                "企業の純資産の変動"
            ],
            correctAnswerIndex: 3,
            explanation: "株主資本等変動計算書は、企業の純資産の変動を示します。他の選択肢は異なる財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、売上原価の算定に必要な手続きはどれですか？",
            choices: [
                "仕入の計上",
                "前払費用の計上",
                "未収収益の計上",
                "棚卸資産の評価"
            ],
            correctAnswerIndex: 3,
            explanation: "売上原価の算定には棚卸資産の評価が必要です。他の選択肢は売上原価の算定には直接関係ありません。"
        ),
        QuizQuestion(
            question: "貸借対照表において、固定資産に該当するものはどれですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "商品"
            ],
            correctAnswerIndex: 2,
            explanation: "建物は固定資産に該当します。他の選択肢は流動資産に該当します。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の収益項目に含まれるものはどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "減価償却費",
                "支払手形"
            ],
            correctAnswerIndex: 0,
            explanation: "売上高は損益計算書の収益項目に含まれます。他の選択肢は費用項目や負債項目です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、未払費用の計上が必要となるのはどのような場合ですか？",
            choices: [
                "費用が発生しておらず、現金が支払われた場合",
                "費用が発生しており、現金がまだ支払われていない場合",
                "収益が発生しており、現金がまだ受け取られていない場合",
                "収益が発生しておらず、現金が受け取られた場合"
            ],
            correctAnswerIndex: 1,
            explanation: "未払費用は、費用が発生しており、現金がまだ支払われていない場合に計上されます。"
        ),
        QuizQuestion(
            question: "財務諸表において、貸借対照表が示すものは何ですか？",
            choices: [
                "企業の収益性",
                "企業の財政状態",
                "企業のキャッシュフロー",
                "企業の負債の状況"
            ],
            correctAnswerIndex: 1,
            explanation: "貸借対照表は、企業の財政状態を示します。他の選択肢は異なる財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費の計上が必要となる資産はどれですか？",
            choices: [
                "現金",
                "売掛金",
                "車両運搬具",
                "商品"
            ],
            correctAnswerIndex: 2,
            explanation: "減価償却費の計上は車両運搬具などの固定資産に対して行われます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、流動資産に含まれないものはどれですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "商品"
            ],
            correctAnswerIndex: 2,
            explanation: "建物は固定資産に分類されます。他の選択肢はすべて流動資産に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の費用項目に含まれるものはどれですか？",
            choices: [
                "売上",
                "仕入",
                "利益剰余金",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "仕入は損益計算書の費用項目に含まれます。他の選択肢は費用項目ではありません。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、前払費用を計上するのはどのような場合ですか？",
            choices: [
                "費用が発生しており、現金が支払われていない場合",
                "収益が発生しており、現金がまだ受け取られていない場合",
                "費用が発生しており、現金が既に支払われている場合",
                "収益が発生しておらず、現金が受け取られている場合"
            ],
            correctAnswerIndex: 2,
            explanation: "前払費用は、費用が発生しており、現金が既に支払われている場合に計上されます。"
        ),
        QuizQuestion(
            question: "財務諸表におけるキャッシュフロー計算書の役割は何ですか？",
            choices: [
                "企業の収益性を示す",
                "企業の財政状態を示す",
                "企業の資金の流れを示す",
                "企業の負債の状況を示す"
            ],
            correctAnswerIndex: 3,
            explanation: "キャッシュフロー計算書は、企業の資金の流れを示します。収益性や財政状態、負債の状況は他の財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で未収収益の計上が必要となるのはどのような場合ですか？",
            choices: [
                "収益が発生しており、現金がまだ受け取られていない場合",
                "費用が発生しており、現金がまだ支払われていない場合",
                "収益が発生しており、現金が既に受け取られている場合",
                "費用が発生しておらず、現金が支払われている場合"
            ],
            correctAnswerIndex: 0,
            explanation: "未収収益は、収益が発生しており、現金がまだ受け取られていない場合に計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、資産の部に含まれるものはどれですか？",
            choices: [
                "資本金",
                "未払金",
                "受取手形",
                "繰越利益剰余金"
            ],
            correctAnswerIndex: 2,
            explanation: "受取手形は資産の部に含まれます。他の選択肢は資本や負債の部に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、決算整理仕訳で計上されるものはどれですか？",
            choices: [
                "売掛金の回収",
                "前払費用の計上",
                "現金の増加",
                "未収収益の計上"
            ],
            correctAnswerIndex: 1,
            explanation: "決算整理仕訳では、前払費用の計上が行われます。他の選択肢は決算整理仕訳とは直接関係ありません。"
        ),
        QuizQuestion(
            question: "損益計算書における営業利益を計算するために必要な項目はどれですか？",
            choices: [
                "売上高",
                "売掛金",
                "減価償却費",
                "支払利息"
            ],
            correctAnswerIndex: 0,
            explanation: "営業利益は、売上高から売上原価および販売費・一般管理費を差し引いたものです。"
        ),
        QuizQuestion(
            question: "財務諸表における貸借対照表の目的は何ですか？",
            choices: [
                "企業の収益性を示す",
                "企業の財政状態を示す",
                "企業の資金の流れを示す",
                "企業の負債の状況を示す"
            ],
            correctAnswerIndex: 1,
            explanation: "貸借対照表の目的は、企業の財政状態を示すことです。他の選択肢は異なる財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費の計上が必要となるのはどの資産ですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "商品"
            ],
            correctAnswerIndex: 2,
            explanation: "減価償却費の計上は建物などの固定資産に対して行われます。"
        ),
        QuizQuestion(
            question: "貸借対照表における流動負債に該当するものはどれですか？",
            choices: [
                "長期借入金",
                "社債",
                "買掛金",
                "土地"
            ],
            correctAnswerIndex: 2,
            explanation: "買掛金は流動負債に該当します。他の選択肢は固定負債や資産に該当します。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の費用に含まれないものはどれですか？",
            choices: [
                "売上原価",
                "支払手形",
                "減価償却費",
                "支払家賃"
            ],
            correctAnswerIndex: 1,
            explanation: "支払手形は負債に分類され、費用には含まれません。他の選択肢はすべて費用に含まれます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、現金預金の増加を記録するのはどのような場合ですか？",
            choices: [
                "収益が発生し、現金が受け取られた場合",
                "収益が発生し、現金がまだ受け取られていない場合",
                "費用が発生し、現金が支払われた場合",
                "費用が発生し、現金がまだ支払われていない場合"
            ],
            correctAnswerIndex: 0,
            explanation: "現金預金の増加は、収益が発生し、現金が受け取られた場合に記録されます。"
        ),
        QuizQuestion(
            question: "財務諸表における株主資本等変動計算書の役割は何ですか？",
            choices: [
                "企業の収益性を示す",
                "企業の財政状態を示す",
                "企業の資金の流れを示す",
                "企業の純資産の変動を示す"
            ],
            correctAnswerIndex: 3,
            explanation: "株主資本等変動計算書は、企業の純資産の変動を示します。他の選択肢は異なる財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、売上原価の算定に必要な手続きはどれですか？",
            choices: [
                "仕入の計上",
                "前払費用の計上",
                "未収収益の計上",
                "棚卸資産の評価"
            ],
            correctAnswerIndex: 3,
            explanation: "売上原価の算定には棚卸資産の評価が必要です。他の選択肢は売上原価の算定には直接関係ありません。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定負債に含まれないものはどれですか？",
            choices: [
                "長期借入金",
                "社債",
                "未払金",
                "引当金"
            ],
            correctAnswerIndex: 3,
            explanation: "引当金は一般的に流動負債に含まれます。他の選択肢はすべて固定負債に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の売上原価に含まれるものはどれですか？",
            choices: [
                "支払手形",
                "仕入れ",
                "受取利息",
                "営業利益"
            ],
            correctAnswerIndex: 1,
            explanation: "仕入れは売上原価に含まれます。他の選択肢は異なる勘定科目です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、前払費用の計上が必要となるのはどのような場合ですか？",
            choices: [
                "サービスが提供されていないが、既に費用が支払われている場合",
                "サービスが提供されており、費用がまだ支払われていない場合",
                "サービスが提供されており、費用が既に支払われている場合",
                "サービスが提供されておらず、費用がまだ支払われていない場合"
            ],
            correctAnswerIndex: 0,
            explanation: "前払費用は、サービスが提供されていないが、既に費用が支払われている場合に計上されます。"
        ),
        QuizQuestion(
            question: "財務諸表におけるキャッシュフロー計算書の営業活動に該当するものはどれですか？",
            choices: [
                "設備の購入",
                "配当金の支払い",
                "借入金の返済",
                "商品の販売"
            ],
            correctAnswerIndex: 3,
            explanation: "商品の販売はキャッシュフロー計算書の営業活動に該当します。他の選択肢はそれぞれ異なる活動に該当します。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、未払費用の計上が必要となるのはどのような場合ですか？",
            choices: [
                "費用が発生しておらず、現金が支払われた場合",
                "費用が発生しており、現金がまだ支払われていない場合",
                "収益が発生しており、現金がまだ受け取られていない場合",
                "収益が発生しておらず、現金が受け取られた場合"
            ],
            correctAnswerIndex: 1,
            explanation: "未払費用は、費用が発生しており、現金がまだ支払われていない場合に計上されます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、資本の部に含まれないものはどれですか？",
            choices: [
                "資本金",
                "利益剰余金",
                "繰越利益剰余金",
                "売掛金"
            ],
            correctAnswerIndex: 3,
            explanation: "売掛金は資産の部に含まれます。他の選択肢はすべて資本の部に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、損益計算書の販売費及び一般管理費に該当するものはどれですか？",
            choices: [
                "売上原価",
                "支払家賃",
                "支払利息",
                "受取手形"
            ],
            correctAnswerIndex: 1,
            explanation: "支払家賃は販売費及び一般管理費に該当します。他の選択肢は異なる勘定科目です。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、未収収益の計上が必要となるのはどのような場合ですか？",
            choices: [
                "収益が発生していない場合",
                "収益が発生し、現金がまだ受け取られていない場合",
                "費用が発生し、現金がまだ支払われていない場合",
                "収益が発生し、現金が受け取られた場合"
            ],
            correctAnswerIndex: 1,
            explanation: "未収収益は、収益が発生し、現金がまだ受け取られていない場合に計上されます。"
        ),
        QuizQuestion(
            question: "財務諸表におけるキャッシュフロー計算書の財務活動に該当するものはどれですか？",
            choices: [
                "商品の購入",
                "株式の発行",
                "設備の購入",
                "売掛金の回収"
            ],
            correctAnswerIndex: 1,
            explanation: "株式の発行はキャッシュフロー計算書の財務活動に該当します。他の選択肢はそれぞれ異なる活動に該当します。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、当期純利益を計算するために必要な項目はどれですか？",
            choices: [
                "現金",
                "費用",
                "売掛金",
                "仕入れ"
            ],
            correctAnswerIndex: 1,
            explanation: "当期純利益を計算するためには、収益から費用を差し引く必要があります。"
        ),
        QuizQuestion(
            question: "損益計算書における売上高の計算に含まれないものはどれですか？",
            choices: [
                "製品の売上",
                "サービスの提供",
                "固定資産の売却益",
                "商品の販売"
            ],
            correctAnswerIndex: 2,
            explanation: "固定資産の売却益は特別利益に分類され、売上高には含まれません。他の選択肢はすべて売上高に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、貸借対照表の流動負債に該当するものはどれですか？",
            choices: [
                "長期借入金",
                "未払金",
                "社債",
                "資本金"
            ],
            correctAnswerIndex: 1,
            explanation: "未払金は流動負債に該当します。他の選択肢は流動負債に該当しません。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、前受収益が次期に繰り越される場合、どのような処理が行われますか？",
            choices: [
                "収益の認識",
                "収益の繰延べ",
                "費用の繰延べ",
                "費用の認識"
            ],
            correctAnswerIndex: 2,
            explanation: "前受収益は次期に繰り越されるため、収益の繰延べとして処理されます。"
        ),
        QuizQuestion(
            question: "財務諸表における貸借対照表の目的は何ですか？",
            choices: [
                "企業の収益性を示す",
                "企業の財政状態を示す",
                "企業のキャッシュフローを示す",
                "企業の負債の状況を示す"
            ],
            correctAnswerIndex: 1,
            explanation: "貸借対照表の目的は、企業の財政状態を示すことです。他の選択肢は異なる財務諸表で示されます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で、減価償却費の計上が必要となるのはどの資産ですか？",
            choices: [
                "現金",
                "売掛金",
                "建物",
                "商品"
            ],
            correctAnswerIndex: 2,
            explanation: "減価償却費の計上は建物などの固定資産に対して行われます。"
        ),
        QuizQuestion(
            question: "貸借対照表において、負債の部に含まれないものはどれですか？",
            choices: [
                "支払手形",
                "未払金",
                "引当金",
                "減価償却累計額"
            ],
            correctAnswerIndex: 3,
            explanation: "減価償却累計額は資産の部に含まれる減価償却費の控除項目です。他の選択肢はすべて負債の部に含まれます。"
        ),
        QuizQuestion(
            question: "次のうち、決算整理仕訳で行われる処理はどれですか？",
            choices: [
                "売掛金の回収",
                "前受収益の繰延べ",
                "現金の増加",
                "借入金の返済"
            ],
            correctAnswerIndex: 1,
            explanation: "決算整理仕訳では、前受収益の繰延べが行われます。他の選択肢は決算整理仕訳とは直接関係ありません。"
        ),
        QuizQuestion(
            question: "財務諸表における損益計算書の純利益に関する説明で正しいものはどれですか？",
            choices: [
                "総売上高から全ての費用を差し引いた額",
                "営業利益から営業外収益を差し引いた額",
                "営業利益から営業外費用を差し引いた額",
                "経常利益から特別利益を差し引いた額"
            ],
            correctAnswerIndex: 0,
            explanation: "純利益は、総売上高から全ての費用を差し引いた額です。"
        ),
        QuizQuestion(
            question: "貸借対照表における固定資産の部に含まれるものはどれですか？",
            choices: [
                "商品",
                "仕掛品",
                "車両運搬具",
                "売掛金"
            ],
            correctAnswerIndex: 2,
            explanation: "車両運搬具は固定資産に分類されます。他の選択肢は流動資産に含まれます。"
        ),
        QuizQuestion(
            question: "決算整理仕訳で発生主義を適用するために行う処理はどれですか？",
            choices: [
                "現金の支払い",
                "売掛金の計上",
                "前払費用の計上",
                "未払費用の計上"
            ],
            correctAnswerIndex: 3,
            explanation: "発生主義を適用するためには、未払費用の計上が必要です。"
        ),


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
        QuizView(quizzes: shuffledQuizList, quizLevel: .itTechnology, isInfiniteMode: isInfiniteMode, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizITTechnologyListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizITTechnologyListView(isPresenting: .constant(false))
    }
}
