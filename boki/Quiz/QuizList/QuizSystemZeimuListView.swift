//
//  QuizITStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizSystemZeimuListView: View {
    @Binding var isPresenting: Bool
    
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
            question: "法人税法における租税公課の範囲に含まれるものはどれですか？",
            choices: [
                "交際費",
                "減価償却費",
                "租税公課",
                "福利厚生費"
            ],
            correctAnswerIndex: 2,
            explanation: "租税公課は、法人税法における費用項目の一つで、税金や公的な費用を指します。"
        ),
        QuizQuestion(
            question: "会社法に基づく株主総会の議決権行使書面の提出期限は何日前ですか？",
            choices: [
                "5日前",
                "10日前",
                "15日前",
                "20日前"
            ],
            correctAnswerIndex: 1,
            explanation: "株主総会の議決権行使書面の提出期限は、総会の10日前です。"
        ),
        QuizQuestion(
            question: "法人の設立に関する費用で、資本金に含まれないものはどれですか？",
            choices: [
                "発起人の報酬",
                "定款認証費用",
                "登録免許税",
                "資本金払込手数料"
            ],
            correctAnswerIndex: 0,
            explanation: "発起人の報酬は設立費用に含まれますが、資本金には含まれません。"
        ),
        QuizQuestion(
            question: "法人税法に基づく貸倒引当金の設定方法として正しいものはどれですか？",
            choices: [
                "実際の貸倒れの発生時にのみ計上する",
                "過去の貸倒れ実績に基づいて見積もる",
                "取引先の信用状況に関係なく一律に計上する",
                "税務署の指示に基づいて設定する"
            ],
            correctAnswerIndex: 1,
            explanation: "貸倒引当金は、過去の貸倒れ実績に基づいて見積もり、計上することが一般的です。"
        ),
        QuizQuestion(
            question: "法人税の計算において、特別控除の対象となる費用はどれですか？",
            choices: [
                "交際費",
                "寄付金",
                "研究開発費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 2,
            explanation: "研究開発費は法人税の特別控除の対象となります。交際費や寄付金、広告宣伝費は対象外です。"
        ),
        QuizQuestion(
            question: "会社法に基づき、取締役会の議事録作成の義務は誰にありますか？",
            choices: [
                "取締役会長",
                "代表取締役",
                "取締役会の事務局",
                "監査役"
            ],
            correctAnswerIndex: 1,
            explanation: "取締役会の議事録作成の義務は代表取締役にあります。"
        ),
        QuizQuestion(
            question: "法人税法に基づく租税公課の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税法において、租税公課は全額損金算入されます。"
        ),
        QuizQuestion(
            question: "法人税の計算で控除できる費用として正しいものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "交際費",
                "福利厚生費"
            ],
            correctAnswerIndex: 3,
            explanation: "法人税の計算で控除できる費用には、福利厚生費が含まれます。罰金や一部の寄付金、交際費は控除対象外です。"
        ),
        QuizQuestion(
            question: "会社法に基づく定款変更の手続きとして正しいものはどれですか？",
            choices: [
                "取締役会の決議",
                "株主総会の特別決議",
                "監査役の承認",
                "裁判所の許可"
            ],
            correctAnswerIndex: 1,
            explanation: "会社法に基づく定款変更の手続きには、株主総会の特別決議が必要です。"
        ),
        QuizQuestion(
            question: "法人の決算において、減価償却費を計上する目的はどれですか？",
            choices: [
                "資産の取得価額を一括して費用計上するため",
                "資産の耐用年数にわたり費用を配分するため",
                "資産の再評価を行うため",
                "資産の処分価値を見積もるため"
            ],
            correctAnswerIndex: 1,
            explanation: "減価償却費は、資産の取得価額を耐用年数にわたって費用配分するために計上されます。"
        ),
        QuizQuestion(
            question: "法人の資本金を増資する際に必要な手続きとして正しいものはどれですか？",
            choices: [
                "取締役会の承認のみ",
                "株主総会の特別決議",
                "監査役の承認",
                "会社登記の変更"
            ],
            correctAnswerIndex: 1,
            explanation: "資本金の増資には、株主総会の特別決議が必要です。"
        ),
        QuizQuestion(
            question: "会社法に基づく株主総会の開催要件として正しいものはどれですか？",
            choices: [
                "全株主の過半数の出席",
                "全株主の3分の1以上の出席",
                "発行済株式総数の過半数の出席",
                "発行済株式総数の3分の1以上の出席"
            ],
            correctAnswerIndex: 3,
            explanation: "株主総会は、発行済株式総数の3分の1以上の出席が必要です。"
        ),
        QuizQuestion(
            question: "法人税の計算で損金に算入されない費用はどれですか？",
            choices: [
                "福利厚生費",
                "給与",
                "罰金",
                "地代家賃"
            ],
            correctAnswerIndex: 2,
            explanation: "罰金は法人税の計算で損金に算入されませんが、福利厚生費、給与、地代家賃は損金に算入されます。"
        ),
        QuizQuestion(
            question: "法人税の申告期限を延長するための手続きはどれですか？",
            choices: [
                "税務署への申請",
                "裁判所への申請",
                "株主総会の承認",
                "取締役会の決議"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の申告期限を延長するためには、税務署への申請が必要です。"
        ),
        QuizQuestion(
            question: "会社法における取締役の欠格事由として正しいものはどれですか？",
            choices: [
                "破産者で復権を得ない者",
                "20歳未満の者",
                "外国籍の者",
                "法人の役員を兼任する者"
            ],
            correctAnswerIndex: 0,
            explanation: "会社法において、破産者で復権を得ない者は取締役の欠格事由に該当します。"
        ),
        QuizQuestion(
            question: "法人税の計算において、租税公課の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税法において、租税公課は全額損金算入されます。"
        ),
        QuizQuestion(
            question: "法人税法に基づく減価償却資産の償却方法として認められるものはどれですか？",
            choices: [
                "定額法のみ",
                "定率法のみ",
                "定額法および定率法",
                "一括償却法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法における減価償却資産の償却方法としては、定額法および定率法が認められます。"
        ),
        QuizQuestion(
            question: "法人税法に基づく特別償却の対象となる資産はどれですか？",
            choices: [
                "建物",
                "土地",
                "機械装置",
                "車両"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法に基づく特別償却の対象となる資産には、機械装置が含まれます。"
        ),
        QuizQuestion(
            question: "法人税法に基づく交際費の取り扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 1,
            explanation: "交際費は一定の限度額まで損金算入が認められています。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書に必要な添付書類として正しいものはどれですか？",
            choices: [
                "営業許可証",
                "決算報告書",
                "株主総会議事録",
                "定款"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の確定申告書には、決算報告書を添付する必要があります。"
        ),
        QuizQuestion(
            question: "法人税法に基づく交際費の範囲に含まれないものはどれですか？",
            choices: [
                "取引先との飲食費",
                "社内の福利厚生費",
                "接待ゴルフ費",
                "贈答品費"
            ],
            correctAnswerIndex: 1,
            explanation: "社内の福利厚生費は交際費の範囲に含まれず、福利厚生費として別途計上されます。"
        ),
        QuizQuestion(
            question: "法人税の計算において、特別控除の対象となる費用はどれですか？",
            choices: [
                "交際費",
                "寄付金",
                "研究開発費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 2,
            explanation: "研究開発費は法人税の特別控除の対象となります。交際費や寄付金、広告宣伝費は対象外です。"
        ),
        QuizQuestion(
            question: "法人税の計算で控除できる費用として正しいものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "交際費",
                "福利厚生費"
            ],
            correctAnswerIndex: 3,
            explanation: "法人税の計算で控除できる費用には、福利厚生費が含まれます。罰金や一部の寄付金、交際費は控除対象外です。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金として認められるものはどれですか？",
            choices: [
                "受取利息",
                "支払利息",
                "減価償却費",
                "福利厚生費"
            ],
            correctAnswerIndex: 0,
            explanation: "受取利息は法人税の計算において益金として認められます。支払利息や減価償却費、福利厚生費は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役の任期は何年以内とされていますか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "6年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法に基づく取締役の任期は4年以内とされています。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金に含まれるものはどれですか？",
            choices: [
                "受取利息",
                "支払利息",
                "減価償却費",
                "福利厚生費"
            ],
            correctAnswerIndex: 0,
            explanation: "受取利息は法人税の計算において益金に含まれます。支払利息や減価償却費、福利厚生費は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役の任期は何年以内とされていますか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "6年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法に基づく取締役の任期は4年以内とされています。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書に必要な添付書類として正しいものはどれですか？",
            choices: [
                "営業許可証",
                "決算報告書",
                "株主総会議事録",
                "定款"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の確定申告書には、決算報告書を添付する必要があります。"
        ),
        QuizQuestion(
            question: "法人が保有する資産の減価償却方法として適切なものはどれですか？",
            choices: [
                "定額法のみ",
                "定率法のみ",
                "定額法と定率法のどちらかを選択",
                "一括償却法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人は、資産の減価償却方法として定額法と定率法のどちらかを選択できます。"
        ),
        QuizQuestion(
            question: "法人税の計算において、損金として認められるものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "給与",
                "交際費"
            ],
            correctAnswerIndex: 2,
            explanation: "給与は法人税の計算において損金として認められますが、罰金や寄付金、交際費は一部または全額が損金として認められません。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の決議に必要な賛成割合はどれですか？",
            choices: [
                "出席取締役の過半数",
                "出席取締役の3分の2以上",
                "全取締役の過半数",
                "全取締役の3分の2以上"
            ],
            correctAnswerIndex: 0,
            explanation: "取締役会の決議は、出席取締役の過半数の賛成で成立します。"
        ),
        QuizQuestion(
            question: "法人税の納付期限は、通常決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の納付期限は、通常決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "法人税法に基づく交際費の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 1,
            explanation: "交際費は一定の限度額まで損金算入が認められています。"
        ),
        QuizQuestion(
            question: "法人税法に基づく特別償却の対象となる資産はどれですか？",
            choices: [
                "建物",
                "土地",
                "機械装置",
                "車両"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法に基づく特別償却の対象となる資産には、機械装置が含まれます。"
        ),
        QuizQuestion(
            question: "法人の設立に必要な最低資本金の額は次のうちどれですか？",
            choices: [
                "1円",
                "100万円",
                "500万円",
                "1,000万円"
            ],
            correctAnswerIndex: 0,
            explanation: "現在、日本の会社法では法人の設立に必要な最低資本金の額は1円です。"
        ),
        QuizQuestion(
            question: "法人税の申告期限を延長するための手続きはどれですか？",
            choices: [
                "税務署への申請",
                "裁判所への申請",
                "株主総会の承認",
                "取締役会の決議"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の申告期限を延長するためには、税務署への申請が必要です。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役の欠格事由として正しいものはどれですか？",
            choices: [
                "破産者で復権を得ない者",
                "20歳未満の者",
                "外国籍の者",
                "法人の役員を兼任する者"
            ],
            correctAnswerIndex: 0,
            explanation: "会社法において、破産者で復権を得ない者は取締役の欠格事由に該当します。"
        ),
        QuizQuestion(
            question: "法人税の計算で収益に含まれるものはどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "給与",
                "減価償却費"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の計算において、売上高は収益に含まれます。仕入高、給与、減価償却費は費用に該当します。"
        ),
        QuizQuestion(
            question: "会社法に基づく定款変更の手続きとして正しいものはどれですか？",
            choices: [
                "取締役会の決議",
                "株主総会の特別決議",
                "監査役の承認",
                "裁判所の許可"
            ],
            correctAnswerIndex: 1,
            explanation: "会社法に基づく定款変更の手続きには、株主総会の特別決議が必要です。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の範囲に含まれないものはどれですか？",
            choices: [
                "取引先との飲食費",
                "社内の福利厚生費",
                "接待ゴルフ費",
                "贈答品費"
            ],
            correctAnswerIndex: 1,
            explanation: "社内の福利厚生費は交際費の範囲に含まれず、福利厚生費として別途計上されます。"
        ),
        QuizQuestion(
            question: "法人税法に基づく減価償却資産の償却方法として認められるものはどれですか？",
            choices: [
                "定額法のみ",
                "定率法のみ",
                "定額法および定率法",
                "一括償却法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法における減価償却資産の償却方法としては、定額法および定率法が認められます。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株主総会の議決権行使書面の提出期限は何日前ですか？",
            choices: [
                "5日前",
                "10日前",
                "15日前",
                "20日前"
            ],
            correctAnswerIndex: 1,
            explanation: "株主総会の議決権行使書面の提出期限は、総会の10日前です。"
        ),
        QuizQuestion(
            question: "法人の設立に関する費用で、資本金に含まれないものはどれですか？",
            choices: [
                "発起人の報酬",
                "定款認証費用",
                "登録免許税",
                "資本金払込手数料"
            ],
            correctAnswerIndex: 0,
            explanation: "発起人の報酬は設立費用に含まれますが、資本金には含まれません。"
        ),
        QuizQuestion(
            question: "法人税法に基づく貸倒引当金の設定方法として正しいものはどれですか？",
            choices: [
                "実際の貸倒れの発生時にのみ計上する",
                "過去の貸倒れ実績に基づいて見積もる",
                "取引先の信用状況に関係なく一律に計上する",
                "税務署の指示に基づいて設定する"
            ],
            correctAnswerIndex: 1,
            explanation: "貸倒引当金は、過去の貸倒れ実績に基づいて見積もり、計上することが一般的です。"
        ),
        QuizQuestion(
            question: "法人税の計算において、特別控除の対象となる費用はどれですか？",
            choices: [
                "交際費",
                "寄付金",
                "研究開発費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 2,
            explanation: "研究開発費は法人税の特別控除の対象となります。交際費や寄付金、広告宣伝費は対象外です。"
        ),
        QuizQuestion(
            question: "会社法に基づき、取締役会の議事録作成の義務は誰にありますか？",
            choices: [
                "取締役会長",
                "代表取締役",
                "取締役会の事務局",
                "監査役"
            ],
            correctAnswerIndex: 1,
            explanation: "取締役会の議事録作成の義務は代表取締役にあります。"
        ),
        QuizQuestion(
            question: "法人税法に基づく租税公課の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税法において、租税公課は全額損金算入されます。"
        ),
        QuizQuestion(
            question: "会社法に基づき、定時株主総会は事業年度終了後何ヶ月以内に開催する必要がありますか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "定時株主総会は、事業年度終了後3ヶ月以内に開催する必要があります。"
        ),
        QuizQuestion(
            question: "法人税の計算において、損金として認められるものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "給与",
                "交際費"
            ],
            correctAnswerIndex: 2,
            explanation: "給与は法人税の計算において損金として認められますが、罰金や寄付金、交際費は一部または全額が損金として認められません。"
        ),
        QuizQuestion(
            question: "法人税法に基づく特別償却の対象となる資産はどれですか？",
            choices: [
                "建物",
                "土地",
                "機械装置",
                "車両"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法に基づく特別償却の対象となる資産には、機械装置が含まれます。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書に添付する必要がある書類はどれですか？",
            choices: [
                "定款",
                "株主名簿",
                "貸借対照表",
                "取締役会議事録"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の確定申告書には、貸借対照表や損益計算書などの財務諸表を添付する必要があります。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の決議に必要な賛成割合はどれですか？",
            choices: [
                "出席取締役の過半数",
                "出席取締役の3分の2以上",
                "全取締役の過半数",
                "全取締役の3分の2以上"
            ],
            correctAnswerIndex: 0,
            explanation: "取締役会の決議は、出席取締役の過半数の賛成で成立します。"
        ),
        QuizQuestion(
            question: "法人税法に基づく交際費の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 1,
            explanation: "交際費は一定の限度額まで損金算入が認められています。"
        ),
        QuizQuestion(
            question: "会社法に基づき、定時株主総会は事業年度終了後何ヶ月以内に開催する必要がありますか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "定時株主総会は、事業年度終了後3ヶ月以内に開催する必要があります。"
        ),
        QuizQuestion(
            question: "法人税の計算において、損金として認められるものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "給与",
                "交際費"
            ],
            correctAnswerIndex: 2,
            explanation: "給与は法人税の計算において損金として認められますが、罰金や寄付金、交際費は一部または全額が損金として認められません。"
        ),
        QuizQuestion(
            question: "法人税の納付期限は、通常決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の納付期限は、通常決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役の任期は何年以内とされていますか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "6年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法に基づく取締役の任期は4年以内とされています。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金として認められるものはどれですか？",
            choices: [
                "受取利息",
                "支払利息",
                "減価償却費",
                "福利厚生費"
            ],
            correctAnswerIndex: 0,
            explanation: "受取利息は法人税の計算において益金として認められます。支払利息や減価償却費、福利厚生費は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の議事録作成の義務は誰にありますか？",
            choices: [
                "取締役会長",
                "代表取締役",
                "取締役会の事務局",
                "監査役"
            ],
            correctAnswerIndex: 1,
            explanation: "取締役会の議事録作成の義務は代表取締役にあります。"
        ),
        QuizQuestion(
            question: "法人税法に基づく特別償却の対象となる資産はどれですか？",
            choices: [
                "建物",
                "土地",
                "機械装置",
                "車両"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法に基づく特別償却の対象となる資産には、機械装置が含まれます。"
        ),
        QuizQuestion(
            question: "法人の設立に必要な最低資本金の額は次のうちどれですか？",
            choices: [
                "1円",
                "100万円",
                "500万円",
                "1,000万円"
            ],
            correctAnswerIndex: 0,
            explanation: "現在、日本の会社法では法人の設立に必要な最低資本金の額は1円です。"
        ),
        QuizQuestion(
            question: "法人税の申告期限を延長するための手続きはどれですか？",
            choices: [
                "税務署への申請",
                "裁判所への申請",
                "株主総会の承認",
                "取締役会の決議"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の申告期限を延長するためには、税務署への申請が必要です。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役の欠格事由として正しいものはどれですか？",
            choices: [
                "破産者で復権を得ない者",
                "20歳未満の者",
                "外国籍の者",
                "法人の役員を兼任する者"
            ],
            correctAnswerIndex: 0,
            explanation: "会社法において、破産者で復権を得ない者は取締役の欠格事由に該当します。"
        ),
        QuizQuestion(
            question: "法人税の計算で収益に含まれるものはどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "給与",
                "減価償却費"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の計算において、売上高は収益に含まれます。仕入高、給与、減価償却費は費用に該当します。"
        ),
        QuizQuestion(
            question: "会社法に基づく定款変更の手続きとして正しいものはどれですか？",
            choices: [
                "取締役会の決議",
                "株主総会の特別決議",
                "監査役の承認",
                "裁判所の許可"
            ],
            correctAnswerIndex: 1,
            explanation: "会社法に基づく定款変更の手続きには、株主総会の特別決議が必要です。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の範囲に含まれないものはどれですか？",
            choices: [
                "取引先との飲食費",
                "社内の福利厚生費",
                "接待ゴルフ費",
                "贈答品費"
            ],
            correctAnswerIndex: 1,
            explanation: "社内の福利厚生費は交際費の範囲に含まれず、福利厚生費として別途計上されます。"
        ),
        QuizQuestion(
            question: "法人税法に基づく減価償却資産の償却方法として認められるものはどれですか？",
            choices: [
                "定額法のみ",
                "定率法のみ",
                "定額法および定率法",
                "一括償却法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法における減価償却資産の償却方法としては、定額法および定率法が認められます。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株主総会の議決権行使書面の提出期限は何日前ですか？",
            choices: [
                "5日前",
                "10日前",
                "15日前",
                "20日前"
            ],
            correctAnswerIndex: 1,
            explanation: "株主総会の議決権行使書面の提出期限は、総会の10日前です。"
        ),
        QuizQuestion(
            question: "法人の設立に関する費用で、資本金に含まれないものはどれですか？",
            choices: [
                "発起人の報酬",
                "定款認証費用",
                "登録免許税",
                "資本金払込手数料"
            ],
            correctAnswerIndex: 0,
            explanation: "発起人の報酬は設立費用に含まれますが、資本金には含まれません。"
        ),
        QuizQuestion(
            question: "法人税法に基づく貸倒引当金の設定方法として正しいものはどれですか？",
            choices: [
                "実際の貸倒れの発生時にのみ計上する",
                "過去の貸倒れ実績に基づいて見積もる",
                "取引先の信用状況に関係なく一律に計上する",
                "税務署の指示に基づいて設定する"
            ],
            correctAnswerIndex: 1,
            explanation: "貸倒引当金は、過去の貸倒れ実績に基づいて見積もり、計上することが一般的です。"
        ),
        QuizQuestion(
            question: "法人税の計算において、特別控除の対象となる費用はどれですか？",
            choices: [
                "交際費",
                "寄付金",
                "研究開発費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 2,
            explanation: "研究開発費は法人税の特別控除の対象となります。交際費や寄付金、広告宣伝費は対象外です。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の損金算入限度額は次のうちどれですか？",
            choices: [
                "100万円",
                "500万円",
                "800万円",
                "1,000万円"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法における交際費の損金算入限度額は、500万円です。"
        ),
        QuizQuestion(
            question: "会社法に基づき、取締役会の決議に必要な取締役の人数は最低何人ですか？",
            choices: [
                "1人",
                "2人",
                "3人",
                "過半数"
            ],
            correctAnswerIndex: 2,
            explanation: "取締役会の決議には、取締役の過半数が出席することが必要です。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書に必要な添付書類として正しいものはどれですか？",
            choices: [
                "営業許可証",
                "決算報告書",
                "株主総会議事録",
                "定款"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の確定申告書には、決算報告書を添付する必要があります。"
        ),
        QuizQuestion(
            question: "法人が保有する資産の減価償却方法として適切なものはどれですか？",
            choices: [
                "定額法のみ",
                "定率法のみ",
                "定額法と定率法のどちらかを選択",
                "一括償却法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人は、資産の減価償却方法として定額法と定率法のどちらかを選択できます。"
        ),
        QuizQuestion(
            question: "会社法に基づき、取締役の任期は何年以内とされていますか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "10年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法に基づき、取締役の任期は4年以内とされています。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の範囲に含まれないものはどれですか？",
            choices: [
                "取引先との飲食費",
                "社内の福利厚生費",
                "接待ゴルフ費",
                "贈答品費"
            ],
            correctAnswerIndex: 1,
            explanation: "社内の福利厚生費は交際費の範囲に含まれず、福利厚生費として別途計上されます。"
        ),
        QuizQuestion(
            question: "法人税の計算において、損金算入が認められるものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "交際費",
                "給与"
            ],
            correctAnswerIndex: 4,
            explanation: "給与は法人税の計算において損金算入が認められますが、罰金や寄付金、交際費は一部または全額が損金算入されません。"
        ),
        QuizQuestion(
            question: "会社法における株主総会の特別決議で必要な賛成割合はどれですか？",
            choices: [
                "出席株主の過半数",
                "出席株主の3分の2以上",
                "発行済株式総数の過半数",
                "発行済株式総数の3分の2以上"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法における株主総会の特別決議には、出席株主の3分の2以上の賛成が必要です。"
        ),
        QuizQuestion(
            question: "法人税の申告期限を延長するための手続きはどれですか？",
            choices: [
                "税務署への申請",
                "裁判所への申請",
                "株主総会の承認",
                "取締役会の決議"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の申告期限を延長するためには、税務署への申請が必要です。"
        ),
        QuizQuestion(
            question: "法人税法に基づく特別償却の対象となる資産はどれですか？",
            choices: [
                "建物",
                "土地",
                "機械装置",
                "車両"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法に基づく特別償却の対象となる資産には、機械装置が含まれます。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株主総会の議決権行使書面の提出期限は何日前ですか？",
            choices: [
                "5日前",
                "10日前",
                "15日前",
                "20日前"
            ],
            correctAnswerIndex: 1,
            explanation: "株主総会の議決権行使書面の提出期限は、総会の10日前です。"
        ),
        QuizQuestion(
            question: "法人税法に基づく租税公課の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税法において、租税公課は全額損金算入されます。"
        ),
        QuizQuestion(
            question: "法人税の計算で損金に算入されない費用はどれですか？",
            choices: [
                "福利厚生費",
                "給与",
                "罰金",
                "地代家賃"
            ],
            correctAnswerIndex: 2,
            explanation: "罰金は法人税の計算で損金に算入されませんが、福利厚生費、給与、地代家賃は損金に算入されます。"
        ),
        QuizQuestion(
            question: "法人の設立に必要な最低資本金の額は次のうちどれですか？",
            choices: [
                "1円",
                "100万円",
                "500万円",
                "1,000万円"
            ],
            correctAnswerIndex: 0,
            explanation: "現在、日本の会社法では法人の設立に必要な最低資本金の額は1円です。"
        ),
        QuizQuestion(
            question: "会社法における取締役の欠格事由として正しいものはどれですか？",
            choices: [
                "破産者で復権を得ない者",
                "20歳未満の者",
                "外国籍の者",
                "法人の役員を兼任する者"
            ],
            correctAnswerIndex: 0,
            explanation: "会社法において、破産者で復権を得ない者は取締役の欠格事由に該当します。"
        ),
        QuizQuestion(
            question: "法人税の計算で収益に含まれるものはどれですか？",
            choices: [
                "売上高",
                "仕入高",
                "給与",
                "減価償却費"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の計算において、売上高は収益に含まれます。仕入高、給与、減価償却費は費用に該当します。"
        ),
        QuizQuestion(
            question: "会社法に基づく定款変更の手続きとして正しいものはどれですか？",
            choices: [
                "取締役会の決議",
                "株主総会の特別決議",
                "監査役の承認",
                "裁判所の許可"
            ],
            correctAnswerIndex: 1,
            explanation: "会社法に基づく定款変更の手続きには、株主総会の特別決議が必要です。"
        ),
        QuizQuestion(
            question: "法人税法における減価償却資産の償却方法として認められるものはどれですか？",
            choices: [
                "定額法のみ",
                "定率法のみ",
                "定額法および定率法",
                "一括償却法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税法における減価償却資産の償却方法としては、定額法および定率法が認められます。"
        ),
        QuizQuestion(
            question: "法人税の計算において、租税公課の取扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税法において、租税公課は全額損金算入されます。"
        ),
        QuizQuestion(
            question: "法人税法における課税標準の計算方法として正しいものはどれですか？",
            choices: [
                "売上高から仕入原価を控除した額",
                "利益に法人税率を乗じた額",
                "売上高から経費を控除した額",
                "利益から税額控除を引いた額"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、課税標準は利益に法人税率を乗じた額となります。利益は収益から費用を控除して計算されます。"
        ),
        QuizQuestion(
            question: "法人が設立登記を行う際に必要な書類として誤っているものはどれですか？",
            choices: [
                "定款",
                "設立趣意書",
                "発起人の署名",
                "資本金の払込証明書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人の設立登記には、定款、発起人の署名、資本金の払込証明書が必要ですが、設立趣意書は必要ありません。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金に含まれるものはどれですか？",
            choices: [
                "交際費",
                "役員報酬",
                "受取配当金",
                "租税公課"
            ],
            correctAnswerIndex: 2,
            explanation: "受取配当金は益金に含まれます。交際費や役員報酬、租税公課は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の開催要件として正しいものはどれですか？",
            choices: [
                "全取締役の過半数の出席",
                "全株主の過半数の出席",
                "取締役の3分の1以上の出席",
                "取締役の過半数の出席"
            ],
            correctAnswerIndex: 0,
            explanation: "取締役会は、全取締役の過半数が出席することが必要です。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の取り扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、交際費は一定の限度額まで損金算入が認められています。"
        ),
        QuizQuestion(
            question: "株式会社の設立手続きで、最初に行うべきことは次のうちどれですか？",
            choices: [
                "定款の作成",
                "資本金の払込",
                "取締役の選任",
                "法人登記"
            ],
            correctAnswerIndex: 0,
            explanation: "株式会社の設立手続きでは、まず定款の作成を行います。その後に他の手続きを進めます。"
        ),
        QuizQuestion(
            question: "法人税の確定申告期限は決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の確定申告期限は、決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "会社法における監査役の任期は何年ですか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "6年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法における監査役の任期は4年です。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する必要があるのは次のうちどれですか？",
            choices: [
                "株主名簿",
                "貸借対照表",
                "給与台帳",
                "契約書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の申告書には、貸借対照表や損益計算書などの財務諸表を添付する必要があります。"
        ),
        QuizQuestion(
            question: "会社法に基づき、定時株主総会は通常何ヶ月以内に開催する必要がありますか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "定時株主総会は、事業年度終了後3ヶ月以内に開催する必要があります。"
        ),
        QuizQuestion(
            question: "法人税の計算で控除できる費用として正しいものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "交際費",
                "福利厚生費"
            ],
            correctAnswerIndex: 3,
            explanation: "法人税の計算で控除できる費用には、福利厚生費が含まれます。罰金や一部の寄付金、交際費は控除対象外です。"
        ),
        QuizQuestion(
            question: "法人の設立に関する費用で、資本金に含まれないものはどれですか？",
            choices: [
                "発起人の報酬",
                "定款認証費用",
                "登録免許税",
                "資本金払込手数料"
            ],
            correctAnswerIndex: 0,
            explanation: "発起人の報酬は設立費用に含まれますが、資本金には含まれません。"
        ),
        QuizQuestion(
            question: "法人税の納付期限は、通常決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の納付期限は、通常決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "法人の決算において、減価償却費を計上する目的はどれですか？",
            choices: [
                "資産の取得価額を一括して費用計上するため",
                "資産の耐用年数にわたり費用を配分するため",
                "資産の再評価を行うため",
                "資産の処分価値を見積もるため"
            ],
            correctAnswerIndex: 1,
            explanation: "減価償却費は、資産の取得価額を耐用年数にわたって費用配分するために計上されます。"
        ),
        QuizQuestion(
            question: "法人税の計算において、特別控除の対象となる費用はどれですか？",
            choices: [
                "交際費",
                "寄付金",
                "研究開発費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 2,
            explanation: "研究開発費は法人税の特別控除の対象となります。交際費や寄付金、広告宣伝費は対象外です。"
        ),
        QuizQuestion(
            question: "法人税法に基づく貸倒引当金の設定方法として正しいものはどれですか？",
            choices: [
                "実際の貸倒れの発生時にのみ計上する",
                "過去の貸倒れ実績に基づいて見積もる",
                "取引先の信用状況に関係なく一律に計上する",
                "税務署の指示に基づいて設定する"
            ],
            correctAnswerIndex: 1,
            explanation: "貸倒引当金は、過去の貸倒れ実績に基づいて見積もり、計上することが一般的です。"
        ),
        QuizQuestion(
            question: "法人の資本金を増資する際に必要な手続きとして正しいものはどれですか？",
            choices: [
                "取締役会の承認のみ",
                "株主総会の特別決議",
                "監査役の承認",
                "会社登記の変更"
            ],
            correctAnswerIndex: 1,
            explanation: "資本金の増資には、株主総会の特別決議が必要です。"
        ),
        QuizQuestion(
            question: "法人税の申告で必要な添付書類として適切なものはどれですか？",
            choices: [
                "取引先リスト",
                "棚卸資産表",
                "営業報告書",
                "役員会議事録"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の申告には、営業報告書などの財務関連書類が必要です。"
        ),
        QuizQuestion(
            question: "会社法に基づく株主総会の開催要件として正しいものはどれですか？",
            choices: [
                "全株主の過半数の出席",
                "全株主の3分の1以上の出席",
                "発行済株式総数の過半数の出席",
                "発行済株式総数の3分の1以上の出席"
            ],
            correctAnswerIndex: 3,
            explanation: "株主総会は、発行済株式総数の3分の1以上の出席が必要です。"
        ),
        QuizQuestion(
            question: "法人税法における課税標準の計算方法として正しいものはどれですか？",
            choices: [
                "売上高から仕入原価を控除した額",
                "利益に法人税率を乗じた額",
                "売上高から経費を控除した額",
                "利益から税額控除を引いた額"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、課税標準は利益に法人税率を乗じた額となります。利益は収益から費用を控除して計算されます。"
        ),
        QuizQuestion(
            question: "法人が設立登記を行う際に必要な書類として誤っているものはどれですか？",
            choices: [
                "定款",
                "設立趣意書",
                "発起人の署名",
                "資本金の払込証明書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人の設立登記には、定款、発起人の署名、資本金の払込証明書が必要ですが、設立趣意書は必要ありません。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金に含まれるものはどれですか？",
            choices: [
                "交際費",
                "役員報酬",
                "受取配当金",
                "租税公課"
            ],
            correctAnswerIndex: 2,
            explanation: "受取配当金は益金に含まれます。交際費や役員報酬、租税公課は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の開催要件として正しいものはどれですか？",
            choices: [
                "全取締役の過半数の出席",
                "全株主の過半数の出席",
                "取締役の3分の1以上の出席",
                "取締役の過半数の出席"
            ],
            correctAnswerIndex: 0,
            explanation: "取締役会は、全取締役の過半数が出席することが必要です。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の取り扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、交際費は一定の限度額まで損金算入が認められています。"
        ),
        QuizQuestion(
            question: "株式会社の設立手続きで、最初に行うべきことは次のうちどれですか？",
            choices: [
                "定款の作成",
                "資本金の払込",
                "取締役の選任",
                "法人登記"
            ],
            correctAnswerIndex: 0,
            explanation: "株式会社の設立手続きでは、まず定款の作成を行います。その後に他の手続きを進めます。"
        ),
        QuizQuestion(
            question: "法人税の確定申告期限は決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の確定申告期限は、決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "会社法における監査役の任期は何年ですか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "6年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法における監査役の任期は4年です。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する必要があるのは次のうちどれですか？",
            choices: [
                "株主名簿",
                "貸借対照表",
                "給与台帳",
                "契約書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の申告書には、貸借対照表や損益計算書などの財務諸表を添付する必要があります。"
        ),
        QuizQuestion(
            question: "会社法に基づき、定時株主総会は通常何ヶ月以内に開催する必要がありますか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "定時株主総会は、事業年度終了後3ヶ月以内に開催する必要があります。"
        ),
        QuizQuestion(
            question: "法人税の計算で控除できる費用として正しいものはどれですか？",
            choices: [
                "罰金",
                "寄付金",
                "交際費",
                "福利厚生費"
            ],
            correctAnswerIndex: 3,
            explanation: "法人税の計算で控除できる費用には、福利厚生費が含まれます。罰金や一部の寄付金、交際費は控除対象外です。"
        ),
        QuizQuestion(
            question: "法人の設立に関する費用で、資本金に含まれないものはどれですか？",
            choices: [
                "発起人の報酬",
                "定款認証費用",
                "登録免許税",
                "資本金払込手数料"
            ],
            correctAnswerIndex: 0,
            explanation: "発起人の報酬は設立費用に含まれますが、資本金には含まれません。"
        ),
        QuizQuestion(
            question: "法人税の納付期限は、通常決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の納付期限は、通常決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "法人の決算において、減価償却費を計上する目的はどれですか？",
            choices: [
                "資産の取得価額を一括して費用計上するため",
                "資産の耐用年数にわたり費用を配分するため",
                "資産の再評価を行うため",
                "資産の処分価値を見積もるため"
            ],
            correctAnswerIndex: 1,
            explanation: "減価償却費は、資産の取得価額を耐用年数にわたって費用配分するために計上されます。"
        ),
        QuizQuestion(
            question: "法人税の計算において、特別控除の対象となる費用はどれですか？",
            choices: [
                "交際費",
                "寄付金",
                "研究開発費",
                "広告宣伝費"
            ],
            correctAnswerIndex: 2,
            explanation: "研究開発費は法人税の特別控除の対象となります。交際費や寄付金、広告宣伝費は対象外です。"
        ),
        QuizQuestion(
            question: "法人税法における、課税標準の計算方法として正しいものはどれですか？",
            choices: [
                "売上高から仕入原価を控除した額",
                "利益に法人税率を乗じた額",
                "売上高から経費を控除した額",
                "利益から税額控除を引いた額"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、課税標準は利益に法人税率を乗じた額となります。利益は収益から費用を控除して計算されます。"
        ),
        QuizQuestion(
            question: "法人が設立登記を行う際に必要な書類として誤っているものはどれですか？",
            choices: [
                "定款",
                "設立趣意書",
                "発起人の署名",
                "資本金の払込証明書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人の設立登記には、定款、発起人の署名、資本金の払込証明書が必要ですが、設立趣意書は必要ありません。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金に含まれるものはどれですか？",
            choices: [
                "交際費",
                "役員報酬",
                "受取配当金",
                "租税公課"
            ],
            correctAnswerIndex: 2,
            explanation: "受取配当金は益金に含まれます。交際費や役員報酬、租税公課は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の開催要件として正しいものはどれですか？",
            choices: [
                "全取締役の過半数の出席",
                "全株主の過半数の出席",
                "取締役の3分の1以上の出席",
                "取締役の過半数の出席"
            ],
            correctAnswerIndex: 0,
            explanation: "取締役会は、全取締役の過半数が出席することが必要です。"
        ),
        QuizQuestion(
            question: "法人税法における交際費の取り扱いとして正しいものはどれですか？",
            choices: [
                "全額損金算入",
                "一部損金算入",
                "全額益金算入",
                "一部益金算入"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、交際費は一定の限度額まで損金算入が認められています。"
        ),
        QuizQuestion(
            question: "株式会社の設立手続きで、最初に行うべきことは次のうちどれですか？",
            choices: [
                "定款の作成",
                "資本金の払込",
                "取締役の選任",
                "法人登記"
            ],
            correctAnswerIndex: 0,
            explanation: "株式会社の設立手続きでは、まず定款の作成を行います。その後に他の手続きを進めます。"
        ),
        QuizQuestion(
            question: "法人税の確定申告期限は決算日から何ヶ月以内ですか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の確定申告期限は、決算日から3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "会社法における監査役の任期は何年ですか？",
            choices: [
                "1年",
                "2年",
                "4年",
                "6年"
            ],
            correctAnswerIndex: 2,
            explanation: "会社法における監査役の任期は4年です。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する必要があるのは次のうちどれですか？",
            choices: [
                "株主名簿",
                "貸借対照表",
                "給与台帳",
                "契約書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の申告書には、貸借対照表や損益計算書などの財務諸表を添付する必要があります。"
        ),
        QuizQuestion(
            question: "会社法に基づき、定時株主総会は通常何ヶ月以内に開催する必要がありますか？",
            choices: [
                "1ヶ月",
                "2ヶ月",
                "3ヶ月",
                "6ヶ月"
            ],
            correctAnswerIndex: 2,
            explanation: "定時株主総会は、事業年度終了後3ヶ月以内に開催する必要があります。"
        ),
        QuizQuestion(
            question: "法人税法における、課税標準の計算方法として正しいものはどれですか？",
            choices: [
                "売上高から仕入原価を控除した額",
                "利益に法人税率を乗じた額",
                "売上高から経費を控除した額",
                "利益から税額控除を引いた額"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、課税標準は利益に法人税率を乗じた額となります。利益は収益から費用を控除して計算されます。"
        ),
        QuizQuestion(
            question: "法人が設立登記を行う際に必要な書類として誤っているものはどれですか？",
            choices: [
                "定款",
                "設立趣意書",
                "発起人の署名",
                "資本金の払込証明書"
            ],
            correctAnswerIndex: 1,
            explanation: "法人の設立登記には、定款、発起人の署名、資本金の払込証明書が必要ですが、設立趣意書は必要ありません。"
        ),
        QuizQuestion(
            question: "法人税の計算において、益金に含まれるものはどれですか？",
            choices: [
                "交際費",
                "役員報酬",
                "受取配当金",
                "租税公課"
            ],
            correctAnswerIndex: 2,
            explanation: "受取配当金は益金に含まれます。交際費や役員報酬、租税公課は費用として扱われます。"
        ),
        QuizQuestion(
            question: "会社法に基づく取締役会の開催要件として正しいものはどれですか？",
            choices: [
                "全取締役の過半数の出席",
                "全株主の過半数の出席",
                "取締役の3分の1以上の出席",
                "取締役の過半数の出席"
            ],
            correctAnswerIndex: 0,
            explanation: "取締役会は、全取締役の過半数が出席することが必要です。"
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
        QuizView(quizzes: shuffledQuizList, quizLevel: .zeimu, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizSystemZeimuListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizSystemZeimuListView(isPresenting: .constant(false))
    }
}

