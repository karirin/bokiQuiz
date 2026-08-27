//
//  QuizInfoManagementListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizInfoZeimuListView: View {
    @Binding var isPresenting: Bool

    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
            question: "個人事業主が確定申告を行う際、所得税の計算に必要な書類はどれですか？",
            choices: [
                "青色申告決算書",
                "貸借対照表",
                "棚卸表",
                "源泉徴収票"
            ],
            correctAnswerIndex: 0,
            explanation: "個人事業主が所得税の確定申告を行う際には、青色申告決算書が必要です。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する減価償却費の計算方法はどれですか？",
            choices: [
                "定額法",
                "定率法",
                "両方の方法を選択可能",
                "定額法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の申告書に記載する減価償却費は、定額法と定率法の両方の方法を選択可能です。"
        ),
        QuizQuestion(
            question: "消費税の課税事業者が行う税額控除の対象となるのは次のうちどれですか？",
            choices: [
                "課税売上に対する仕入税額",
                "非課税売上に対する仕入税額",
                "免税売上に対する仕入税額",
                "全ての売上に対する仕入税額"
            ],
            correctAnswerIndex: 0,
            explanation: "消費税の課税事業者は、課税売上に対する仕入税額を税額控除の対象とします。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書の提出期限を延長するために必要な手続きはどれですか？",
            choices: [
                "税務署への事前申請",
                "税理士への依頼",
                "税務署からの指示",
                "特別な手続きは不要"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の確定申告書の提出期限を延長するためには、税務署への事前申請が必要です。"
        ),
        QuizQuestion(
            question: "所得税の確定申告において、医療費控除の適用を受けるために必要な証拠書類はどれですか？",
            choices: [
                "医療費の領収書",
                "医師の診断書",
                "病院の診療明細書",
                "全ての証拠書類が必要"
            ],
            correctAnswerIndex: 3,
            explanation: "医療費控除の適用を受けるためには、医療費の領収書、医師の診断書、病院の診療明細書など全ての証拠書類が必要です。"
        ),
        QuizQuestion(
            question: "消費税の課税対象とならない取引はどれですか？",
            choices: [
                "国内での物品販売",
                "輸入取引",
                "国外取引",
                "サービスの提供"
            ],
            correctAnswerIndex: 2,
            explanation: "国外取引は消費税の課税対象外です。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する減価償却費の計算方法はどれですか？",
            choices: [
                "定額法",
                "定率法",
                "両方の方法を選択可能",
                "定額法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の申告書に記載する減価償却費は、定額法と定率法の両方の方法を選択可能です。"
        ),
        QuizQuestion(
            question: "青色申告特別控除を受けるための要件に該当しないものはどれですか？",
            choices: [
                "複式簿記で記帳する",
                "事業所得がある",
                "簡易帳簿で記帳する",
                "確定申告を期限内に行う"
            ],
            correctAnswerIndex: 2,
            explanation: "青色申告特別控除を受けるためには、複式簿記で記帳する必要があります。簡易帳簿で記帳することは要件に該当しません。"
        ),
        QuizQuestion(
            question: "法人税の中間申告は通常、事業年度開始後何ヶ月以内に行いますか？",
            choices: [
                "3ヶ月以内",
                "6ヶ月以内",
                "9ヶ月以内",
                "12ヶ月以内"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の中間申告は通常、事業年度開始後6ヶ月以内に行います。"
        ),
        QuizQuestion(
            question: "税務上、棚卸資産の評価方法として認められているのはどれですか？",
            choices: [
                "先入先出法",
                "後入先出法",
                "平均原価法",
                "全ての方法が認められる"
            ],
            correctAnswerIndex: 3,
            explanation: "税務上、棚卸資産の評価方法として先入先出法、後入先出法、平均原価法が認められています。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株式会社が株主に対して配当を行うために必要な手続きはどれですか？",
            choices: [
                "取締役会の決議",
                "監査役の承認",
                "株主総会の普通決議",
                "定款の変更"
            ],
            correctAnswerIndex: 2,
            explanation: "株式会社が株主に対して配当を行うためには、株主総会の普通決議が必要です。"
        ),
        QuizQuestion(
            question: "法人税法において、決算期末に計上する未払費用の一例として正しいものはどれですか？",
            choices: [
                "売上高",
                "交際費",
                "給与手当",
                "貸倒引当金"
            ],
            correctAnswerIndex: 2,
            explanation: "決算期末に計上する未払費用の一例として、給与手当が挙げられます。"
        ),
        QuizQuestion(
            question: "消費税の簡易課税制度を利用するための要件として正しいものはどれですか？",
            choices: [
                "年商が3,000万円以下の事業者",
                "年商が5,000万円以下の事業者",
                "年商が1億円以下の事業者",
                "年商が2億円以下の事業者"
            ],
            correctAnswerIndex: 2,
            explanation: "消費税の簡易課税制度を利用するためには、年商が1億円以下の事業者であることが要件です。"
        ),
        QuizQuestion(
            question: "法人税の確定申告において、減価償却費を計上する際に必要な書類はどれですか？",
            choices: [
                "資産台帳",
                "売上帳",
                "総勘定元帳",
                "現金出納帳"
            ],
            correctAnswerIndex: 0,
            explanation: "減価償却費を計上する際には、資産台帳が必要です。"
        ),
        QuizQuestion(
            question: "所得税の確定申告において、住宅ローン控除を受けるために必要な条件は次のうちどれですか？",
            choices: [
                "住宅の購入価格が1億円以上であること",
                "住宅ローンの返済期間が10年以上であること",
                "所得が年間500万円以下であること",
                "住宅の敷地面積が100㎡以上であること"
            ],
            correctAnswerIndex: 1,
            explanation: "住宅ローン控除の適用を受けるためには、住宅ローンの返済期間が10年以上であることが条件です。"
        ),
        QuizQuestion(
            question: "法人税の申告において、租税公課として計上される費用はどれですか？",
            choices: [
                "消費税",
                "固定資産税",
                "所得税",
                "住民税"
            ],
            correctAnswerIndex: 1,
            explanation: "固定資産税は、租税公課として計上される費用です。"
        ),
        QuizQuestion(
            question: "法人税の中間申告は通常、事業年度開始後何ヶ月以内に行いますか？",
            choices: [
                "3ヶ月以内",
                "6ヶ月以内",
                "9ヶ月以内",
                "12ヶ月以内"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の中間申告は通常、事業年度開始後6ヶ月以内に行います。"
        ),
        QuizQuestion(
            question: "税務調査において、税務署が確認する主な帳簿はどれですか？",
            choices: [
                "売上帳",
                "仕訳帳",
                "総勘定元帳",
                "現金出納帳"
            ],
            correctAnswerIndex: 2,
            explanation: "税務調査においては、総勘定元帳が主に確認されます。"
        ),
        QuizQuestion(
            question: "法人税の申告において、税額控除を受けるために必要な手続きはどれですか？",
            choices: [
                "申告書に記載する",
                "税務署に事前に申請する",
                "税理士に依頼する",
                "納税猶予を申請する"
            ],
            correctAnswerIndex: 1,
            explanation: "税額控除を受けるためには、税務署に事前に申請する必要があります。"
        ),
        QuizQuestion(
            question: "青色申告特別控除を受けるために必要な要件の一つはどれですか？",
            choices: [
                "現金主義で記帳する",
                "単式簿記で記帳する",
                "複式簿記で記帳する",
                "日計表を作成する"
            ],
            correctAnswerIndex: 2,
            explanation: "青色申告特別控除を受けるためには、複式簿記で記帳する必要があります。"
        ),
        QuizQuestion(
            question: "消費税の課税期間の開始日は通常どのように定められていますか？",
            choices: [
                "事業年度開始の日",
                "暦年の1月1日",
                "会計年度開始の日",
                "任意の日"
            ],
            correctAnswerIndex: 0,
            explanation: "消費税の課税期間は通常、事業年度開始の日から始まります。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する法人事業税はどのように計算されますか？",
            choices: [
                "所得金額に応じて計算される",
                "売上高に応じて計算される",
                "資本金に応じて計算される",
                "従業員数に応じて計算される"
            ],
            correctAnswerIndex: 0,
            explanation: "法人事業税は、所得金額に応じて計算されます。"
        ),
        QuizQuestion(
            question: "確定申告で経費として認められないものは次のうちどれですか？",
            choices: [
                "事務所家賃",
                "交際費",
                "個人の生活費",
                "従業員の給与"
            ],
            correctAnswerIndex: 2,
            explanation: "個人の生活費は、確定申告で経費として認められません。"
        ),
        QuizQuestion(
            question: "消費税の税率が変更された場合、通常どのタイミングで適用されますか？",
            choices: [
                "変更が公布された日",
                "変更が施行された日",
                "変更が公布された翌年の1月1日",
                "変更が施行された翌月の1日"
            ],
            correctAnswerIndex: 1,
            explanation: "消費税の税率変更は、変更が施行された日に適用されます。"
        ),
        QuizQuestion(
            question: "所得税法に基づく住宅ローン控除の適用を受けるための条件は次のうちどれですか？",
            choices: [
                "住宅の購入価格が1億円以上であること",
                "住宅ローンの返済期間が10年以上であること",
                "所得が年間500万円以下であること",
                "住宅の敷地面積が100㎡以上であること"
            ],
            correctAnswerIndex: 1,
            explanation: "住宅ローン控除の適用を受けるためには、住宅ローンの返済期間が10年以上であることが条件です。"
        ),
        QuizQuestion(
            question: "法人税の前払金を記録する勘定科目はどれですか？",
            choices: [
                "未払法人税",
                "前払法人税",
                "繰延税金資産",
                "法人税等"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の前払金は、前払法人税として記録されます。"
        ),
        QuizQuestion(
            question: "消費税の課税事業者が行う税額控除の対象となるのは次のうちどれですか？",
            choices: [
                "課税売上に対する仕入税額",
                "非課税売上に対する仕入税額",
                "免税売上に対する仕入税額",
                "全ての売上に対する仕入税額"
            ],
            correctAnswerIndex: 0,
            explanation: "消費税の課税事業者は、課税売上に対する仕入税額を税額控除の対象とします。"
        ),
        QuizQuestion(
            question: "法人税の確定申告において、繰越欠損金を控除するために必要な条件は次のうちどれですか？",
            choices: [
                "当期の所得が黒字であること",
                "当期の所得が赤字であること",
                "過去3年間に黒字があること",
                "特別な条件は不要"
            ],
            correctAnswerIndex: 0,
            explanation: "繰越欠損金を控除するためには、当期の所得が黒字であることが条件です。"
        ),
        QuizQuestion(
            question: "租税特別措置法に基づく中小企業の特別償却の対象となる資産はどれですか？",
            choices: [
                "土地",
                "建物",
                "機械装置",
                "有価証券"
            ],
            correctAnswerIndex: 2,
            explanation: "租税特別措置法に基づく中小企業の特別償却の対象となるのは機械装置です。"
        ),
        QuizQuestion(
            question: "所得税の確定申告において、医療費控除の適用を受けるために必要な証拠書類はどれですか？",
            choices: [
                "医療費の領収書",
                "医師の診断書",
                "病院の診療明細書",
                "全ての証拠書類が必要"
            ],
            correctAnswerIndex: 3,
            explanation: "医療費控除の適用を受けるためには、医療費の領収書、医師の診断書、病院の診療明細書など全ての証拠書類が必要です。"
        ),
        QuizQuestion(
            question: "法人税法における繰越欠損金の繰越期間は通常何年間ですか？",
            choices: [
                "5年間",
                "7年間",
                "9年間",
                "10年間"
            ],
            correctAnswerIndex: 3,
            explanation: "法人税法における繰越欠損金の繰越期間は通常10年間です。"
        ),
        QuizQuestion(
            question: "消費税の納付が免除されるのはどのような事業者ですか？",
            choices: [
                "年商が1,000万円以下の事業者",
                "年商が5,000万円以下の事業者",
                "従業員が50人以下の事業者",
                "個人事業主のみ"
            ],
            correctAnswerIndex: 0,
            explanation: "消費税の納付が免除されるのは、年商が1,000万円以下の事業者です。"
        ),
        QuizQuestion(
            question: "法人税の申告書に記載する減価償却費の計算方法はどれですか？",
            choices: [
                "定額法",
                "定率法",
                "両方の方法を選択可能",
                "定額法のみ"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の申告書に記載する減価償却費は、定額法と定率法の両方の方法を選択可能です。"
        ),
        QuizQuestion(
            question: "青色申告特別控除を受けるための要件に該当しないものはどれですか？",
            choices: [
                "複式簿記で記帳する",
                "事業所得がある",
                "簡易帳簿で記帳する",
                "確定申告を期限内に行う"
            ],
            correctAnswerIndex: 2,
            explanation: "青色申告特別控除を受けるためには、複式簿記で記帳する必要があります。簡易帳簿で記帳することは要件に該当しません。"
        ),
        QuizQuestion(
            question: "個人事業主が確定申告を行う際、所得税の計算に必要な書類はどれですか？",
            choices: [
                "青色申告決算書",
                "貸借対照表",
                "棚卸表",
                "源泉徴収票"
            ],
            correctAnswerIndex: 0,
            explanation: "個人事業主が所得税の確定申告を行う際には、青色申告決算書が必要です。"
        ),
        QuizQuestion(
            question: "法人税の中間申告は通常、事業年度開始後何ヶ月以内に行いますか？",
            choices: [
                "3ヶ月以内",
                "6ヶ月以内",
                "9ヶ月以内",
                "12ヶ月以内"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の中間申告は通常、事業年度開始後6ヶ月以内に行います。"
        ),
        QuizQuestion(
            question: "税務上、棚卸資産の評価方法として認められているのはどれですか？",
            choices: [
                "先入先出法",
                "後入先出法",
                "平均原価法",
                "全ての方法が認められる"
            ],
            correctAnswerIndex: 3,
            explanation: "税務上、棚卸資産の評価方法として先入先出法、後入先出法、平均原価法が認められています。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書の提出期限を延長するために必要な手続きはどれですか？",
            choices: [
                "税務署への事前申請",
                "税理士への依頼",
                "税務署からの指示",
                "特別な手続きは不要"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の確定申告書の提出期限を延長するためには、税務署への事前申請が必要です。"
        ),
        QuizQuestion(
            question: "租税特別措置法に基づく中小企業の特別償却の対象となる資産はどれですか？",
            choices: [
                "土地",
                "建物",
                "機械装置",
                "有価証券"
            ],
            correctAnswerIndex: 3,
            explanation: "租税特別措置法に基づく中小企業の特別償却の対象となるのは機械装置です。"
        ),
        QuizQuestion(
            question: "所得税の確定申告において、医療費控除の適用を受けるために必要な証拠書類はどれですか？",
            choices: [
                "医療費の領収書",
                "医師の診断書",
                "病院の診療明細書",
                "全ての証拠書類が必要"
            ],
            correctAnswerIndex: 3,
            explanation: "医療費控除の適用を受けるためには、医療費の領収書、医師の診断書、病院の診療明細書など全ての証拠書類が必要です。"
        ),
        QuizQuestion(
            question: "消費税の課税対象となる取引は次のうちどれですか？",
            choices: [
                "土地の譲渡",
                "有価証券の譲渡",
                "国内でのサービスの提供",
                "預金利息"
            ],
            correctAnswerIndex: 2,
            explanation: "消費税は国内でのサービスの提供に対して課税されます。土地の譲渡、有価証券の譲渡、預金利息は非課税取引です。"
        ),
        QuizQuestion(
            question: "法人税法において、利益剰余金を次の事業年度に繰り越すことを何と言いますか？",
            choices: [
                "利益繰越",
                "利益剰余金計上",
                "利益留保",
                "繰越利益剰余金"
            ],
            correctAnswerIndex: 3,
            explanation: "利益剰余金を次の事業年度に繰り越すことを「繰越利益剰余金」と言います。"
        ),
        QuizQuestion(
            question: "税務調査において、税務署が確認する主な帳簿はどれですか？",
            choices: [
                "売上帳",
                "仕訳帳",
                "総勘定元帳",
                "現金出納帳"
            ],
            correctAnswerIndex: 2,
            explanation: "税務調査においては、総勘定元帳が主に確認されます。"
        ),
        QuizQuestion(
            question: "法人税の申告において、税額控除を受けるために必要な手続きはどれですか？",
            choices: [
                "申告書に記載する",
                "税務署に事前に申請する",
                "税理士に依頼する",
                "納税猶予を申請する"
            ],
            correctAnswerIndex: 1,
            explanation: "税額控除を受けるためには、税務署に事前に申請する必要があります。"
        ),
        QuizQuestion(
            question: "青色申告特別控除を受けるために必要な要件の一つはどれですか？",
            choices: [
                "現金主義で記帳する",
                "単式簿記で記帳する",
                "複式簿記で記帳する",
                "日計表を作成する"
            ],
            correctAnswerIndex: 2,
            explanation: "青色申告特別控除を受けるためには、複式簿記で記帳する必要があります。"
        ),
        QuizQuestion(
            question: "法人税の確定申告書の提出期限は、通常事業年度終了後何ヶ月以内ですか？",
            choices: [
                "1ヶ月以内",
                "2ヶ月以内",
                "3ヶ月以内",
                "4ヶ月以内"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の確定申告書の提出期限は、通常事業年度終了後3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "確定申告において、医療費控除を受けるために必要な条件はどれですか？",
            choices: [
                "医療費の領収書があること",
                "医療費が年間10万円を超えること",
                "医療費が総所得金額の5%以上であること",
                "医療費が総所得金額の10%以上であること"
            ],
            correctAnswerIndex: 2,
            explanation: "医療費控除を受けるためには、医療費が総所得金額の5%以上である必要があります。"
        ),
        QuizQuestion(
            question: "次のうち、法人税法に基づく租税特別措置法で定められているものはどれですか？",
            choices: [
                "中小企業投資促進税制",
                "法人税率",
                "消費税率",
                "贈与税率"
            ],
            correctAnswerIndex: 0,
            explanation: "中小企業投資促進税制は租税特別措置法で定められている制度です。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株主総会の普通決議で決定される事項はどれですか？",
            choices: [
                "定款の変更",
                "取締役の選任",
                "合併の承認",
                "解散の決定"
            ],
            correctAnswerIndex: 1,
            explanation: "取締役の選任は、株主総会の普通決議で決定される事項です。"
        ),
        QuizQuestion(
            question: "消費税の税率が変更された場合、通常どのように適用されますか？",
            choices: [
                "変更前の税率が適用される",
                "変更後の税率が適用される",
                "取引の発生日によって異なる",
                "事業者の選択による"
            ],
            correctAnswerIndex: 2,
            explanation: "消費税の税率変更は、取引の発生日によって異なります。"
        ),
        QuizQuestion(
            question: "法人税の損金算入されない費用はどれですか？",
            choices: [
                "交際費",
                "給与手当",
                "福利厚生費",
                "減価償却費"
            ],
            correctAnswerIndex: 0,
            explanation: "法人税の損金には、交際費の一部が損金算入されません。"
        ),
        QuizQuestion(
            question: "個人事業主が青色申告を行うために必要な申請書の提出期限はいつですか？",
            choices: [
                "所得が発生した年の12月31日まで",
                "所得が発生した年の翌年3月15日まで",
                "所得が発生した年の翌年1月31日まで",
                "所得が発生した年の3月31日まで"
            ],
            correctAnswerIndex: 2,
            explanation: "青色申告承認申請書の提出期限は、所得が発生した年の翌年1月31日までです。"
        ),
        QuizQuestion(
            question: "次のうち、法人税の課税所得の計算に含まれないものはどれですか？",
            choices: [
                "売上高",
                "売掛金",
                "雑収入",
                "配当金"
            ],
            correctAnswerIndex: 1,
            explanation: "売掛金は法人税の課税所得の計算に含まれません。"
        ),
        QuizQuestion(
            question: "税務署に提出する確定申告書の種類で、給与所得者が使用するものはどれですか？",
            choices: [
                "確定申告書A",
                "確定申告書B",
                "青色申告決算書",
                "所得税申告書"
            ],
            correctAnswerIndex: 0,
            explanation: "給与所得者は、確定申告書Aを使用します。"
        ),
        QuizQuestion(
            question: "次のうち、消費税の課税対象とならない取引はどれですか？",
            choices: [
                "国内での物品販売",
                "輸入取引",
                "国外取引",
                "サービスの提供"
            ],
            correctAnswerIndex: 2,
            explanation: "国外取引は消費税の課税対象外です。"
        ),
        QuizQuestion(
            question: "減価償却資産の取得価額を減価償却費として計上するための方法はどれですか？",
            choices: [
                "取得価額をそのまま計上する",
                "一定の割合で計上する",
                "固定資産台帳に記入する",
                "一括して計上する"
            ],
            correctAnswerIndex: 1,
            explanation: "減価償却資産の取得価額は、一定の割合で減価償却費として計上されます。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株式会社が取締役を選任する際に必要な決議はどれですか？",
            choices: [
                "普通決議",
                "特別決議",
                "取締役会の決議",
                "監査役会の決議"
            ],
            correctAnswerIndex: 0,
            explanation: "株式会社が取締役を選任する際には、株主総会の普通決議が必要です。"
        ),
        QuizQuestion(
            question: "租税特別措置法に基づき、一定の条件を満たす中小企業が受けられる税制優遇措置はどれですか？",
            choices: [
                "税額控除",
                "税額免除",
                "税率引き下げ",
                "損失繰越"
            ],
            correctAnswerIndex: 2,
            explanation: "一定の条件を満たす中小企業は、租税特別措置法に基づき税率引き下げの優遇措置を受けることができます。"
        ),
        QuizQuestion(
            question: "法人税における益金算入される項目はどれですか？",
            choices: [
                "減価償却費",
                "売上高",
                "給与手当",
                "租税公課"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税における益金には、売上高が含まれます。"
        ),
        QuizQuestion(
            question: "青色申告特別控除を受けるために必要な帳簿の条件はどれですか？",
            choices: [
                "簡易帳簿",
                "現金出納帳",
                "複式簿記",
                "単式簿記"
            ],
            correctAnswerIndex: 2,
            explanation: "青色申告特別控除を受けるためには、複式簿記による記帳が必要です。"
        ),
        QuizQuestion(
            question: "確定申告の際に提出する必要がある書類はどれですか？",
            choices: [
                "貸借対照表",
                "所得税申告書",
                "事業計画書",
                "役員名簿"
            ],
            correctAnswerIndex: 1,
            explanation: "確定申告の際には、所得税申告書を提出する必要があります。"
        ),
        QuizQuestion(
            question: "税務調査の対象となる期間は通常何年間ですか？",
            choices: [
                "3年間",
                "5年間",
                "7年間",
                "10年間"
            ],
            correctAnswerIndex: 1,
            explanation: "税務調査の対象となる期間は通常5年間です。"
        ),
        QuizQuestion(
            question: "会社法における定款の記載事項に含まれないものはどれですか？",
            choices: [
                "会社の目的",
                "本店の所在地",
                "取締役の氏名",
                "株主の氏名"
            ],
            correctAnswerIndex: 3,
            explanation: "会社法における定款の記載事項には、会社の目的、本店の所在地、取締役の氏名が含まれますが、株主の氏名は含まれません。"
        ),
        QuizQuestion(
            question: "所得税の青色申告承認申請書の提出期限はいつですか？",
            choices: [
                "所得が発生した年の12月31日まで",
                "所得が発生した年の翌年3月15日まで",
                "所得が発生した年の翌年1月31日まで",
                "所得が発生した年の3月31日まで"
            ],
            correctAnswerIndex: 2,
            explanation: "所得税の青色申告承認申請書の提出期限は、所得が発生した年の翌年1月31日までです。"
        ),
        QuizQuestion(
            question: "法人税の前払金を記録する勘定科目はどれですか？",
            choices: [
                "資本金",
                "繰延税金資産",
                "前払法人税",
                "未払法人税"
            ],
            correctAnswerIndex: 2,
            explanation: "法人税の前払金は、前払法人税として記録されます。"
        ),
        QuizQuestion(
            question: "税務上、減価償却資産の耐用年数を決定するために参考にする表はどれですか？",
            choices: [
                "勘定科目内訳書",
                "所得税法施行令別表第1",
                "法人税法施行令別表第1",
                "租税特別措置法"
            ],
            correctAnswerIndex: 2,
            explanation: "減価償却資産の耐用年数は、法人税法施行令別表第1を参考にして決定されます。"
        ),
        QuizQuestion(
            question: "日本における消費税の課税期間は通常どのように定められていますか？",
            choices: [
                "1月1日から12月31日",
                "4月1日から翌年3月31日",
                "事業年度開始の日から1年間",
                "国が定める任意の期間"
            ],
            correctAnswerIndex: 2,
            explanation: "日本における消費税の課税期間は、事業年度開始の日から1年間です。"
        ),
        QuizQuestion(
            question: "会社法に基づき、株式会社が配当を行う際に必要な要件はどれですか？",
            choices: [
                "株主総会の承認",
                "取締役会の承認",
                "監査役の承認",
                "株主の全員一致の同意"
            ],
            correctAnswerIndex: 0,
            explanation: "株式会社が配当を行うには、株主総会の承認が必要です。"
        ),
        QuizQuestion(
            question: "個人事業主が確定申告を行う際に利用する帳簿の名称はどれですか？",
            choices: [
                "現金出納帳",
                "仕訳帳",
                "総勘定元帳",
                "青色申告決算書"
            ],
            correctAnswerIndex: 3,
            explanation: "個人事業主が確定申告を行う際には、青色申告決算書を利用します。"
        ),
        QuizQuestion(
            question: "次のうち、法人税法における損金算入されるものはどれですか？",
            choices: [
                "役員賞与",
                "広告宣伝費",
                "役員退職金",
                "寄付金"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税法において、広告宣伝費は損金算入される費用です。"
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
            question: "法人税の申告期限は通常、事業年度終了後何ヶ月以内ですか？",
            choices: [
                "1ヶ月以内",
                "3ヶ月以内",
                "4ヶ月以内",
                "6ヶ月以内"
            ],
            correctAnswerIndex: 1,
            explanation: "法人税の申告期限は通常、事業年度終了後3ヶ月以内です。"
        ),
        QuizQuestion(
            question: "消費税の納税義務者はどのような事業者ですか？",
            choices: [
                "年商が1,000万円以上の事業者",
                "すべての事業者",
                "従業員が50人以上の事業者",
                "法人のみ"
            ],
            correctAnswerIndex: 0,
            explanation: "消費税の納税義務者は、年商が1,000万円以上の事業者です。"
        ),
        QuizQuestion(
            question: "青色申告特別控除の最大控除額は2024年現在いくらですか？",
            choices: [
                "10万円",
                "30万円",
                "55万円",
                "65万円"
            ],
            correctAnswerIndex: 3,
            explanation: "青色申告特別控除の最大控除額は2024年現在、65万円です。"
        ),
        QuizQuestion(
            question: "個人事業主が所得税を申告する際に使用する申告書はどれですか？",
            choices: [
                "確定申告書A",
                "確定申告書B",
                "青色申告決算書",
                "消費税申告書"
            ],
            correctAnswerIndex: 1,
            explanation: "個人事業主が所得税を申告する際には、確定申告書Bを使用します。"
        ),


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
        QuizView(quizzes: shuffledQuizList, quizLevel: .infoZeimu, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizInfoZeimuListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizInfoZeimuListView(isPresenting: .constant(false))
    }
}
