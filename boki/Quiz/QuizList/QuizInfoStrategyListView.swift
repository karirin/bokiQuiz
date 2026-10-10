//
//  QuizInfoStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizInfoStrategyListView: View {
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
    question: "仕訳帳の役割は何ですか？",
    choices: [
      "取引を時系列で記録する",
      "現金の流れを管理する",
      "売掛金と買掛金を管理する",
      "固定資産の管理を行う"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳の役割は、取引を時系列で記録することです。これにより、取引の発生順序を明確に把握できます。"
        ),
        QuizQuestion(
    question: "総勘定元帳を利用する目的は何ですか？",
    choices: [
      "各勘定科目ごとの取引を集計する",
      "現金の受け取りと支払いを管理する",
      "売掛金と買掛金を追跡する",
      "従業員の労働時間を記録する"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳は、各勘定科目ごとの取引を集計するために利用されます。これにより、特定の勘定科目の残高や取引内容を把握できます。"
        ),
        QuizQuestion(
    question: "補助元帳の使用目的は何ですか？",
    choices: [
      "特定の取引の詳細を記録する",
      "全ての取引を集計する",
      "固定資産の管理を行う",
      "従業員の給与計算を行う"
    ],
    correctAnswerIndex: 0,
    explanation: "補助元帳は、特定の取引の詳細を記録するために使用されます。これにより、仕訳帳や総勘定元帳の補足として詳細な情報を管理できます。"
        ),
        QuizQuestion(
    question: "現金出納帳には何が記載されますか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却",
      "従業員の労働時間"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳には、現金の受け取りと支払いが記載されます。これにより、現金の流れを正確に把握できます。"
        ),
        QuizQuestion(
    question: "試算表を作成する目的は何ですか？",
    choices: [
      "帳簿の整合性を確認するため",
      "企業の業績を示すため",
      "税務申告を行うため",
      "従業員の給与を計算するため"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成する目的は、帳簿の整合性を確認するためです。これにより、帳簿が正確に記録されているかを検証できます。"
        ),
        QuizQuestion(
    question: "伝票を使用する理由は何ですか？",
    choices: [
      "取引の発生を公式に証明するため",
      "現金の管理を簡単にするため",
      "売掛金と買掛金を管理するため",
      "従業員の勤務時間を記録するため"
    ],
    correctAnswerIndex: 0,
    explanation: "伝票を使用する理由は、取引の発生を公式に証明するためです。伝票には取引の詳細が記載され、帳簿の記録の基礎となります。"
        ),
        QuizQuestion(
    question: "棚卸帳には何が記録されますか？",
    choices: [
      "在庫の数量と金額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却"
    ],
    correctAnswerIndex: 0,
    explanation: "棚卸帳には、在庫の数量と金額が記録されます。これにより、在庫の管理を効率的に行うことができます。"
        ),
        QuizQuestion(
    question: "固定資産台帳に記録する情報はどれですか？",
    choices: [
      "固定資産の取得価額、減価償却費、残存価額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "従業員の労働時間"
    ],
    correctAnswerIndex: 0,
    explanation: "固定資産台帳には、固定資産の取得価額、減価償却費、残存価額が記録されます。これにより、固定資産の管理を正確に行うことができます。"
        ),
        QuizQuestion(
    question: "試算表を作成することで得られる情報は何ですか？",
    choices: [
      "各勘定科目の残高",
      "全ての取引の詳細",
      "現金の流れ",
      "固定資産の減価償却費"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成することで、各勘定科目の残高を確認できます。これにより、帳簿の整合性を確認し、正確な財務状況を把握できます。"
        ),
        QuizQuestion(
    question: "仕訳帳に記録する取引はどれですか？",
    choices: [
      "全ての取引",
      "現金取引のみ",
      "信用取引のみ",
      "固定資産取引のみ"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳には、全ての取引が記録されます。これにより、企業の全取引を包括的に把握することができます。"
        ),
        QuizQuestion(
    question: "総勘定元帳を作成する利点は何ですか？",
    choices: [
      "各勘定科目ごとの残高を確認できる",
      "現金の流れを管理できる",
      "売掛金と買掛金を管理できる",
      "従業員の労働時間を記録できる"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳を作成する利点は、各勘定科目ごとの残高を確認できることです。これにより、特定の勘定科目に関する取引の全体像を把握できます。"
        ),
        QuizQuestion(
    question: "補助元帳が必要な理由は何ですか？",
    choices: [
      "特定の取引の詳細を管理するため",
      "全取引を一元的に管理するため",
      "現金の流れを簡素化するため",
      "従業員の給与を管理するため"
    ],
    correctAnswerIndex: 0,
    explanation: "補助元帳が必要な理由は、特定の取引の詳細を管理するためです。これにより、詳細な取引内容を追跡できます。"
        ),
        QuizQuestion(
    question: "試算表を作成するタイミングはいつですか？",
    choices: [
      "通常は月末や四半期末に作成される",
      "毎日作成される",
      "毎年作成される",
      "不定期に作成される"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表は通常、月末や四半期末に作成されます。これにより、定期的に帳簿の整合性を確認できます。"
        ),
        QuizQuestion(
    question: "伝票を使用する利点は何ですか？",
    choices: [
      "取引の発生を公式に証明できる",
      "現金の管理を簡単にする",
      "売掛金と買掛金を管理できる",
      "従業員の勤務時間を記録できる"
    ],
    correctAnswerIndex: 0,
    explanation: "伝票を使用する利点は、取引の発生を公式に証明できることです。これにより、帳簿記入の基礎となります。"
        ),
        QuizQuestion(
    question: "棚卸帳の役割は何ですか？",
    choices: [
      "在庫の数量と金額を記録する",
      "現金の受け取りと支払いを記録する",
      "売掛金と買掛金を管理する",
      "固定資産の取得と減価償却を記録する"
    ],
    correctAnswerIndex: 0,
    explanation: "棚卸帳の役割は、在庫の数量と金額を記録することです。これにより、在庫の管理を効率的に行うことができます。"
        ),
        QuizQuestion(
    question: "固定資産台帳に記録される内容は何ですか？",
    choices: [
      "固定資産の取得価額、減価償却費、残存価額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "従業員の勤務時間"
    ],
    correctAnswerIndex: 0,
    explanation: "固定資産台帳には、固定資産の取得価額、減価償却費、残存価額が記録されます。これにより、固定資産の管理を正確に行うことができます。"
        ),
        QuizQuestion(
    question: "試算表を作成する主な目的は何ですか？",
    choices: [
      "帳簿の整合性を確認するため",
      "経営者の意思決定を支援するため",
      "税務申告を行うため",
      "従業員の給与を計算するため"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成する主な目的は、帳簿の整合性を確認するためです。これにより、取引が正確に記録されているかどうかを検証できます。"
        ),
        QuizQuestion(
    question: "現金出納帳に記録する項目は何ですか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却",
      "従業員の労働時間"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳には、現金の受け取りと支払いが記録されます。これにより、現金の流れを詳細に管理できます。"
        ),
        QuizQuestion(
    question: "仕訳帳に記入する際の基本的なルールはどれですか？",
    choices: [
      "貸方と借方が一致するように記入する",
      "貸方を先に記入し、借方を後に記入する",
      "借方のみを記入する",
      "貸方のみを記入する"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳に記入する際の基本的なルールは、貸方と借方が一致するように記入することです。"
        ),
        QuizQuestion(
    question: "総勘定元帳に記録する内容はどれですか？",
    choices: [
      "各勘定科目ごとの取引内容",
      "全ての取引内容を時系列で",
      "現金取引のみ",
      "固定資産の取得内容"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳には、各勘定科目ごとの取引内容が記録されます。"
        ),
        QuizQuestion(
    question: "補助元帳は主にどのような目的で使用されますか？",
    choices: [
      "特定の勘定科目や取引の詳細を管理するため",
      "全取引を集計するため",
      "固定資産の管理を行うため",
      "従業員の給与を管理するため"
    ],
    correctAnswerIndex: 0,
    explanation: "補助元帳は、特定の勘定科目や取引の詳細を管理するために使用されます。"
        ),
        QuizQuestion(
    question: "現金出納帳に記載する項目はどれですか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却",
      "従業員の勤務時間"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳には、現金の受け取りと支払いが記載されます。"
        ),
        QuizQuestion(
    question: "試算表を作成する主な理由は何ですか？",
    choices: [
      "帳簿の記録が正しいかを確認するため",
      "企業の経営成績を示すため",
      "従業員の給与計算を行うため",
      "税務申告を行うため"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表は、帳簿の記録が正しいかを確認するために作成されます。"
        ),
        QuizQuestion(
    question: "伝票を使用する目的は何ですか？",
    choices: [
      "取引の発生を証明するため",
      "現金の管理を簡素化するため",
      "売掛金と買掛金の管理を行うため",
      "従業員の出勤記録を管理するため"
    ],
    correctAnswerIndex: 0,
    explanation: "伝票は、取引の発生を証明するために使用されます。"
        ),
        QuizQuestion(
    question: "棚卸帳は何を記録するための帳簿ですか？",
    choices: [
      "在庫の数量と金額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却"
    ],
    correctAnswerIndex: 0,
    explanation: "棚卸帳は、在庫の数量と金額を記録するための帳簿です。"
        ),
        QuizQuestion(
    question: "固定資産台帳の役割は何ですか？",
    choices: [
      "固定資産の取得価額、減価償却費、残存価額を記録する",
      "現金の受け取りと支払いを記録する",
      "売掛金と買掛金を管理する",
      "従業員の勤務時間を管理する"
    ],
    correctAnswerIndex: 0,
    explanation: "固定資産台帳の役割は、固定資産の取得価額、減価償却費、残存価額を記録することです。"
        ),
        QuizQuestion(
    question: "試算表が示す情報は何ですか？",
    choices: [
      "各勘定科目の残高",
      "全ての取引の詳細",
      "現金の流れ",
      "固定資産の減価償却費"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表は、各勘定科目の残高を示します。"
        ),
        QuizQuestion(
    question: "仕訳帳の主な機能は何ですか？",
    choices: [
      "取引を時系列で記録する",
      "各勘定科目ごとに取引を集計する",
      "現金の流れを管理する",
      "従業員の給与を計算する"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳の主な機能は、取引を時系列で記録することです。"
        ),
        QuizQuestion(
    question: "総勘定元帳の利点は何ですか？",
    choices: [
      "各勘定科目の残高を確認できる",
      "取引を時系列で記録できる",
      "現金の流れを管理できる",
      "従業員の労働時間を記録できる"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳の利点は、各勘定科目の残高を確認できることです。"
        ),
        QuizQuestion(
    question: "補助元帳が必要な理由は何ですか？",
    choices: [
      "特定の取引の詳細を管理するため",
      "全取引を一元的に管理するため",
      "現金の流れを簡素化するため",
      "従業員の給与を管理するため"
    ],
    correctAnswerIndex: 0,
    explanation: "補助元帳が必要な理由は、特定の取引の詳細を管理するためです。"
        ),
        QuizQuestion(
    question: "試算表が作成される時期はいつですか？",
    choices: [
      "通常は月末や四半期末に作成される",
      "毎日作成される",
      "毎年作成される",
      "不定期に作成される"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表は通常、月末や四半期末に作成されます。"
        ),
        QuizQuestion(
    question: "伝票が重要な理由は何ですか？",
    choices: [
      "取引の発生を公式に証明するため",
      "現金の管理を簡単にするため",
      "売掛金と買掛金を管理するため",
      "従業員の出勤記録を管理するため"
    ],
    correctAnswerIndex: 0,
    explanation: "伝票が重要な理由は、取引の発生を公式に証明するためです。"
        ),
        QuizQuestion(
    question: "棚卸帳に記録される情報は何ですか？",
    choices: [
      "在庫の数量と価額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却"
    ],
    correctAnswerIndex: 0,
    explanation: "棚卸帳には、在庫の数量と価額が記録されます。"
        ),
        QuizQuestion(
    question: "固定資産台帳に含まれる情報は何ですか？",
    choices: [
      "固定資産の取得価額、減価償却費、残存価額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "従業員の勤務時間"
    ],
    correctAnswerIndex: 0,
    explanation: "固定資産台帳には、固定資産の取得価額、減価償却費、残存価額が含まれます。"
        ),
        QuizQuestion(
    question: "試算表を作成する目的は何ですか？",
    choices: [
      "帳簿の整合性を確認するため",
      "経営者の意思決定を支援するため",
      "税務申告を行うため",
      "従業員の給与を計算するため"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成する目的は、帳簿の整合性を確認するためです。"
        ),
        QuizQuestion(
    question: "現金出納帳に記録される主な項目は何ですか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と減価償却",
      "従業員の勤務時間"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳には、現金の受け取りと支払いが記録されます。"
        ),
        QuizQuestion(
    question: "仕訳帳に記録される取引はどれですか？",
    choices: [
      "全ての取引",
      "現金取引のみ",
      "信用取引のみ",
      "固定資産取引のみ"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳には、全ての取引が記録されます。これにより、企業の全取引を包括的に把握することができます。"
        ),
        QuizQuestion(
    question: "総勘定元帳の利点は何ですか？",
    choices: [
      "勘定科目ごとに取引を整理しやすい",
      "現金取引を迅速に処理できる",
      "税務申告の負担を軽減する",
      "従業員の給与計算を簡単にする"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳の利点は、勘定科目ごとに取引を整理しやすいことです。これにより、各勘定科目の残高や取引履歴を一目で確認できます。"
        ),
        QuizQuestion(
    question: "補助簿は主に何を目的としていますか？",
    choices: [
      "特定の取引に関する詳細な情報を提供する",
      "取引の仕訳を簡素化する",
      "経営者の意思決定を支援する",
      "税務署への報告を簡単にする"
    ],
    correctAnswerIndex: 0,
    explanation: "補助簿は、特定の取引に関する詳細な情報を提供することを目的としています。これにより、特定の取引の詳細を追跡しやすくなります。"
        ),
        QuizQuestion(
    question: "試算表を作成する主な目的は何ですか？",
    choices: [
      "帳簿の整合性を確認するため",
      "経営者の意思決定を支援するため",
      "税務申告を行うため",
      "現金流動性を確認するため"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成する主な目的は、帳簿の整合性を確認するためです。これにより、記録された取引が正確であることを検証できます。"
        ),
        QuizQuestion(
    question: "伝票の役割は何ですか？",
    choices: [
      "取引の発生を証明する",
      "現金の流れを管理する",
      "売掛金と買掛金を管理する",
      "従業員の勤務時間を記録する"
    ],
    correctAnswerIndex: 0,
    explanation: "伝票の役割は、取引の発生を証明することです。伝票は、取引内容や金額などを記載した公式な記録です。"
        ),
        QuizQuestion(
    question: "現金出納帳に記載される主な内容は何ですか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と処分",
      "従業員の給与"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳には、現金の受け取りと支払いが記載されます。これにより、現金の流れを詳細に追跡できます。"
        ),
        QuizQuestion(
    question: "総勘定元帳を作成する際に重要なポイントは何ですか？",
    choices: [
      "各勘定科目ごとに取引を整理する",
      "現金取引のみを記録する",
      "固定資産の減価償却を計算する",
      "従業員の労働時間を記録する"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳を作成する際に重要なポイントは、各勘定科目ごとに取引を整理することです。これにより、財務状況を正確に把握できます。"
        ),
        QuizQuestion(
    question: "棚卸帳の記録内容は何ですか？",
    choices: [
      "商品や原材料の在庫数量と価値",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "従業員の給与"
    ],
    correctAnswerIndex: 0,
    explanation: "棚卸帳には、商品や原材料の在庫数量と価値が記録されます。これにより、在庫管理を効率的に行うことができます。"
        ),
        QuizQuestion(
    question: "試算表はどのような帳簿から作成されますか？",
    choices: [
      "総勘定元帳から",
      "仕訳帳から",
      "現金出納帳から",
      "補助元帳から"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表は、総勘定元帳から作成されます。これにより、各勘定科目の残高を確認し、帳簿の整合性を確認します。"
        ),
        QuizQuestion(
    question: "仕訳帳と総勘定元帳の違いは何ですか？",
    choices: [
      "仕訳帳は取引の記録、総勘定元帳は勘定科目ごとの集計",
      "仕訳帳は勘定科目ごとの集計、総勘定元帳は取引の記録",
      "仕訳帳は現金取引のみ、総勘定元帳は全ての取引",
      "仕訳帳は固定資産の記録、総勘定元帳は現金の記録"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳は取引の記録を行い、総勘定元帳は勘定科目ごとに取引を集計します。これにより、財務状況を正確に把握できます。"
        ),
        QuizQuestion(
    question: "補助簿が必要な理由は何ですか？",
    choices: [
      "特定の取引や勘定科目の詳細を管理するため",
      "取引の仕訳を簡単にするため",
      "経営者の意思決定を支援するため",
      "税務署への報告を簡単にするため"
    ],
    correctAnswerIndex: 0,
    explanation: "補助簿が必要な理由は、特定の取引や勘定科目の詳細を管理するためです。これにより、詳細な取引内容を追跡できます。"
        ),
        QuizQuestion(
    question: "固定資産台帳に記載する必要がある情報は何ですか？",
    choices: [
      "固定資産の取得価額、減価償却費、残存価額",
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "従業員の給与"
    ],
    correctAnswerIndex: 0,
    explanation: "固定資産台帳に記載する必要がある情報は、固定資産の取得価額、減価償却費、残存価額です。これにより、固定資産の管理を正確に行えます。"
        ),
        QuizQuestion(
    question: "試算表を作成することで得られるメリットは何ですか？",
    choices: [
      "帳簿の整合性を確認できる",
      "現金の流れを管理できる",
      "売掛金と買掛金を管理できる",
      "従業員の給与を計算できる"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成することで、帳簿の整合性を確認できます。これにより、取引が正確に記録されているかどうかを検証できます。"
        ),
        QuizQuestion(
    question: "現金出納帳の管理対象は何ですか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金と買掛金",
      "固定資産の取得と処分",
      "従業員の給与"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳の管理対象は、現金の受け取りと支払いです。これにより、現金の流れを詳細に管理できます。"
        ),
        QuizQuestion(
    question: "仕訳帳の記入方法について正しいのはどれですか？",
    choices: [
      "取引が発生した順に記入する",
      "取引金額が大きい順に記入する",
      "取引内容が似ているものをまとめて記入する",
      "毎月末に一括で記入する"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳は取引が発生した順に記入するのが正しい方法です。これにより、取引の履歴を時系列で正確に追うことができます。"
        ),
        QuizQuestion(
    question: "総勘定元帳の記入は何のために行いますか？",
    choices: [
      "勘定科目ごとに取引を集計するため",
      "会社の資産を管理するため",
      "従業員の給与を計算するため",
      "経営者の個人資産を記録するため"
    ],
    correctAnswerIndex: 0,
    explanation: "総勘定元帳は、勘定科目ごとに取引を集計するために記入されます。これにより、各勘定科目の残高や取引履歴を明確に把握することができます。"
        ),
        QuizQuestion(
    question: "補助元帳は何のために使いますか？",
    choices: [
      "特定の取引について詳細に記録するため",
      "税務申告のための資料を作成するため",
      "現金出納の管理を行うため",
      "全ての取引を一元的に記録するため"
    ],
    correctAnswerIndex: 0,
    explanation: "補助元帳は、特定の取引について詳細に記録するために使います。これにより、仕訳帳や総勘定元帳だけでは管理しきれない詳細情報を補完することができます。"
        ),
        QuizQuestion(
    question: "現金出納帳に記録する内容は何ですか？",
    choices: [
      "現金の受け取りと支払い",
      "売掛金の管理",
      "固定資産の減価償却",
      "従業員の労働時間"
    ],
    correctAnswerIndex: 0,
    explanation: "現金出納帳には、現金の受け取りと支払いに関する内容を記録します。これにより、現金の流れを正確に管理することができます。"
        ),
        QuizQuestion(
    question: "試算表の目的は何ですか？",
    choices: [
      "各勘定の借方・貸方を集計し、貸借の一致を確認するため",
      "企業の業績を外部に公表するため",
      "税務申告を行うため",
      "従業員の給与を計算するため"
    ],
    correctAnswerIndex: 0,
    explanation: "試算表を作成することで、各勘定の集計と貸借の一致を確認できます。ただし、取引全体の記入漏れや同額の勘定科目誤りなどは、貸借が一致していても発見できません。"
        ),
        QuizQuestion(
    question: "伝票とは何ですか？",
    choices: [
      "取引内容を一定の様式に記入し、帳簿記入の基礎とする書類",
      "従業員の勤務状況を記録するための書類",
      "商品の仕入れ先を管理するための書類",
      "税務申告の際に使用する書類"
    ],
    correctAnswerIndex: 0,
    explanation: "伝票は、取引の内容、金額、日付などを所定の様式で記入し、帳簿記入の基礎とする書類です。入金伝票、出金伝票、振替伝票などがあります。"
        ),
        QuizQuestion(
    question: "総勘定元帳の各勘定の残高を一覧にまとめ、借方合計と貸方合計を確認する表はどれですか？",
    choices: [
      "試算表",
      "仕訳帳",
      "現金出納帳",
      "補助元帳"
    ],
    correctAnswerIndex: 0,
    explanation: "残高試算表は、総勘定元帳の各勘定の残高を一覧にし、借方合計と貸方合計の一致を確認する表です。ただし、取引の記入漏れなど、一致していても発見できない誤りがあります。"
        ),
        QuizQuestion(
    question: "棚卸帳は何のために使用されますか？",
    choices: [
      "商品や原材料の在庫を管理するため",
      "現金の流れを管理するため",
      "売掛金や買掛金の管理を行うため",
      "固定資産の減価償却を計算するため"
    ],
    correctAnswerIndex: 0,
    explanation: "棚卸帳は、商品や原材料の在庫を管理するために使用されます。これにより、在庫の数量や価値を正確に把握し、適切な在庫管理を行うことができます。"
        ),
        QuizQuestion(
    question: "固定資産台帳とは何ですか？",
    choices: [
      "固定資産の取得や減価償却を記録する帳簿",
      "現金の受け払いを記録する帳簿",
      "売掛金や買掛金の管理を行う帳簿",
      "取引の仕訳を記録する帳簿"
    ],
    correctAnswerIndex: 0,
    explanation: "固定資産台帳は、固定資産の取得や減価償却を記録する帳簿です。これにより、固定資産の管理や減価償却の計算を正確に行うことができます。"
        ),
        QuizQuestion(
    question: "仕訳帳に記入する際の基本ルールはどれですか？",
    choices: [
      "貸方と借方の金額が一致するように記入する",
      "取引が発生した月の末日にまとめて記入する",
      "取引の内容を詳細に記入する必要はない",
      "毎週末にまとめて記入する"
    ],
    correctAnswerIndex: 0,
    explanation: "仕訳帳に記入する際の基本ルールは「貸方と借方の金額が一致するように記入する」ことです。これにより、正確な財務記録を保つことができます。"
)

    ] + ReviewedBookkeeping2026Questions.grade2CommercialBooks + ChatGPTBookkeeping2026Questions.grade2CommercialBooks
        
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
        QuizView(quizzes: shuffledQuizList, quizLevel: .infoStrategy, isInfiniteMode: isInfiniteMode, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizInfoStrategyListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizInfoStrategyListView(isPresenting: .constant(false))
    }
}
