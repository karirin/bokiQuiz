//
//  QuizITStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizSystemSekkeiListView: View {
    @Binding var isPresenting: Bool
    
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
        question: "次のうち、固定負債に含まれないものはどれですか？",
        choices: [
        "長期借入金",
        "社債",
        "退職給付引当金",
        "未払金"
        ],
        correctAnswerIndex: 3,
        explanation: "「未払金」は流動負債に含まれます。他の選択肢は固定負債です。"
        ),

        QuizQuestion(
        question: "次のうち、流動資産に含まれないものはどれですか？",
        choices: [
        "現金",
        "売掛金",
        "商品",
        "土地"
        ],
        correctAnswerIndex: 3,
        explanation: "「土地」は固定資産に含まれます。他の選択肢は流動資産です。"
        ),

        QuizQuestion(
        question: "決算にあたり、当期に発生した支払利息のうち未払いの部分を計上する。正しい決算整理仕訳はどれですか？",
        choices: [
        "借方 未払利息／貸方 支払利息",
        "借方 前払利息／貸方 支払利息",
        "借方 支払利息／貸方 未払利息",
        "借方 支払利息／貸方 現金"
        ],
        correctAnswerIndex: 2,
        explanation: "当期に発生した利息は支払利息として借方に計上し、未払いの金額は負債である未払利息として貸方に計上します。現金はまだ支払っていません。"
        ),

        QuizQuestion(
        question: "次のうち、財務諸表における収益の項目はどれですか？",
        choices: [
        "売上原価",
        "支払手形",
        "受取利息",
        "未収収益"
        ],
        correctAnswerIndex: 2,
        explanation: "「受取利息」は収益の項目です。他の選択肢は収益ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、営業外費用に含まれるものはどれですか？",
        choices: [
        "売上高",
        "支払利息",
        "販管費",
        "売上原価"
        ],
        correctAnswerIndex: 1,
        explanation: "「支払利息」は営業外費用に含まれます。他の選択肢は営業費用や売上高です。"
        ),
        QuizQuestion(
        question: "次のうち、決算整理仕訳として必要なものはどれですか？",
        choices: [
        "売上高の計上",
        "未収収益の計上",
        "現金の受け取り",
        "仕入の計上"
        ],
        correctAnswerIndex: 1,
        explanation: "「未収収益の計上」は決算整理仕訳として必要です。他の選択肢は通常の取引で行われます。"
        ),

        QuizQuestion(
        question: "次のうち、流動負債に含まれるものはどれですか？",
        choices: [
        "短期借入金",
        "長期借入金",
        "社債",
        "資本金"
        ],
        correctAnswerIndex: 0,
        explanation: "「短期借入金」は流動負債に含まれます。他の選択肢は固定負債や資本です。"
        ),

        QuizQuestion(
        question: "次のうち、財務諸表の資産の部に含まれないものはどれですか？",
        choices: [
        "受取手形",
        "建物",
        "機械",
        "社債"
        ],
        correctAnswerIndex: 3,
        explanation: "「社債」は負債の部に含まれます。他の選択肢はすべて資産の部に含まれます。"
        ),

        QuizQuestion(
        question: "次のうち、固定資産に該当するものはどれですか？",
        choices: [
        "現金",
        "売掛金",
        "備品",
        "未収収益"
        ],
        correctAnswerIndex: 2,
        explanation: "「備品」は固定資産に該当します。他の選択肢は流動資産です。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書に記載される項目はどれですか？",
        choices: [
        "未払金",
        "減価償却費",
        "売掛金",
        "受取手形"
        ],
        correctAnswerIndex: 1,
        explanation: "「減価償却費」は損益計算書に記載される項目です。他の選択肢は貸借対照表に記載されます。"
        ),
        QuizQuestion(
        question: "次のうち、流動資産に含まれるものはどれですか？",
        choices: [
        "建物",
        "機械装置",
        "短期貸付金",
        "資本金"
        ],
        correctAnswerIndex: 2,
        explanation: "「短期貸付金」は流動資産に含まれます。他の選択肢は固定資産や資本です。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳が必要なものはどれですか？",
        choices: [
        "未払費用の計上",
        "現金の受け取り",
        "売上の計上",
        "仕入の計上"
        ],
        correctAnswerIndex: 0,
        explanation: "「未払費用の計上」は決算整理仕訳が必要です。他の選択肢は通常の取引で行われます。"
        ),

        QuizQuestion(
        question: "次のうち、固定負債に含まれるものはどれですか？",
        choices: [
        "買掛金",
        "短期借入金",
        "長期借入金",
        "受取手形"
        ],
        correctAnswerIndex: 2,
        explanation: "「長期借入金」は固定負債に含まれます。他の選択肢は流動負債や流動資産です。"
        ),

        QuizQuestion(
        question: "次のうち、棚卸資産に含まれないものはどれですか？",
        choices: [
        "原材料",
        "仕掛品",
        "製品",
        "機械"
        ],
        correctAnswerIndex: 3,
        explanation: "「機械」は固定資産に含まれ、棚卸資産には含まれません。"
        ),

        QuizQuestion(
        question: "次のうち、営業外収益に該当するものはどれですか？",
        choices: [
        "売上高",
        "受取利息",
        "売上原価",
        "販売費及び一般管理費"
        ],
        correctAnswerIndex: 1,
        explanation: "「受取利息」は営業外収益に該当します。他の選択肢は営業収益や費用です。"
        ),
        QuizQuestion(
        question: "次のうち、流動負債に該当するものはどれですか？",
        choices: [
        "社債",
        "未払金",
        "資本金",
        "建物"
        ],
        correctAnswerIndex: 1,
        explanation: "「未払金」は流動負債に該当します。他の選択肢は流動負債には該当しません。"
        ),

        QuizQuestion(
        question: "次のうち、固定資産に該当しないものはどれですか？",
        choices: [
        "土地",
        "建物",
        "機械装置",
        "売掛金"
        ],
        correctAnswerIndex: 3,
        explanation: "「売掛金」は流動資産に該当します。他の選択肢は固定資産です。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書の売上総利益に含まれる項目はどれですか？",
        choices: [
        "販売費及び一般管理費",
        "売上高",
        "支払利息",
        "法人税等"
        ],
        correctAnswerIndex: 1,
        explanation: "「売上高」は売上総利益の計算に含まれます。他の選択肢は含まれません。"
        ),

        QuizQuestion(
        question: "次のうち、財務諸表の資産の部に該当するものはどれですか？",
        choices: [
        "未払費用",
        "買掛金",
        "建物",
        "社債"
        ],
        correctAnswerIndex: 2,
        explanation: "「建物」は資産の部に該当します。他の選択肢は資産の部には該当しません。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理事項として必要なものはどれですか？",
        choices: [
        "売上の計上",
        "仕入の計上",
        "減価償却費の計上",
        "現金の受け取り"
        ],
        correctAnswerIndex: 2,
        explanation: "「減価償却費の計上」は決算整理事項として必要です。他の選択肢は通常の取引で行われます。"
        ),
        QuizQuestion(
        question: "次のうち、現金及び現金同等物に含まれないものはどれですか？",
        choices: [
        "普通預金",
        "当座預金",
        "定期預金（3ヶ月）",
        "売掛金"
        ],
        correctAnswerIndex: 3,
        explanation: "「売掛金」は現金及び現金同等物に含まれません。他の選択肢は現金及び現金同等物に含まれます。"
        ),

        QuizQuestion(
        question: "次のうち、営業外費用に該当するものはどれですか？",
        choices: [
        "受取利息",
        "支払利息",
        "売上原価",
        "販売費"
        ],
        correctAnswerIndex: 1,
        explanation: "「支払利息」は営業外費用に該当します。他の選択肢は営業外費用ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳が必要なものはどれですか？",
        choices: [
        "減価償却費の計上",
        "売上の計上",
        "仕入の計上",
        "現金の受け取り"
        ],
        correctAnswerIndex: 0,
        explanation: "「減価償却費の計上」は決算整理仕訳が必要です。他の選択肢は通常の取引で行われます。"
        ),

        QuizQuestion(
        question: "次のうち、棚卸資産に含まれるものはどれですか？",
        choices: [
        "土地",
        "機械装置",
        "原材料",
        "未払金"
        ],
        correctAnswerIndex: 2,
        explanation: "「原材料」は棚卸資産に含まれます。他の選択肢は棚卸資産には含まれません。"
        ),

        QuizQuestion(
        question: "次のうち、財務諸表の純資産の部に含まれる項目はどれですか？",
        choices: [
        "資本金",
        "買掛金",
        "売掛金",
        "支払手形"
        ],
        correctAnswerIndex: 0,
        explanation: "「資本金」は純資産の部に含まれます。他の選択肢は純資産の部には含まれません。"
        ),
        QuizQuestion(
        question: "次のうち、財務諸表において収益として計上される項目はどれですか？",
        choices: [
        "売上高",
        "支払手形",
        "前受収益",
        "仕入高"
        ],
        correctAnswerIndex: 0,
        explanation: "「売上高」は収益として計上されます。他の選択肢は収益ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、流動資産に含まれる項目はどれですか？",
        choices: [
        "建物",
        "備品",
        "売掛金",
        "長期借入金"
        ],
        correctAnswerIndex: 2,
        explanation: "「売掛金」は流動資産に含まれます。他の選択肢は固定資産や負債です。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳で行う必要がないものはどれですか？",
        choices: [
        "減価償却費の計上",
        "貸倒引当金の設定",
        "売掛金の計上",
        "未収収益の計上"
        ],
        correctAnswerIndex: 2,
        explanation: "「売掛金の計上」は通常の取引で行われるもので、決算整理仕訳ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、固定資産に該当するものはどれですか？",
        choices: [
        "商品",
        "機械",
        "売上高",
        "受取手形"
        ],
        correctAnswerIndex: 1,
        explanation: "「機械」は固定資産に該当します。他の選択肢は流動資産や収益です。"
        ),

        QuizQuestion(
        question: "次のうち、財務諸表の負債の部に含まれる項目はどれですか？",
        choices: [
        "資本金",
        "受取手形",
        "短期借入金",
        "売上高"
        ],
        correctAnswerIndex: 2,
        explanation: "「短期借入金」は負債の部に含まれます。他の選択肢は負債の部には含まれません。"
        ),
        QuizQuestion(
        question: "次のうち、貸借対照表の資産の部に含まれるものはどれですか？",
        choices: [
        "未払金",
        "資本金",
        "売掛金",
        "社債"
        ],
        correctAnswerIndex: 2,
        explanation: "「売掛金」は資産の部に含まれます。他の選択肢は負債または資本です。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書の営業利益に含まれる項目はどれですか？",
        choices: [
        "売上高",
        "支払利息",
        "受取配当金",
        "雑収入"
        ],
        correctAnswerIndex: 0,
        explanation: "「売上高」は営業利益に含まれる項目です。他の選択肢は営業外収益や費用です。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳として正しいものはどれですか？",
        choices: [
        "借方 未収収益／貸方 売上",
        "借方 減価償却費／貸方 減価償却累計額",
        "借方 売掛金／貸方 売上",
        "借方 支払利息／貸方 受取利息"
        ],
        correctAnswerIndex: 1,
        explanation: "「借方 減価償却費／貸方 減価償却累計額」が正しい決算整理仕訳です。"
        ),

        QuizQuestion(
        question: "次のうち、棚卸資産に含まれないものはどれですか？",
        choices: [
        "製品",
        "商品",
        "原材料",
        "建物"
        ],
        correctAnswerIndex: 3,
        explanation: "「建物」は固定資産に含まれ、棚卸資産には含まれません。"
        ),

        QuizQuestion(
        question: "次のうち、流動負債に該当するものはどれですか？",
        choices: [
        "未払金",
        "長期借入金",
        "社債",
        "資本金"
        ],
        correctAnswerIndex: 0,
        explanation: "「未払金」は流動負債に該当します。他の選択肢は流動負債には該当しません。"
        ),
        QuizQuestion(
        question: "次のうち、固定資産に含まれるものはどれですか？",
        choices: [
        "売掛金",
        "機械装置",
        "現金",
        "未収収益"
        ],
        correctAnswerIndex: 1,
        explanation: "「機械装置」は固定資産に含まれます。他の選択肢は流動資産や収益です。"
        ),

        QuizQuestion(
        question: "次のうち、流動資産に該当するものはどれですか？",
        choices: [
        "建物",
        "資本金",
        "短期貸付金",
        "社債"
        ],
        correctAnswerIndex: 2,
        explanation: "「短期貸付金」は流動資産に該当します。他の選択肢は流動資産には該当しません。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書に記載される費用の項目はどれですか？",
        choices: [
        "売掛金",
        "支払家賃",
        "受取手形",
        "未払費用"
        ],
        correctAnswerIndex: 1,
        explanation: "「支払家賃」は損益計算書に記載される費用の項目です。他の選択肢は費用の項目ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳が必要なものはどれですか？",
        choices: [
        "売上高の計上",
        "減価償却費の計上",
        "現金の受け取り",
        "貸倒引当金の繰入れ"
        ],
        correctAnswerIndex: 1,
        explanation: "「減価償却費の計上」は決算整理仕訳が必要です。他の選択肢は決算整理仕訳には該当しません。"
        ),

        QuizQuestion(
        question: "次のうち、流動負債に含まれないものはどれですか？",
        choices: [
        "買掛金",
        "短期借入金",
        "前受金",
        "建物"
        ],
        correctAnswerIndex: 3,
        explanation: "「建物」は流動負債に含まれません。固定資産です。他の選択肢はすべて流動負債です。"
        ),
        QuizQuestion(
        question: "次のうち、財務諸表における収益の項目に該当するものはどれですか？",
        choices: [
        "売上高",
        "売掛金",
        "仕入高",
        "支払手形"
        ],
        correctAnswerIndex: 0,
        explanation: "「売上高」は収益の項目に該当します。他の選択肢は収益の項目ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳が必要ないものはどれですか？",
        choices: [
        "減価償却費の計上",
        "未収収益の計上",
        "未払費用の計上",
        "現金の増加"
        ],
        correctAnswerIndex: 3,
        explanation: "「現金の増加」は決算整理仕訳が必要ありません。他の選択肢は決算整理仕訳が必要です。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書の費用の部に含まれる項目はどれですか？",
        choices: [
        "売上高",
        "売掛金",
        "支払利息",
        "前受金"
        ],
        correctAnswerIndex: 2,
        explanation: "「支払利息」は費用の部に含まれます。他の選択肢は損益計算書の費用の部には含まれません。"
        ),

        QuizQuestion(
        question: "次のうち、流動負債に該当しないものはどれですか？",
        choices: [
        "買掛金",
        "未払費用",
        "未払法人税",
        "社債"
        ],
        correctAnswerIndex: 3,
        explanation: "「社債」は固定負債に該当します。他の選択肢は流動負債です。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書の営業外収益に該当する項目はどれですか？",
        choices: [
        "売上高",
        "受取利息",
        "支払利息",
        "売上原価"
        ],
        correctAnswerIndex: 1,
        explanation: "「受取利息」は営業外収益に該当します。他の選択肢は営業外収益には該当しません。"
        ),
        QuizQuestion(
        question: "次のうち、通常の製造業において棚卸資産に含まれないものはどれですか？",
        choices: [
        "商品",
        "製品",
        "原材料",
        "機械装置"
        ],
        correctAnswerIndex: 3,
        explanation: "商品、製品、原材料、仕掛品は棚卸資産です。製造のために継続して使用する機械装置は有形固定資産であり、棚卸資産には含まれません。"
        ),

        QuizQuestion(
        question: "次のうち、固定負債に含まれる項目はどれですか？",
        choices: [
        "短期借入金",
        "前受金",
        "長期借入金",
        "未払法人税"
        ],
        correctAnswerIndex: 2,
        explanation: "「長期借入金」は固定負債に含まれます。他の選択肢は流動負債または資産です。"
        ),

        QuizQuestion(
        question: "次のうち、資本の部に含まれる項目はどれですか？",
        choices: [
        "株主資本",
        "売上高",
        "営業外収益",
        "固定資産売却益"
        ],
        correctAnswerIndex: 0,
        explanation: "「株主資本」は資本の部に含まれます。他の選択肢は損益計算書の項目です。"
        ),

        QuizQuestion(
        question: "次のうち、流動資産に含まれないものはどれですか？",
        choices: [
        "現金",
        "受取手形",
        "売掛金",
        "建物"
        ],
        correctAnswerIndex: 3,
        explanation: "「建物」は固定資産に含まれます。他の選択肢はすべて流動資産に含まれます。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理事項として行う必要がないものはどれですか？",
        choices: [
        "減価償却費の計上",
        "貸倒引当金の設定",
        "前払費用の繰延べ",
        "売上の計上"
        ],
        correctAnswerIndex: 3,
        explanation: "「売上の計上」は決算整理事項ではありません。他の選択肢はすべて決算整理事項です。"
        ),
        QuizQuestion(
        question: "次のうち、損益計算書に含まれる項目はどれですか？",
        choices: [
        "受取手形",
        "未払費用",
        "仕入高",
        "資本金"
        ],
        correctAnswerIndex: 2,
        explanation: "損益計算書には「仕入高」が含まれます。他の選択肢は貸借対照表に含まれます。"
        ),

        QuizQuestion(
        question: "次のうち、決算整理仕訳として正しいものはどれですか？",
        choices: [
        "借方 減価償却費／貸方 減価償却累計額",
        "借方 売上／貸方 売掛金",
        "借方 未収収益／貸方 受取利息",
        "借方 支払利息／貸方 未払利息"
        ],
        correctAnswerIndex: 0,
        explanation: "「借方 減価償却費／貸方 減価償却累計額」が正しい決算整理仕訳です。他の選択肢は決算整理仕訳ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、固定資産に該当しないものはどれですか？",
        choices: [
        "土地",
        "機械",
        "備品",
        "売掛金"
        ],
        correctAnswerIndex: 3,
        explanation: "「売掛金」は流動資産に該当します。他の選択肢はすべて固定資産です。"
        ),

        QuizQuestion(
        question: "次のうち、流動負債に該当するものはどれですか？",
        choices: [
        "社債",
        "未払金",
        "資本金",
        "土地"
        ],
        correctAnswerIndex: 1,
        explanation: "「未払金」は流動負債に該当します。他の選択肢は流動負債ではありません。"
        ),

        QuizQuestion(
        question: "次のうち、引当金の例として適切なものはどれですか？",
        choices: [
        "減価償却累計額",
        "貸倒引当金",
        "売上",
        "資本金"
        ],
        correctAnswerIndex: 1,
        explanation: "「貸倒引当金」は引当金の一例です。他の選択肢は引当金ではありません。"
        ),
        QuizQuestion(
        question: "次のうち、貸借対照表に含まれない項目はどれですか？",
        choices: [
        "資産",
        "負債",
        "資本",
        "費用"
        ],
        correctAnswerIndex: 3,
        explanation: "貸借対照表には「資産」、「負債」、「資本」が含まれますが、「費用」は損益計算書に含まれます。"
        ),

        QuizQuestion(
        question: "次のうち、流動資産に含まれる項目はどれですか？",
        choices: [
        "建物",
        "売掛金",
        "社債",
        "資本金"
        ],
        correctAnswerIndex: 1,
        explanation: "流動資産には「売掛金」が含まれます。「建物」は固定資産、「社債」は負債、「資本金」は純資産です。"
        ),

        QuizQuestion(
        question: "次のうち、損益計算書に記載される項目はどれですか？",
        choices: [
        "資産",
        "負債",
        "収益",
        "資本"
        ],
        correctAnswerIndex: 2,
        explanation: "損益計算書には「収益」と「費用」が記載されます。"
        ),

        QuizQuestion(
        question: "決算整理事項の一つとして、次のうち、引当金の計上に該当するものはどれですか？",
        choices: [
        "減価償却費の計上",
        "貸倒引当金の計上",
        "未収収益の計上",
        "前受収益の計上"
        ],
        correctAnswerIndex: 1,
        explanation: "貸倒引当金の計上は引当金の一つです。他の選択肢は異なる決算整理事項です。"
        ),

        QuizQuestion(
        question: "次のうち、流動負債に含まれる項目はどれですか？",
        choices: [
        "社債",
        "短期借入金",
        "長期借入金",
        "資本金"
        ],
        correctAnswerIndex: 1,
        explanation: "流動負債には「短期借入金」が含まれます。「社債」や「長期借入金」は固定負債、「資本金」は純資産です。"
        ),

    ] + ReviewedBookkeeping2026Questions.grade3ClosingPractice + ChatGPTBookkeeping2026Questions.grade3ClosingPractice + grade3ClosingComprehensiveQuestions
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(initialValue: quizBeginnerList.shuffled())
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .sekkei, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizSystemSekkeiListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizSystemSekkeiListView(isPresenting: .constant(false))
    }
}
