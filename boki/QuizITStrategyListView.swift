//
//  QuizITStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizITStrategyListView: View {
    @Binding var isPresenting: Bool
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
            question: "帳簿組織において、当座預金とは何ですか？",
            choices: [
                "企業が通常の営業活動で使用する現金預金",
                "短期間で返済される負債",
                "企業が固定資産の購入に使用する預金",
                "長期間使用される資産"
            ],
            correctAnswerIndex: 0,
           explanation: "当座預金とは、企業が通常の営業活動で使用する現金預金のことです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、普通預金とは何ですか？",
            choices: [
                "通常の取引で使用する現金預金",
                "短期間で返済される負債",
                "企業が固定資産の購入に使用する預金",
                "長期間使用される資産"
            ],
            correctAnswerIndex: 0,
           explanation: "普通預金とは、通常の取引で使用する現金預金のことです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、手形とは何ですか？",
            choices: [
                "現金の受領を証明する書類",
                "将来の一定期日における支払いを約束する証書",
                "短期間で返済される負債",
                "企業が固定資産の購入に使用する預金"
            ],
            correctAnswerIndex: 1,
           explanation: "手形とは、将来の一定期日における支払いを約束する証書のことです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、小口現金とは何ですか？",
            choices: [
                "企業の短期的な運転資金",
                "日常的な小額の支払いに使用する現金",
                "固定資産の購入に使用する現金",
                "企業の長期的な投資資金"
            ],
            correctAnswerIndex: 1,
           explanation: "小口現金とは、日常的な小額の支払いに使用する現金のことです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、受取手形はどのように分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 0,
           explanation: "受取手形は、流動資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、支払手形はどのように分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 2,
           explanation: "支払手形は、流動負債に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上帳とは何を記録する帳簿ですか？",
            choices: [
                "売上高を記録する",
                "仕入高を記録する",
                "経費を記録する",
                "現金の入出金を記録する"
            ],
            correctAnswerIndex: 0,
           explanation: "売上帳は、企業の売上高を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、仕入帳とは何を記録する帳簿ですか？",
            choices: [
                "売上高を記録する",
                "仕入高を記録する",
                "経費を記録する",
                "現金の入出金を記録する"
            ],
            correctAnswerIndex: 1,
           explanation: "仕入帳は、企業の仕入高を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、決算整理仕訳とは何を指しますか？",
            choices: [
                "日常の取引を記録するための仕訳",
                "決算時に必要な修正を行うための仕訳",
                "仕入れの取引を記録するための仕訳",
                "売上げの取引を記録するための仕訳"
            ],
            correctAnswerIndex: 1,
           explanation: "決算整理仕訳は、決算時に必要な修正を行うための仕訳です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰延税金資産とは何ですか？",
            choices: [
                "将来の税金の支払いを減少させる資産",
                "現在の税金の支払いを減少させる資産",
                "将来の税金の支払いを増加させる資産",
                "現在の税金の支払いを増加させる資産"
            ],
            correctAnswerIndex: 0,
           explanation: "繰延税金資産は、将来の税金の支払いを減少させる資産です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未収収益とは何ですか？",
            choices: [
                "既に受け取ったがまだ記録されていない収益",
                "まだ受け取っていないが発生している収益",
                "未だ支払っていないが発生している費用",
                "支払ったが記録されていない収益"
            ],
            correctAnswerIndex: 1,
           explanation: "未収収益とは、まだ受け取っていないが発生している収益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未払費用とは何ですか？",
            choices: [
                "既に支払ったがまだ記録されていない費用",
                "まだ支払っていないが発生している費用",
                "支払ったが記録されていない収益",
                "受け取ったがまだ記録されていない収益"
            ],
            correctAnswerIndex: 1,
           explanation: "未払費用とは、まだ支払っていないが発生している費用を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰越利益剰余金とは何ですか？",
            choices: [
                "企業の利益から分配された金額",
                "企業の利益から内部に留保された金額",
                "企業の借入金",
                "企業の売上高"
            ],
            correctAnswerIndex: 1,
           explanation: "繰越利益剰余金は、企業の利益から内部に留保された金額です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、減価償却累計額とは何ですか？",
            choices: [
                "固定資産の購入費用",
                "固定資産の価値が減少した総額",
                "企業の借入金総額",
                "企業の売上高"
            ],
            correctAnswerIndex: 1,
           explanation: "減価償却累計額は、固定資産の価値が減少した総額を示します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業利益とは何ですか？",
            choices: [
                "売上高から売上原価を差し引いた後の利益",
                "売上高から売上原価および営業費用を差し引いた後の利益",
                "総収益から総費用を差し引いた後の利益",
                "売上高から全ての費用を差し引いた後の利益"
            ],
            correctAnswerIndex: 1,
           explanation: "営業利益は、売上高から売上原価および営業費用を差し引いた後の利益です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、純利益とは何ですか？",
            choices: [
                "収益から費用を差し引いた後の利益",
                "総売上高",
                "営業利益",
                "売上総利益"
            ],
            correctAnswerIndex: 0,
           explanation: "純利益とは、収益から全ての費用を差し引いた後の利益です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、帳簿とは何ですか？",
            choices: [
                "収益と費用を記録するための書類",
                "企業の取引や財務状況を記録するための書類",
                "商品の仕入れと販売を記録するための書類",
                "税務申告を行うための書類"
            ],
            correctAnswerIndex: 1,
           explanation: "帳簿は、企業の取引や財務状況を記録するための書類です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、補助元帳とは何ですか？",
            choices: [
                "主要な帳簿の補助として、特定の取引を詳細に記録する帳簿",
                "企業の収益を記録する帳簿",
                "企業の費用を記録する帳簿",
                "企業の現金取引を記録する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "補助元帳は、主要な帳簿の補助として、特定の取引を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、原価計算とは何ですか？",
            choices: [
                "商品の販売価格を計算すること",
                "商品の製造や販売にかかる費用を計算すること",
                "企業の利益を計算すること",
                "企業の税額を計算すること"
            ],
            correctAnswerIndex: 1,
           explanation: "原価計算は、商品の製造や販売にかかる費用を計算することです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、損益分岐点とは何ですか？",
            choices: [
                "企業が収益を最大化する点",
                "企業が利益を出すために必要な売上高",
                "企業が費用を最小化する点",
                "企業が赤字を出すために必要な売上高"
            ],
            correctAnswerIndex: 1,
           explanation: "損益分岐点は、企業が利益を出すために必要な売上高です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、簿記の基本的な目的は何ですか？",
            choices: [
                "税務申告を行うため",
                "企業の財務状況を明確にするため",
                "従業員の給与を計算するため",
                "商品の仕入れと販売を記録するため"
            ],
            correctAnswerIndex: 1,
           explanation: "簿記の基本的な目的は、企業の財務状況を明確にするためです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、収益はどのように分類されますか？",
            choices: [
                "営業収益と営業外収益",
                "営業費用と営業外費用",
                "流動資産と固定資産",
                "流動負債と固定負債"
            ],
            correctAnswerIndex: 0,
           explanation: "収益は、営業収益と営業外収益に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、費用はどのように分類されますか？",
            choices: [
                "営業収益と営業外収益",
                "営業費用と営業外費用",
                "流動資産と固定資産",
                "流動負債と固定負債"
            ],
            correctAnswerIndex: 1,
           explanation: "費用は、営業費用と営業外費用に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業外収益とは何ですか？",
            choices: [
                "企業の通常の営業活動から生じる収益",
                "企業の通常の営業活動以外から生じる収益",
                "企業の売上高",
                "企業の現金の残高"
            ],
            correctAnswerIndex: 1,
           explanation: "営業外収益とは、企業の通常の営業活動以外から生じる収益です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業外費用とは何ですか？",
            choices: [
                "企業の通常の営業活動から生じる費用",
                "企業の通常の営業活動以外から生じる費用",
                "企業の仕入れ原価",
                "企業の減価償却費"
            ],
            correctAnswerIndex: 1,
           explanation: "営業外費用とは、企業の通常の営業活動以外から生じる費用です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、収益認識基準とは何ですか？",
            choices: [
                "収益が現金で受け取られた時点で認識する基準",
                "収益が発生した時点で認識する基準",
                "収益が請求書に記載された時点で認識する基準",
                "収益が支払われた時点で認識する基準"
            ],
            correctAnswerIndex: 1,
           explanation: "収益認識基準とは、収益が発生した時点で認識する基準です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、費用認識基準とは何ですか？",
            choices: [
                "費用が現金で支払われた時点で認識する基準",
                "費用が発生した時点で認識する基準",
                "費用が請求書に記載された時点で認識する基準",
                "費用が収益として認識された時点で認識する基準"
            ],
            correctAnswerIndex: 1,
           explanation: "費用認識基準とは、費用が発生した時点で認識する基準です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰延資産はどのような目的で計上されますか？",
            choices: [
                "長期間にわたる支出の費用化を遅らせるため",
                "短期間の支出を早期に費用化するため",
                "収益の発生を遅らせるため",
                "資産の評価を高めるため"
            ],
            correctAnswerIndex: 0,
           explanation: "繰延資産は、長期間にわたる支出の費用化を遅らせるために計上されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、棚卸資産はどのように分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 0,
           explanation: "棚卸資産は、流動資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、短期借入金はどのように分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 2,
           explanation: "短期借入金は、1年以内に返済予定の借入金であり、流動負債に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、経常利益はどのように計算されますか？",
            choices: [
                "営業利益から営業外収益および営業外費用を加減した利益",
                "収益から全ての費用を差し引いた後の利益",
                "総売上高から総費用を差し引いた後の利益",
                "売上総利益から営業費用を差し引いた後の利益"
            ],
            correctAnswerIndex: 0,
           explanation: "経常利益は、営業利益に営業外収益を加え、営業外費用を差し引いた後の利益です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上総利益はどのように計算されますか？",
            choices: [
                "売上高から営業費用を差し引いた後の利益",
                "売上高から売上原価を差し引いた後の利益",
                "売上高から営業外費用を差し引いた後の利益",
                "売上高から営業外収益を差し引いた後の利益"
            ],
            correctAnswerIndex: 1,
           explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、自己資本比率はどのように計算されますか？",
            choices: [
                "純資産 ÷ 総資産 × 100",
                "流動資産 ÷ 総資産 × 100",
                "純資産 ÷ 流動負債 × 100",
                "流動資産 ÷ 固定負債 × 100"
            ],
            correctAnswerIndex: 0,
           explanation: "自己資本比率は、純資産を総資産で割り、100を掛けたものです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、費用の前払とは何を指しますか？",
            choices: [
                "費用の支出を後払いにすること",
                "将来の費用のためにあらかじめ支払うこと",
                "未だ受け取っていない収益を計上すること",
                "既に受け取った収益を計上すること"
            ],
            correctAnswerIndex: 1,
           explanation: "費用の前払とは、将来の費用のためにあらかじめ支払うことを指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、収益の繰延とは何を指しますか？",
            choices: [
                "収益の発生を早めること",
                "将来の収益のためにあらかじめ受け取った金額を後の会計期間に繰り越すこと",
                "収益の発生を遅らせること",
                "収益を直ちに計上すること"
            ],
            correctAnswerIndex: 1,
           explanation: "収益の繰延とは、将来の収益のためにあらかじめ受け取った金額を後の会計期間に繰り越すことを指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未収収益はどのように分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 0,
           explanation: "未収収益は、まだ受け取っていないが発生している収益であり、流動資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、引当金の設定目的は何ですか？",
            choices: [
                "将来の特定の費用や損失に備えるため",
                "現在の負債を減らすため",
                "資産の評価を高めるため",
                "収益を増やすため"
            ],
            correctAnswerIndex: 0,
           explanation: "引当金は、将来の特定の費用や損失に備えて計上される金額です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業利益はどのように計算されますか？",
            choices: [
                "売上高から売上原価を差し引いた後の利益",
                "売上高から売上原価および営業費用を差し引いた後の利益",
                "総収益から総費用を差し引いた後の利益",
                "売上高から全ての費用を差し引いた後の利益"
            ],
            correctAnswerIndex: 1,
           explanation: "営業利益は、売上高から売上原価および営業費用を差し引いた後の利益です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、貸倒引当金は何を目的に計上されますか？",
            choices: [
                "将来の売上の増加に備えるため",
                "売掛金や貸付金の回収不能に備えるため",
                "固定資産の減価償却に備えるため",
                "在庫の評価減に備えるため"
            ],
            correctAnswerIndex: 1,
           explanation: "貸倒引当金は、売掛金や貸付金の回収不能に備えるために計上されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、支払手形はどのような性質を持つ負債ですか？",
            choices: [
                "短期負債",
                "長期負債",
                "流動資産",
                "固定資産"
            ],
            correctAnswerIndex: 0,
           explanation: "支払手形は、通常1年以内に支払う短期負債として分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売掛金の回収期間を短縮するために企業が取るべき行動はどれですか？",
            choices: [
                "仕入先への支払いを遅らせる",
                "売上を増やす",
                "顧客へのクレジット期間を短縮する",
                "在庫を増やす"
            ],
            correctAnswerIndex: 2,
           explanation: "顧客へのクレジット期間を短縮することで、売掛金の回収期間を短縮できます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、減価償却はどのような資産に適用されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "純資産"
            ],
            correctAnswerIndex: 1,
           explanation: "減価償却は、長期間にわたって使用される固定資産に適用されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、資本金はどのように分類されますか？",
            choices: [
                "流動負債",
                "流動資産",
                "純資産",
                "固定資産"
            ],
            correctAnswerIndex: 2,
           explanation: "資本金は、企業の元手となる資金であり、純資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未収金とは何を指しますか？",
            choices: [
                "既に支払ったがまだ記録されていない費用",
                "未だ受け取っていないが発生している収益",
                "未だ支払っていないが発生している費用",
                "既に受け取ったがまだ記録されていない収益"
            ],
            correctAnswerIndex: 1,
           explanation: "未収金とは、未だ受け取っていないが発生している収益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰延資産はどのような目的で計上されますか？",
            choices: [
                "長期間にわたる支出の費用化を遅らせるため",
                "短期間の支出を早期に費用化するため",
                "収益の発生を遅らせるため",
                "資産の評価を高めるため"
            ],
            correctAnswerIndex: 0,
           explanation: "繰延資産は、長期間にわたる支出の費用化を遅らせるために計上されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、固定負債はどのような性質を持つ負債ですか？",
            choices: [
                "1年以内に返済予定の負債",
                "長期間（通常1年以上）にわたって返済予定の負債",
                "流動資産",
                "固定資産"
            ],
            correctAnswerIndex: 1,
           explanation: "固定負債は、長期間（通常1年以上）にわたって返済予定の負債です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、流動比率はどのように計算されますか？",
            choices: [
                "流動資産 ÷ 流動負債 × 100",
                "固定資産 ÷ 流動負債 × 100",
                "流動資産 ÷ 固定負債 × 100",
                "固定資産 ÷ 固定負債 × 100"
            ],
            correctAnswerIndex: 0,
           explanation: "流動比率は、流動資産を流動負債で割り、100を掛けたものです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、自己資本比率はどのように計算されますか？",
            choices: [
                "純資産 ÷ 総資産 × 100",
                "流動資産 ÷ 総資産 × 100",
                "純資産 ÷ 流動負債 × 100",
                "流動資産 ÷ 固定負債 × 100"
            ],
            correctAnswerIndex: 0,
           explanation: "自己資本比率は、純資産を総資産で割り、100を掛けたものです。"
            ),
            QuizQuestion(
            question: "帳簿組織において、費用の前払とは何を指しますか？",
            choices: [
                "費用の支出を後払いにすること",
                "将来の費用のためにあらかじめ支払うこと",
                "未だ受け取っていない収益を計上すること",
                "既に受け取った収益を計上すること"
            ],
            correctAnswerIndex: 1,
           explanation: "費用の前払とは、将来の費用のためにあらかじめ支払うことを指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、収益の繰延とは何を指しますか？",
            choices: [
                "収益の発生を早めること",
                "将来の収益のためにあらかじめ受け取った金額を後の会計期間に繰り越すこと",
                "収益の発生を遅らせること",
                "収益を直ちに計上すること"
            ],
            correctAnswerIndex: 1,
           explanation: "収益の繰延とは、将来の収益のためにあらかじめ受け取った金額を後の会計期間に繰り越すことを指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上の計上時期はどのように決定されますか？",
            choices: [
                "商品が顧客に発送された時点",
                "顧客からの注文を受けた時点",
                "商品の製造が完了した時点",
                "現金を受け取った時点"
            ],
            correctAnswerIndex: 0,
           explanation: "売上は通常、商品が顧客に発送された時点で計上されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、受取利息はどの勘定科目に分類されますか？",
            choices: [
                "営業外収益",
                "営業外費用",
                "売上高",
                "仕入高"
            ],
            correctAnswerIndex: 0,
           explanation: "受取利息は、企業の通常の営業活動以外から生じる収益であり、営業外収益に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、支払利息はどの勘定科目に分類されますか？",
            choices: [
                "営業外収益",
                "営業外費用",
                "売上高",
                "仕入高"
            ],
            correctAnswerIndex: 1,
           explanation: "支払利息は、企業の通常の営業活動以外から生じる費用であり、営業外費用に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、仕訳帳はどのような役割を果たしますか？",
            choices: [
                "取引を勘定科目ごとに記録する",
                "取引を発生順に記録する",
                "勘定科目の残高を集計する",
                "現金の出納を管理する"
            ],
            correctAnswerIndex: 1,
           explanation: "仕訳帳は、企業の取引を発生順に記録する帳簿であり、取引の日時と内容を詳細に記録します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上総利益はどのように計算されますか？",
            choices: [
                "売上高から営業費用を差し引く",
                "売上高から売上原価を差し引く",
                "売上高から営業外費用を差し引く",
                "売上高から営業外収益を差し引く"
            ],
            correctAnswerIndex: 1,
           explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、短期借入金はどの勘定科目に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 2,
           explanation: "短期借入金は、1年以内に返済予定の借入金であり、流動負債に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、固定資産はどの勘定科目に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 1,
           explanation: "固定資産は、長期間使用される資産であり、固定資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、前払費用はどの勘定科目に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 0,
           explanation: "前払費用は、将来の費用のためにあらかじめ支払った金額であり、流動資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未払費用はどの勘定科目に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 2,
           explanation: "未払費用は、まだ支払っていないが発生している費用であり、流動負債に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売掛金はどの勘定科目に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 0,
           explanation: "売掛金は、顧客に対する売上代金の未収分であり、流動資産に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、買掛金はどの勘定科目に分類されますか？",
            choices: [
                "流動資産",
                "固定資産",
                "流動負債",
                "固定負債"
            ],
            correctAnswerIndex: 2,
           explanation: "買掛金は、仕入先に対する未払い分であり、流動負債に分類されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、純資産はどのように計算されますか？",
            choices: [
                "資産から負債を差し引いた残高",
                "負債から資産を差し引いた残高",
                "収益から費用を差し引いた残高",
                "費用から収益を差し引いた残高"
            ],
            correctAnswerIndex: 0,
           explanation: "純資産は、資産から負債を差し引いた残高を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、収益はどのように計上されますか？",
            choices: [
                "取引が成立した時点で計上する",
                "現金を受け取った時点で計上する",
                "商品を発送した時点で計上する",
                "請求書を発行した時点で計上する"
            ],
            correctAnswerIndex: 0,
           explanation: "収益は、取引が成立した時点で計上されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、費用はどのように計上されますか？",
            choices: [
                "支出が発生した時点で計上する",
                "現金を支払った時点で計上する",
                "商品を受け取った時点で計上する",
                "請求書を受け取った時点で計上する"
            ],
            correctAnswerIndex: 0,
           explanation: "費用は、支出が発生した時点で計上されます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上帳とは何を記録する帳簿ですか？",
            choices: [
                "売上高を記録する",
                "仕入高を記録する",
                "経費を記録する",
                "現金の入出金を記録する"
            ],
            correctAnswerIndex: 0,
           explanation: "売上帳は、企業の売上高を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、仕入帳とは何を記録する帳簿ですか？",
            choices: [
                "売上高を記録する",
                "仕入高を記録する",
                "経費を記録する",
                "現金の入出金を記録する"
            ],
            correctAnswerIndex: 1,
           explanation: "仕入帳は、企業の仕入高を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、現金過不足とは何ですか？",
            choices: [
                "現金の不足のみを記録する",
                "現金の過不足を記録する",
                "売上高を記録する",
                "仕入高を記録する"
            ],
            correctAnswerIndex: 1,
           explanation: "現金過不足は、現金の過不足を記録するための勘定科目です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、棚卸資産とは何を指しますか？",
            choices: [
                "企業が保有する現金",
                "販売を目的として保有する商品や製品",
                "短期間で現金化される資産",
                "長期間にわたって使用される資産"
            ],
            correctAnswerIndex: 1,
           explanation: "棚卸資産とは、販売を目的として保有する商品や製品を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、総勘定元帳はどのように利用されますか？",
            choices: [
                "収入と支出を管理するため",
                "各勘定科目ごとの残高を把握するため",
                "取引を発生順に記録するため",
                "在庫の管理をするため"
            ],
            correctAnswerIndex: 1,
           explanation: "総勘定元帳は、各勘定科目ごとの取引記録と残高を管理するための帳簿です。仕訳帳に記載された取引を勘定科目ごとに集計します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、買掛金元帳はどのように利用されますか？",
            choices: [
                "現金の出納を管理する",
                "売掛金の回収状況を管理する",
                "買掛金の支払状況を管理する",
                "仕入れた商品の在庫を管理する"
            ],
            correctAnswerIndex: 2,
           explanation: "買掛金元帳は、仕入先ごとに買掛金の発生と支払の状況を管理するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、資本金とは何を指しますか？",
            choices: [
                "企業の借入金",
                "企業の元手となる出資金",
                "企業の売上高",
                "企業の経費"
            ],
            correctAnswerIndex: 1,
           explanation: "資本金とは、企業の元手となる出資金を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、試算表の目的は何ですか？",
            choices: [
                "財務諸表を作成するため",
                "勘定科目ごとの残高を確認するため",
                "取引を日時順に記録するため",
                "現金の入出金を管理するため"
            ],
            correctAnswerIndex: 1,
           explanation: "試算表は、一定期間の取引を集計し、各勘定科目ごとの残高を確認するために作成される表です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、仕訳帳とは何ですか？",
            choices: [
                "取引を日時順に記録する帳簿",
                "財産目録を記録する帳簿",
                "収入と支出を記録する帳簿",
                "会計年度ごとの貸借対照表を作成する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "仕訳帳とは、企業の取引を発生順に記録する帳簿です。取引が発生した日時と内容を記録します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、貸借対照表は何を示しますか？",
            choices: [
                "企業の一定期間の収益と費用",
                "企業の現金の流れ",
                "企業の一定時点の資産、負債および純資産の状況",
                "企業の売掛金の状況"
            ],
            correctAnswerIndex: 2,
           explanation: "貸借対照表は、企業の一定時点の資産、負債および純資産の状況を示す財務諸表です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、損益計算書の目的は何ですか？",
            choices: [
                "企業の一定期間の収益と費用を記録する",
                "企業の現金の流れを記録する",
                "企業の資産と負債を記録する",
                "企業の純資産を記録する"
            ],
            correctAnswerIndex: 0,
           explanation: "損益計算書は、企業の一定期間の収益と費用を記録し、当期純利益または純損失を計算するための財務諸表です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、固定資産とは何ですか？",
            choices: [
                "1年以内に現金化できる資産",
                "長期間使用される資産",
                "負債",
                "純資産"
            ],
            correctAnswerIndex: 1,
           explanation: "固定資産とは、長期間使用される資産を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、前払費用とは何ですか？",
            choices: [
                "将来の費用のためにあらかじめ支払った金額",
                "未だ受け取っていない収益",
                "支払った法人税",
                "一時的に立て替えて支払った金額"
            ],
            correctAnswerIndex: 0,
           explanation: "前払費用とは、将来の費用のためにあらかじめ支払った金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上勘定とは何ですか？",
            choices: [
                "企業の売上高を記録するための勘定科目",
                "企業の仕入れを記録するための勘定科目",
                "企業の現金の入出金を記録するための勘定科目",
                "企業の固定資産を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "売上勘定とは、企業の売上高を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、固定負債とは何ですか？",
            choices: [
                "長期間（通常1年以上）に返済予定の負債",
                "短期間（通常1年以内）に返済予定の負債",
                "純資産",
                "流動資産"
            ],
            correctAnswerIndex: 0,
           explanation: "固定負債とは、長期間（通常1年以上）に返済予定の負債を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、減価償却費とは何ですか？",
            choices: [
                "固定資産の購入費用",
                "固定資産の価値が時間の経過とともに減少する分を費用として計上する金額",
                "借入金の利息",
                "短期負債の返済額"
            ],
            correctAnswerIndex: 1,
           explanation: "減価償却費とは、固定資産の価値が時間の経過とともに減少する分を費用として計上する金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業外収益とは何を指しますか？",
            choices: [
                "企業の通常の営業活動から生じる収益",
                "企業の通常の営業活動以外から生じる収益",
                "企業の売上高",
                "企業の現金の残高"
            ],
            correctAnswerIndex: 1,
           explanation: "営業外収益とは、企業の通常の営業活動以外から生じる収益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業外収益とは何を指しますか？",
            choices: [
                "企業の通常の営業活動から生じる収益",
                "企業の通常の営業活動以外から生じる収益",
                "企業の売上高",
                "企業の現金の残高"
            ],
            correctAnswerIndex: 1,
           explanation: "営業外収益とは、企業の通常の営業活動以外から生じる収益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業外費用とは何を指しますか？",
            choices: [
                "企業の通常の営業活動から生じる費用",
                "企業の通常の営業活動以外から生じる費用",
                "企業の仕入れ原価",
                "企業の減価償却費"
            ],
            correctAnswerIndex: 1,
           explanation: "営業外費用とは、企業の通常の営業活動以外から生じる費用を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、純利益とは何ですか？",
            choices: [
                "収益から費用を差し引いた後の利益",
                "総売上高",
                "営業利益",
                "売上総利益"
            ],
            correctAnswerIndex: 0,
           explanation: "純利益とは、収益から全ての費用を差し引いた後の利益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、経常利益とは何ですか？",
            choices: [
                "営業利益から営業外収益および営業外費用を加減した利益",
                "収益から全ての費用を差し引いた後の利益",
                "総売上高",
                "売上総利益"
            ],
            correctAnswerIndex: 0,
           explanation: "経常利益とは、営業利益に営業外収益を加え、営業外費用を差し引いた後の利益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、営業利益とは何ですか？",
            choices: [
                "売上高から売上原価を差し引いた利益",
                "売上高から売上原価および営業費用を差し引いた利益",
                "収益から全ての費用を差し引いた後の利益",
                "総売上高"
            ],
            correctAnswerIndex: 1,
           explanation: "営業利益とは、売上高から売上原価および営業費用を差し引いた後の利益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上総利益とは何ですか？",
            choices: [
                "売上高から売上原価を差し引いた利益",
                "収益から全ての費用を差し引いた後の利益",
                "総売上高",
                "営業利益"
            ],
            correctAnswerIndex: 0,
           explanation: "売上総利益とは、売上高から売上原価を差し引いた後の利益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、当期純利益とは何ですか？",
            choices: [
                "総売上高",
                "営業利益",
                "経常利益",
                "税引後純利益"
            ],
            correctAnswerIndex: 3,
           explanation: "当期純利益とは、経常利益から特別利益および特別損失を加減し、税金を差し引いた後の最終的な利益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、流動比率とは何ですか？",
            choices: [
                "流動資産と流動負債の比率",
                "固定資産と流動資産の比率",
                "総資産と総負債の比率",
                "純資産と総資産の比率"
            ],
            correctAnswerIndex: 0,
           explanation: "流動比率とは、流動資産と流動負債の比率を指し、短期的な支払能力を示す指標です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、固定比率とは何ですか？",
            choices: [
                "固定資産と純資産の比率",
                "流動資産と流動負債の比率",
                "総資産と総負債の比率",
                "固定資産と流動資産の比率"
            ],
            correctAnswerIndex: 0,
           explanation: "固定比率とは、固定資産と純資産の比率を指し、長期的な財務安定性を示す指標です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、損益分岐点とは何ですか？",
            choices: [
                "総売上高が総費用に等しくなる点",
                "営業利益が最大となる点",
                "収益が最大となる点",
                "費用が最小となる点"
            ],
            correctAnswerIndex: 0,
           explanation: "損益分岐点とは、総売上高が総費用に等しくなり、利益がゼロとなる点を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、流動負債とは何ですか？",
            choices: [
                "長期間にわたる負債",
                "短期間（通常1年以内）に返済予定の負債",
                "純資産",
                "流動資産"
            ],
            correctAnswerIndex: 1,
           explanation: "流動負債とは、短期間（通常1年以内）に返済予定の負債を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未払費用とは何ですか？",
            choices: [
                "既に支払ったがまだ記録されていない費用",
                "まだ支払っていないが発生している費用",
                "支払ったが記録されていない収益",
                "受け取ったがまだ記録されていない収益"
            ],
            correctAnswerIndex: 1,
           explanation: "未払費用とは、まだ支払っていないが発生している費用を指します。"
            ),
            QuizQuestion(
            question: "簿記における固定資産台帳はどのような役割を果たしますか？",
            choices: [
                "現金の入出金を管理する",
                "売掛金の管理をする",
                "固定資産の取得、減価償却、売却を記録する",
                "短期負債の管理をする"
            ],
            correctAnswerIndex: 2,
           explanation: "固定資産台帳は、企業が所有する固定資産の取得、減価償却、売却などの詳細を記録する帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売掛金元帳はどのように利用されますか？",
            choices: [
                "現金の出納を管理する",
                "売掛金の回収状況を把握する",
                "仕入の状況を記録する",
                "支払手形の管理をする"
            ],
            correctAnswerIndex: 1,
           explanation: "売掛金元帳は、顧客ごとの売掛金の状況を管理し、回収状況を把握するための帳簿です。取引先ごとに売掛金の発生と回収を記録します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、買掛金元帳はどのように利用されますか？",
            choices: [
                "現金の出納を管理する",
                "売掛金の回収状況を管理する",
                "買掛金の支払状況を管理する",
                "仕入れた商品の在庫を管理する"
            ],
            correctAnswerIndex: 2,
           explanation: "買掛金元帳は、仕入先ごとに買掛金の発生と支払の状況を管理するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰延資産とは何ですか？",
            choices: [
                "長期間にわたって使用される資産",
                "支出された費用のうち、将来の期間にわたって費用として配分されるもの",
                "企業が保有する現金",
                "短期間で現金化される資産"
            ],
            correctAnswerIndex: 1,
           explanation: "繰延資産とは、支出された費用のうち、将来の期間にわたって費用として配分されるものを指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未収金とは何を指しますか？",
            choices: [
                "未だ受け取っていないが発生している収益",
                "既に受け取ったがまだ記録されていない収益",
                "未だ支払っていないが発生している費用",
                "既に支払ったがまだ記録されていない費用"
            ],
            correctAnswerIndex: 0,
           explanation: "未収金とは、未だ受け取っていないが発生している収益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、棚卸資産とは何ですか？",
            choices: [
                "企業が保有する現金",
                "販売を目的として保有する商品や製品",
                "短期間で現金化される資産",
                "長期間にわたって使用される資産"
            ],
            correctAnswerIndex: 1,
           explanation: "棚卸資産とは、販売を目的として保有する商品や製品を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、消耗品費とは何を指しますか？",
            choices: [
                "企業の固定資産の価値が時間の経過とともに減少する分を費用として計上する金額",
                "企業の日常業務で使用する消耗品にかかる費用",
                "企業の売上高",
                "企業が保有する現金"
            ],
            correctAnswerIndex: 1,
           explanation: "消耗品費とは、企業の日常業務で使用する消耗品にかかる費用を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未収収益とは何を指しますか？",
            choices: [
                "既に受け取ったがまだ記録されていない収益",
                "まだ受け取っていないが発生している収益",
                "未だ支払っていないが発生している費用",
                "支払ったが記録されていない収益"
            ],
            correctAnswerIndex: 1,
           explanation: "未収収益とは、まだ受け取っていないが発生している収益を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、短期借入金とは何ですか？",
            choices: [
                "長期間にわたって返済される借入金",
                "1年以内に返済予定の借入金",
                "企業が保有する現金",
                "企業の売上高"
            ],
            correctAnswerIndex: 1,
           explanation: "短期借入金とは、1年以内に返済予定の借入金を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上原価とは何を指しますか？",
            choices: [
                "商品の販売価格",
                "商品の仕入れ原価と製造原価の合計",
                "販売促進費",
                "事務費用"
            ],
            correctAnswerIndex: 1,
           explanation: "売上原価とは、商品の仕入れ原価と製造原価の合計を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、減価償却費とは何を指しますか？",
            choices: [
                "固定資産の購入費用",
                "固定資産の価値が時間の経過とともに減少する分を費用として計上する金額",
                "借入金の利息",
                "短期負債の返済額"
            ],
            correctAnswerIndex: 1,
           explanation: "減価償却費とは、固定資産の価値が時間の経過とともに減少する分を費用として計上する金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、流動資産とは何を指しますか？",
            choices: [
                "1年以内に現金化できる資産",
                "固定資産",
                "負債",
                "純資産"
            ],
            correctAnswerIndex: 0,
           explanation: "流動資産とは、1年以内に現金化できる資産を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、固定資産とは何を指しますか？",
            choices: [
                "1年以内に現金化できる資産",
                "長期間使用される資産",
                "負債",
                "純資産"
            ],
            correctAnswerIndex: 1,
           explanation: "固定資産とは、長期間使用される資産を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、流動負債とは何を指しますか？",
            choices: [
                "長期間にわたる負債",
                "短期間（通常1年以内）に返済予定の負債",
                "純資産",
                "流動資産"
            ],
            correctAnswerIndex: 1,
           explanation: "流動負債とは、短期間（通常1年以内）に返済予定の負債を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、純資産とは何を指しますか？",
            choices: [
                "資産から負債を差し引いた残りの資本",
                "全ての資産の総額",
                "全ての負債の総額",
                "年間の収益と費用の差額"
            ],
            correctAnswerIndex: 0,
           explanation: "純資産とは、資産から負債を差し引いた残りの資本を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、引当金とは何を指しますか？",
            choices: [
                "将来の特定の費用や損失に備えてあらかじめ計上する金額",
                "現在の負債の総額",
                "未だ受け取っていない収益",
                "一時的に立て替えて支払った金額"
            ],
            correctAnswerIndex: 0,
           explanation: "引当金とは、将来の特定の費用や損失に備えてあらかじめ計上する金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、貸倒引当金とは何を指しますか？",
            choices: [
                "売掛金や貸付金などが回収不能となる可能性に備えて計上する金額",
                "企業の現金の残高",
                "将来の収益に備えて計上する金額",
                "一時的に立て替えて支払った金額"
            ],
            correctAnswerIndex: 0,
           explanation: "貸倒引当金とは、売掛金や貸付金などが回収不能となる可能性に備えて計上する金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、前払費用とは何を指しますか？",
            choices: [
                "将来の費用のためにあらかじめ支払った金額",
                "未だ受け取っていない収益",
                "支払った法人税",
                "一時的に立て替えて支払った金額"
            ],
            correctAnswerIndex: 0,
           explanation: "前払費用とは、将来の費用のためにあらかじめ支払った金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰延収益とは何を指しますか？",
            choices: [
                "将来の収益のためにあらかじめ受け取った金額",
                "未だ支払っていない費用",
                "支払った法人税",
                "一時的に立て替えて支払った金額"
            ],
            correctAnswerIndex: 0,
           explanation: "繰延収益とは、将来の収益のためにあらかじめ受け取った金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、利益剰余金とは何を指しますか？",
            choices: [
                "企業が稼いだ利益のうち、内部に留保された金額",
                "企業が外部から調達した資金",
                "企業の売上高",
                "企業の固定資産の価値"
            ],
            correctAnswerIndex: 0,
           explanation: "利益剰余金とは、企業が稼いだ利益のうち、内部に留保された金額を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織における現金勘定とは何を指しますか？",
            choices: [
                "現金の入出金を管理するための勘定科目",
                "売掛金の管理をするための勘定科目",
                "買掛金の支払を管理するための勘定科目",
                "固定資産の管理をするための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "現金勘定とは、現金の入出金を管理するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、受取手形勘定とは何を指しますか？",
            choices: [
                "受け取った手形の金額を管理するための勘定科目",
                "支払った手形の金額を管理するための勘定科目",
                "売掛金の管理をするための勘定科目",
                "買掛金の支払を管理するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "受取手形勘定とは、受け取った手形の金額を管理するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、支払手形勘定とは何を指しますか？",
            choices: [
                "受け取った手形の金額を管理するための勘定科目",
                "支払った手形の金額を管理するための勘定科目",
                "売掛金の管理をするための勘定科目",
                "買掛金の支払を管理するための勘定科目"
            ],
            correctAnswerIndex: 1,
           explanation: "支払手形勘定とは、支払った手形の金額を管理するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、売上勘定とは何を指しますか？",
            choices: [
                "企業の売上高を記録するための勘定科目",
                "企業の仕入れを記録するための勘定科目",
                "企業の現金の入出金を記録するための勘定科目",
                "企業の固定資産を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "売上勘定とは、企業の売上高を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、仕入勘定とは何を指しますか？",
            choices: [
                "企業の売上高を記録するための勘定科目",
                "企業の仕入れを記録するための勘定科目",
                "企業の現金の入出金を記録するための勘定科目",
                "企業の固定資産を記録するための勘定科目"
            ],
            correctAnswerIndex: 1,
           explanation: "仕入勘定とは、企業の仕入れを記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、雑収入勘定とは何を指しますか？",
            choices: [
                "通常の営業活動以外から得られる収入を記録するための勘定科目",
                "企業の売上高を記録するための勘定科目",
                "企業の仕入れを記録するための勘定科目",
                "企業の現金の入出金を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "雑収入勘定とは、通常の営業活動以外から得られる収入を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、雑費勘定とは何を指しますか？",
            choices: [
                "通常の営業活動以外で発生する費用を記録するための勘定科目",
                "企業の売上高を記録するための勘定科目",
                "企業の仕入れを記録するための勘定科目",
                "企業の現金の入出金を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "雑費勘定とは、通常の営業活動以外で発生する費用を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、未払法人税勘定とは何を指しますか？",
            choices: [
                "まだ支払っていない法人税を記録するための勘定科目",
                "支払った法人税を記録するための勘定科目",
                "未だ受け取っていない収益を記録するための勘定科目",
                "一時的に立て替えて支払った金額を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "未払法人税勘定とは、まだ支払っていない法人税を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、前払費用勘定とは何を指しますか？",
            choices: [
                "将来の費用のためにあらかじめ支払った金額を記録するための勘定科目",
                "未だ受け取っていない収益を記録するための勘定科目",
                "支払った法人税を記録するための勘定科目",
                "一時的に立て替えて支払った金額を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "前払費用勘定とは、将来の費用のためにあらかじめ支払った金額を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、繰延収益勘定とは何を指しますか？",
            choices: [
                "将来の収益のためにあらかじめ受け取った金額を記録するための勘定科目",
                "未だ支払っていない費用を記録するための勘定科目",
                "支払った法人税を記録するための勘定科目",
                "一時的に立て替えて支払った金額を記録するための勘定科目"
            ],
            correctAnswerIndex: 0,
           explanation: "繰延収益勘定とは、将来の収益のためにあらかじめ受け取った金額を記録するための勘定科目を指します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、決算整理とは何を指しますか？",
            choices: [
                "毎日の取引を記録すること",
                "年度末に収益と費用を確定し、財務諸表を作成するための手続き",
                "月次決算を行う手続き",
                "固定資産の減価償却を計算する手続き"
            ],
            correctAnswerIndex: 1,
           explanation: "決算整理とは、年度末に収益と費用を確定し、正確な財務諸表を作成するための手続きです。"
            ),
            QuizQuestion(
            question: "簿記において、貸借対照表は何を示しますか？",
            choices: [
                "企業の一定期間の収益と費用",
                "企業の現金の流れ",
                "企業の一定時点の資産、負債および純資産の状況",
                "企業の売掛金の状況"
            ],
            correctAnswerIndex: 2,
           explanation: "貸借対照表は、企業の一定時点の資産、負債および純資産の状況を示す財務諸表です。"
            ),
            QuizQuestion(
            question: "簿記における損益計算書の目的は何ですか？",
            choices: [
                "企業の一定期間の収益と費用を記録する",
                "企業の現金の流れを記録する",
                "企業の資産と負債を記録する",
                "企業の純資産を記録する"
            ],
            correctAnswerIndex: 0,
           explanation: "損益計算書は、企業の一定期間の収益と費用を記録し、当期純利益または純損失を計算するための財務諸表です。"
            ),
            QuizQuestion(
            question: "簿記において、未収収益とは何ですか？",
            choices: [
                "既に受け取ったがまだ記録されていない収益",
                "まだ受け取っていないが発生している収益",
                "未だ支払っていないが発生している費用",
                "支払ったがまだ記録されていない費用"
            ],
            correctAnswerIndex: 1,
           explanation: "未収収益とは、まだ受け取っていないが発生している収益を指します。"
            ),
            QuizQuestion(
            question: "簿記において、未払費用とは何ですか？",
            choices: [
                "既に支払ったがまだ記録されていない費用",
                "まだ支払っていないが発生している費用",
                "支払ったが記録されていない収益",
                "受け取ったがまだ記録されていない収益"
            ],
            correctAnswerIndex: 1,
           explanation: "未払費用とは、まだ支払っていないが発生している費用を指します。"
            ),
            QuizQuestion(
            question: "簿記において、現金過不足の発生原因として考えられるものはどれですか？",
            choices: [
                "売掛金の回収",
                "銀行預金の入出金",
                "現金の入出金の記録漏れや誤り",
                "固定資産の購入"
            ],
            correctAnswerIndex: 2,
           explanation: "現金過不足の発生原因として、現金の入出金の記録漏れや誤りが考えられます。"
            ),
            QuizQuestion(
            question: "帳簿組織において、会計年度とは何を指しますか？",
            choices: [
                "企業が任意に設定する1年間の会計期間",
                "企業の設立からの期間",
                "税務署が指定する会計期間",
                "企業の営業期間"
            ],
            correctAnswerIndex: 0,
           explanation: "会計年度とは、企業が任意に設定する1年間の会計期間を指します。"
            ),
            QuizQuestion(
            question: "簿記において、仮払金とは何ですか？",
            choices: [
                "一時的に立て替えて支払った金額",
                "まだ受け取っていない収益",
                "既に受け取ったが未記録の収益",
                "未だ支払っていない費用"
            ],
            correctAnswerIndex: 0,
           explanation: "仮払金とは、一時的に立て替えて支払った金額を指します。"
            ),
            QuizQuestion(
            question: "簿記において、仮受金とは何ですか？",
            choices: [
                "一時的に受け取ったが未だ正式な収益として確定していない金額",
                "一時的に立て替えて支払った金額",
                "未だ支払っていない費用",
                "既に支払ったが未記録の費用"
            ],
            correctAnswerIndex: 0,
           explanation: "仮受金とは、一時的に受け取ったが未だ正式な収益として確定していない金額を指します。"
            ),
            QuizQuestion(
            question: "簿記において、引当金とは何ですか？",
            choices: [
                "将来の特定の費用や損失に備えるためにあらかじめ計上する金額",
                "過去の取引によって発生した負債",
                "未だ受け取っていない収益",
                "一時的に立て替えて支払った金額"
            ],
            correctAnswerIndex: 0,
           explanation: "引当金とは、将来の特定の費用や損失に備えるためにあらかじめ計上する金額を指します。"
            ),
            QuizQuestion(
            question: "現金過不足帳の役割は何ですか？",
            choices: [
                "現金の過不足を記録する帳簿",
                "売掛金の管理をする帳簿",
                "買掛金の支払状況を管理する帳簿",
                "収益と費用を記録する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "現金過不足帳は、実際の現金残高と帳簿上の現金残高との不一致を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "預金出納帳の役割は何ですか？",
            choices: [
                "現金の入出金を記録する帳簿",
                "銀行預金の入出金を記録する帳簿",
                "売掛金の回収を管理する帳簿",
                "買掛金の支払を管理する帳簿"
            ],
            correctAnswerIndex: 1,
           explanation: "預金出納帳は、銀行預金の入金と出金を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "手形台帳の役割は何ですか？",
            choices: [
                "現金の入出金を記録する帳簿",
                "売掛金の回収を管理する帳簿",
                "受取手形と支払手形の詳細を記録する帳簿",
                "固定資産の管理をする帳簿"
            ],
            correctAnswerIndex: 2,
           explanation: "手形台帳は、受取手形と支払手形の発生、回収、支払いの詳細を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "小口現金出納帳の役割は何ですか？",
            choices: [
                "小額の現金支出を管理する帳簿",
                "大口の現金支出を管理する帳簿",
                "売掛金の管理をする帳簿",
                "買掛金の支払を管理する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "小口現金出納帳は、日常の小額の現金支出を管理するための帳簿です。"
            ),
            QuizQuestion(
            question: "試算表を作成する主な目的は何ですか？",
            choices: [
                "財務諸表を作成するため",
                "税務申告を行うため",
                "会計期間の取引を集計し、貸借の均衡を確認するため",
                "現金の入出金を記録するため"
            ],
            correctAnswerIndex: 2,
           explanation: "試算表は、会計期間の取引を集計し、各勘定科目の残高を確認することで貸借の均衡を確認するために作成されます。"
            ),
            QuizQuestion(
            question: "帳簿組織における雑費帳の役割は何ですか？",
            choices: [
                "現金の入出金を記録する帳簿",
                "売掛金の管理をする帳簿",
                "買掛金の支払状況を管理する帳簿",
                "その他の雑多な費用を記録する帳簿"
            ],
            correctAnswerIndex: 3,
           explanation: "雑費帳は、その他の雑多な費用を記録するための帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、補助元帳はどのような役割を果たしますか？",
            choices: [
                "現金の入出金を管理する",
                "主要な勘定科目の詳細を補完する",
                "売掛金の回収を管理する",
                "固定資産の減価償却を記録する"
            ],
            correctAnswerIndex: 1,
           explanation: "補助元帳は、主要な勘定科目（例えば売掛金や買掛金など）の詳細を補完するために使用される帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織の中で、棚卸表の目的は何ですか？",
            choices: [
                "在庫品の数量と金額を記録するため",
                "現金の入出金を記録するため",
                "売掛金の回収状況を管理するため",
                "買掛金の支払状況を管理するため"
            ],
            correctAnswerIndex: 0,
           explanation: "棚卸表は、企業が保有する在庫品の数量と金額を記録し、在庫管理のために使用される帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織において、現金出納帳と預金出納帳の違いは何ですか？",
            choices: [
                "現金出納帳は現金の入出金を、預金出納帳は銀行預金の入出金を記録する",
                "現金出納帳は売掛金を、預金出納帳は買掛金を管理する",
                "現金出納帳は小口現金を、預金出納帳は大口現金を記録する",
                "現金出納帳は支払手形を、預金出納帳は受取手形を管理する"
            ],
            correctAnswerIndex: 0,
           explanation: "現金出納帳は現金の入出金を記録し、預金出納帳は銀行預金の入出金を記録する帳簿です。"
            ),
            QuizQuestion(
            question: "帳簿組織の一部として、未収金元帳はどのように利用されますか？",
            choices: [
                "売掛金の回収状況を管理する",
                "買掛金の支払状況を管理する",
                "固定資産の取得、減価償却、売却を記録する",
                "その他の未収金（売掛金以外）の管理をする"
            ],
            correctAnswerIndex: 3,
           explanation: "未収金元帳は、売掛金以外のその他の未収金の発生と回収状況を管理するための帳簿です。"
            ),
            QuizQuestion(
            question: "簿記において、仕訳帳とは何ですか？",
            choices: [
                "取引を日時順に記録する帳簿",
                "財産目録を記録する帳簿",
                "収入と支出を記録する帳簿",
                "会計年度ごとの貸借対照表を作成する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "仕訳帳とは、企業の取引を発生順に記録する帳簿です。取引が発生した日時と内容を記録します。"
            ),
            QuizQuestion(
            question: "総勘定元帳とは何のために使用される帳簿ですか？",
            choices: [
                "収入と支出を管理するため",
                "各勘定科目ごとの残高を把握するため",
                "取引を発生順に記録するため",
                "在庫の管理をするため"
            ],
            correctAnswerIndex: 1,
           explanation: "総勘定元帳は、各勘定科目ごとの取引記録と残高を管理するための帳簿です。仕訳帳に記載された取引を勘定科目ごとに集計します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、現金出納帳はどのような役割を果たしますか？",
            choices: [
                "現金の入出金を記録する",
                "売掛金の管理をする",
                "固定資産の減価償却を記録する",
                "手形の受払を管理する"
            ],
            correctAnswerIndex: 0,
           explanation: "現金出納帳は、現金の入金と出金の記録を行う帳簿です。現金の管理を行い、現金の残高を把握するために使用されます。"
            ),
            QuizQuestion(
            question: "帳簿組織の一部として、売掛金元帳はどのように利用されますか？",
            choices: [
                "現金の出納を管理する",
                "売掛金の回収状況を把握する",
                "仕入の状況を記録する",
                "支払手形の管理をする"
            ],
            correctAnswerIndex: 1,
           explanation: "売掛金元帳は、顧客ごとの売掛金の状況を管理し、回収状況を把握するための帳簿です。取引先ごとに売掛金の発生と回収を記録します。"
            ),
            QuizQuestion(
            question: "簿記における固定資産台帳はどのような役割を果たしますか？",
            choices: [
                "現金の入出金を管理する",
                "売掛金の管理をする",
                "固定資産の取得、減価償却、売却を記録する",
                "短期負債の管理をする"
            ],
            correctAnswerIndex: 2,
           explanation: "固定資産台帳は、企業が所有する固定資産の取得、減価償却、売却などの詳細を記録する帳簿です。"
            ),
            QuizQuestion(
            question: "簿記において、買掛金元帳の役割は何ですか？",
            choices: [
                "現金の出納を管理する",
                "売掛金の管理をする",
                "買掛金の支払状況を管理する",
                "在庫の管理をする"
            ],
            correctAnswerIndex: 2,
           explanation: "買掛金元帳は、仕入先ごとに買掛金の発生と支払の状況を管理するための帳簿です。"
            ),
            QuizQuestion(
            question: "簿記において、手形記入帳とは何ですか？",
            choices: [
                "受取手形と支払手形を記録する帳簿",
                "現金の入出金を管理する帳簿",
                "売掛金の回収を管理する帳簿",
                "買掛金の支払を管理する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "手形記入帳は、受取手形と支払手形の発生と処理を記録する帳簿です。"
            ),
            QuizQuestion(
            question: "簿記における元帳の役割は何ですか？",
            choices: [
                "取引を日時順に記録する",
                "取引を勘定科目ごとに記録する",
                "現金の入出金を記録する",
                "取引先ごとの売掛金を記録する"
            ],
            correctAnswerIndex: 1,
           explanation: "元帳は、取引を各勘定科目ごとに記録し、残高を管理するための帳簿です。"
            ),
            QuizQuestion(
            question: "簿記における補助簿の役割は何ですか？",
            choices: [
                "取引を日時順に記録する",
                "勘定科目ごとの詳細を記録する",
                "現金の入出金を記録する",
                "財産目録を記録する"
            ],
            correctAnswerIndex: 1,
           explanation: "補助簿は、主要な帳簿である総勘定元帳の補助として、特定の勘定科目や取引の詳細を記録する帳簿です。"
            ),
            QuizQuestion(
            question: "簿記における試算表の目的は何ですか？",
            choices: [
                "財務諸表を作成するため",
                "勘定科目ごとの残高を確認するため",
                "取引を日時順に記録するため",
                "現金の入出金を管理するため"
            ],
            correctAnswerIndex: 1,
           explanation: "試算表は、一定期間の取引を集計し、各勘定科目ごとの残高を確認するために作成される表です。"
            ),
            QuizQuestion(
            question: "簿記において、仕訳帳とは何ですか？",
            choices: [
                "取引を日時順に記録する帳簿",
                "財産目録を記録する帳簿",
                "収入と支出を記録する帳簿",
                "会計年度ごとの貸借対照表を作成する帳簿"
            ],
            correctAnswerIndex: 0,
           explanation: "仕訳帳とは、企業の取引を発生順に記録する帳簿です。取引が発生した日時と内容を記録します。"
            ),
            QuizQuestion(
            question: "総勘定元帳とは何のために使用される帳簿ですか？",
            choices: [
                "収入と支出を管理するため",
                "各勘定科目ごとの残高を把握するため",
                "取引を発生順に記録するため",
                "在庫の管理をするため"
            ],
            correctAnswerIndex: 1,
           explanation: "総勘定元帳は、各勘定科目ごとの取引記録と残高を管理するための帳簿です。仕訳帳に記載された取引を勘定科目ごとに集計します。"
            ),
            QuizQuestion(
            question: "帳簿組織において、現金出納帳はどのような役割を果たしますか？",
            choices: [
                "現金の入出金を記録する",
                "売掛金の管理をする",
                "固定資産の減価償却を記録する",
                "手形の受払を管理する"
            ],
            correctAnswerIndex: 0,
           explanation: "現金出納帳は、現金の入金と出金の記録を行う帳簿です。現金の管理を行い、現金の残高を把握するために使用されます。"
            ),
            QuizQuestion(
            question: "帳簿組織の一部として、売掛金元帳はどのように利用されますか？",
            choices: [
                "現金の出納を管理する",
                "売掛金の回収状況を把握する",
                "仕入の状況を記録する",
                "支払手形の管理をする"
            ],
            correctAnswerIndex: 1,
           explanation: "売掛金元帳は、顧客ごとの売掛金の状況を管理し、回収状況を把握するための帳簿です。取引先ごとに売掛金の発生と回収を記録します。"
            ),
            QuizQuestion(
            question: "簿記における固定資産台帳はどのような役割を果たしますか？",
            choices: [
                "現金の入出金を管理する",
                "売掛金の管理をする",
                "固定資産の取得、減価償却、売却を記録する",
                "短期負債の管理をする"
            ],
            correctAnswerIndex: 2,
           explanation: "固定資産台帳は、企業が所有する固定資産の取得、減価償却、売却などの詳細を記録する帳簿です。"
        )
    ]
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager()
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(initialValue: quizBeginnerList.shuffled())
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .itStrategy, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizITStrategyListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizITStrategyListView(isPresenting: .constant(false))
    }
}

