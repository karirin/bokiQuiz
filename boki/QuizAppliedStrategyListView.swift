//
//  QuizAppliedStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizAppliedStrategyListView: View {
    @Binding var isPresenting: Bool

    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
        question: "伝票制度において、仕訳日計表の役割は何ですか？",
        choices: [
          "日々の仕訳を集計する",
          "現金の出入りを記録する",
          "売掛金の管理を行う",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳日計表は、日々の仕訳を集計し、総勘定元帳への転記を容易にするための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法で正しいものはどれですか？",
        choices: [
          "修正液で訂正する",
          "訂正印を押して訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、訂正印を押して行う方法が正しいです。修正液や消しゴムは使用しません。"
            ),
            QuizQuestion(
        question: "売掛金管理帳の目的は何ですか？",
        choices: [
          "売掛金の回収状況を管理する",
          "仕入取引を記録する",
          "現金の出入りを記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金管理帳は、顧客ごとの売掛金の回収状況を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、減価償却費を計上する目的は何ですか？",
        choices: [
          "資産の価値を適切に評価するため",
          "現金の出入りを記録するため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "減価償却費を計上することで、資産の価値を適切に評価し、財務諸表に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿組織における補助簿の目的は何ですか？",
        choices: [
          "主要簿を補完し、詳細な取引を記録する",
          "財務諸表を作成するための基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "補助簿は、主要簿を補完し、詳細な取引を記録するために使用されます。"
            ),
            QuizQuestion(
        question: "伝票制度において、入金伝票の役割は何ですか？",
        choices: [
          "現金の入金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "入金伝票は、現金の入金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、振替伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "現金の入金取引を記録する",
          "現金を伴わない取引を記録する",
          "売掛金の回収を記録する"
        ],
        correctAnswerIndex: 2,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、試算表の作成目的は何ですか？",
        choices: [
          "財務諸表の基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表の基礎資料として提供するために作成されます。"
            ),
            QuizQuestion(
        question: "現金過不足帳の目的は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、引当金を設定する目的は何ですか？",
        choices: [
          "将来の費用や損失に備えるため",
          "現金の管理を行うため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "引当金を設定することで、将来の費用や損失に備え、財務諸表に正確に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間が通常7年間である理由は何ですか？",
        choices: [
          "税法上の要件を満たすため",
          "会社の内部規定によるため",
          "業界標準に従うため",
          "取引先との契約によるため"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の保存期間が通常7年間である理由は、税法上の要件を満たすためです。"
            ),
            QuizQuestion(
        question: "売上帳の役割は何ですか？",
        choices: [
          "売上取引の詳細を記録する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売上帳は、売上取引の詳細を記録し、売上の管理を行うための補助簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、出金伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "出金伝票は、現金の出金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、総勘定元帳の役割は何ですか？",
        choices: [
          "各勘定科目ごとに取引を集計する",
          "日々の取引を記録する",
          "現金の出入りを記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "試算表を作成する目的は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "売掛金元帳の役割は何ですか？",
        choices: [
          "売掛金の取引を管理する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金元帳は、顧客ごとの売掛金の取引を管理し、未収金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の役割は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "小口現金出納帳の役割は何ですか？",
        choices: [
          "小口現金の取引を詳細に記録する",
          "売掛金の管理を行う",
          "固定資産の記録を行う",
          "大口の現金取引を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳は、小口現金の取引を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "固定資産台帳にはどのような情報が記載されますか？",
        choices: [
          "固定資産の取得日、取得原価、減価償却費など",
          "現金の入出金日、金額、残高など",
          "売掛金の発生日、金額、回収予定日など",
          "仕入商品の発注日、仕入先、金額など"
        ],
        correctAnswerIndex: 0,
        explanation: "固定資産台帳には、固定資産の取得日、取得原価、減価償却費、除却日などの情報が記載されます。"
            ),
            QuizQuestion(
        question: "帳簿組織における試算表の役割は何ですか？",
        choices: [
          "各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするため",
          "財務諸表を作成するため",
          "取引の証拠を保管するため",
          "現金の管理を行うため"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "棚卸資産台帳の目的は何ですか？",
        choices: [
          "棚卸資産の数量と金額を管理する",
          "固定資産の数量と金額を管理する",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "棚卸資産台帳は、棚卸資産の数量と金額を詳細に管理し、期末の棚卸高を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "買掛金元帳の管理対象は何ですか？",
        choices: [
          "買掛金",
          "売掛金",
          "現金",
          "資産"
        ],
        correctAnswerIndex: 0,
        explanation: "買掛金元帳は、各仕入先ごとの買掛金の取引を管理し、未払金の状態を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金回収予定表の役割は何ですか？",
        choices: [
          "売掛金の回収予定を管理する",
          "買掛金の支払予定を管理する",
          "現金の出入りを管理する",
          "売上の記録を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金回収予定表は、売掛金の回収予定を管理し、資金繰りの計画に役立てるための帳簿です。"
            ),
            QuizQuestion(
        question: "製造原価報告書はどのような目的で作成されますか？",
        choices: [
          "製品の製造原価を計算するため",
          "現金の出入りを管理するため",
          "売上の記録を管理するため",
          "仕入の記録を管理するため"
        ],
        correctAnswerIndex: 0,
        explanation: "製造原価報告書は、製品の製造原価を計算し、その内容を報告するために作成されます。"
            ),
            QuizQuestion(
        question: "仕入帳の役割は何ですか？",
        choices: [
          "仕入取引の記録を管理する",
          "売上取引の記録を管理する",
          "現金の出入りを管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕入帳は、商品の仕入取引に関する詳細な記録を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "資本金の増減を記録するための帳簿はどれですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "資本金元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 2,
        explanation: "資本金元帳は、会社の資本金の増減を記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の目的は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の記録を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "資産の増加を記録するのはどの帳簿ですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "補助元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 3,
        explanation: "固定資産台帳は、資産の取得や減価償却、除却など、資産の増減を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金元帳の管理対象は何ですか？",
        choices: [
          "現金",
          "売上高",
          "顧客ごとの売掛金",
          "仕入れ"
        ],
        correctAnswerIndex: 2,
        explanation: "売掛金元帳は、各顧客ごとの売掛金の取引を管理し、未収金の状況を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "現金過不足帳の役割は何ですか？",
        choices: [
          "現金の不足や余剰を記録する",
          "売上高を記録する",
          "仕入れを記録する",
          "顧客ごとの売掛金を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の不足や余剰を記録し、その原因を追跡するための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "総勘定元帳の役割は何ですか？",
        choices: [
          "取引を日付順に記録する",
          "各勘定科目ごとに取引を集計する",
          "現金の出入金を記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 1,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "試算表の目的は何ですか？",
        choices: [
          "財務諸表を作成するための基礎資料を提供する",
          "取引の証拠を保管する",
          "現金の管理を行う",
          "売掛金の回収予定を確認する"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表作成のための基礎資料として使用されます。"
            ),
            QuizQuestion(
        question: "決算整理仕訳の目的は何ですか？",
        choices: [
          "期末における収益と費用を適切に計上する",
          "取引の証拠を保管する",
          "現金の管理を行う",
          "売掛金の回収予定を確認する"
        ],
        correctAnswerIndex: 0,
        explanation: "決算整理仕訳は、期末における収益と費用を適切に計上し、正確な財務諸表を作成するために行われます。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法として適切なのはどれですか？",
        choices: [
          "二重線で訂正箇所を消し、訂正印を押す",
          "修正液で訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の訂正は、誤った箇所に二重線を引き、その上に訂正印を押す方法が適切です。修正液や消しゴムでの訂正は不適切です。"
            ),
            QuizQuestion(
        question: "小口現金出納帳の役割は何ですか？",
        choices: [
          "小口現金の取引を詳細に記録する",
          "売掛金の管理を行う",
          "固定資産の記録を行う",
          "大口の現金取引を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳は、小口現金の取引を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間は通常どれくらいですか？",
        choices: [
          "3年間",
          "5年間",
          "7年間",
          "10年間"
        ],
        correctAnswerIndex: 2,
        explanation: "帳簿の保存期間は通常7年間と定められており、この期間内に保存しておく必要があります。"
            ),
            QuizQuestion(
        question: "棚卸資産台帳の目的は何ですか？",
        choices: [
          "棚卸資産の数量と金額を管理する",
          "固定資産の数量と金額を管理する",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "棚卸資産台帳は、棚卸資産の数量と金額を詳細に管理し、期末の棚卸高を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金回収予定表の役割は何ですか？",
        choices: [
          "売掛金の回収予定を管理する",
          "買掛金の支払予定を管理する",
          "現金の出入りを管理する",
          "売上の記録を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金回収予定表は、売掛金の回収予定を管理し、資金繰りの計画に役立てるための帳簿です。"
            ),
            QuizQuestion(
        question: "製造原価報告書はどのような目的で作成されますか？",
        choices: [
          "製品の製造原価を計算するため",
          "現金の出入りを管理するため",
          "売上の記録を管理するため",
          "仕入の記録を管理するため"
        ],
        correctAnswerIndex: 0,
        explanation: "製造原価報告書は、製品の製造原価を計算し、その内容を報告するために作成されます。"
            ),
            QuizQuestion(
        question: "仕入帳の役割は何ですか？",
        choices: [
          "仕入取引の記録を管理する",
          "売上取引の記録を管理する",
          "現金の出入りを管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕入帳は、商品の仕入取引に関する詳細な記録を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "資本金の増減を記録するための帳簿はどれですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "資本金元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 2,
        explanation: "資本金元帳は、会社の資本金の増減を記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "固定資産台帳にはどのような情報が記載されますか？",
        choices: [
          "固定資産の取得日、取得原価、減価償却費など",
          "現金の入出金日、金額、残高など",
          "売掛金の発生日、金額、回収予定日など",
          "仕入商品の発注日、仕入先、金額など"
        ],
        correctAnswerIndex: 0,
        explanation: "固定資産台帳には、固定資産の取得日、取得原価、減価償却費、除却日などの情報が記載されます。"
            ),
            QuizQuestion(
        question: "帳簿組織において、試算表の作成目的は何ですか？",
        choices: [
          "財務諸表の基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表の基礎資料として提供するために作成されます。"
            ),
            QuizQuestion(
        question: "帳簿組織において、伝票を用いる目的は何ですか？",
        choices: [
          "取引を簡潔に記録するため",
          "取引の証拠として保管するため",
          "現金の出入りを管理するため",
          "勘定科目の残高を確認するため"
        ],
        correctAnswerIndex: 1,
        explanation: "伝票は、取引の証拠として記録し、保管するために使用されます。伝票を基に仕訳帳に記録されます。"
            ),
            QuizQuestion(
        question: "伝票制度において、入金伝票の役割は何ですか？",
        choices: [
          "現金の入金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "入金伝票は、現金の入金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、出金伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "出金伝票は、現金の出金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、振替伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "現金の入金取引を記録する",
          "現金を伴わない取引を記録する",
          "売掛金の回収を記録する"
        ],
        correctAnswerIndex: 2,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "現金過不足帳の目的は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、引当金を設定する目的は何ですか？",
        choices: [
          "将来の費用や損失に備えるため",
          "現金の管理を行うため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "引当金を設定することで、将来の費用や損失に備え、財務諸表に正確に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿組織において、総勘定元帳の役割は何ですか？",
        choices: [
          "各勘定科目ごとに取引を集計する",
          "日々の取引を記録する",
          "現金の出入りを記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の役割は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "試算表を作成する目的は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "仕訳帳の役割は何ですか？",
        choices: [
          "すべての取引を日付順に記録する",
          "各勘定科目ごとに取引を集計する",
          "現金の出入りを管理する",
          "売上や仕入の明細を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は、すべての取引を日付順に記録する帳簿です。各勘定科目ごとに取引を集計するのは総勘定元帳の役割です。"
            ),
            QuizQuestion(
        question: "補助元帳に該当する帳簿はどれですか？",
        choices: [
          "現金出納帳",
          "売掛金元帳",
          "買掛金元帳",
          "すべて正しい"
        ],
        correctAnswerIndex: 3,
        explanation: "補助元帳には、現金出納帳、売掛金元帳、買掛金元帳など、主要簿の内容を補完するための詳細な記録が含まれます。"
            ),
            QuizQuestion(
        question: "帳簿組織において、仕訳帳から総勘定元帳への転記を行う目的は何ですか？",
        choices: [
          "取引の二重記録を防ぐため",
          "勘定科目ごとの取引を集計するため",
          "現金の管理を容易にするため",
          "誤った仕訳を修正するため"
        ],
        correctAnswerIndex: 1,
        explanation: "仕訳帳から総勘定元帳への転記は、各勘定科目ごとに取引を集計し、財務状況を把握するために行われます。"
            ),
            QuizQuestion(
        question: "売掛金元帳の役割は何ですか？",
        choices: [
          "売上の記録を管理する",
          "仕入の記録を管理する",
          "顧客ごとの売掛金の管理を行う",
          "現金の出入りを管理する"
        ],
        correctAnswerIndex: 2,
        explanation: "売掛金元帳は、顧客ごとに売掛金の取引を管理し、未収金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "買掛金元帳の役割は何ですか？",
        choices: [
          "仕入先ごとの買掛金の管理を行う",
          "現金の出入りを管理する",
          "売上の記録を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "買掛金元帳は、仕入先ごとに買掛金の取引を管理し、未払金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "固定資産台帳の役割は何ですか？",
        choices: [
          "固定資産の取得、減価償却、除却の記録を管理する",
          "流動資産の管理を行う",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "固定資産台帳は、固定資産の取得、減価償却、除却の詳細な記録を管理し、資産の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "帳簿組織における補助簿の役割は何ですか？",
        choices: [
          "主要簿の内容を補完するため",
          "取引の二重記録を防ぐため",
          "財務諸表を作成するため",
          "監査を容易にするため"
        ],
        correctAnswerIndex: 0,
        explanation: "補助簿は、主要簿の内容を補完し、詳細な取引記録を管理するための帳簿です。主要簿だけでは把握しきれない詳細な情報を提供します。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間は通常どれくらいですか？",
        choices: [
          "3年間",
          "5年間",
          "7年間",
          "10年間"
        ],
        correctAnswerIndex: 2,
        explanation: "帳簿の保存期間は通常7年間と定められており、この期間内に保存しておく必要があります。"
            ),
            QuizQuestion(
        question: "伝票制度における振替伝票の役割は何ですか？",
        choices: [
          "現金を伴わない取引を記録する",
          "現金の出入金を記録する",
          "売掛金の管理を行う",
          "買掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "損益計算書の目的は何ですか？",
        choices: [
          "一定期間の収益と費用を計算し、利益を示す",
          "財政状態を示す",
          "現金の流れを示す",
          "資本の変動を示す"
        ],
        correctAnswerIndex: 0,
        explanation: "損益計算書は、一定期間の収益と費用を計算し、その期間の利益や損失を示す財務諸表です。"
            ),
            QuizQuestion(
        question: "財務諸表において、貸借対照表の役割は何ですか？",
        choices: [
          "会社の財政状態を示す",
          "会社の収益性を示す",
          "会社のキャッシュフローを示す",
          "会社の株主資本の変動を示す"
        ],
        correctAnswerIndex: 0,
        explanation: "貸借対照表は、会社の一定時点における財政状態を示し、資産、負債、資本の状況を明らかにします。"
            ),
            QuizQuestion(
        question: "現金過不足帳の役割は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "現金の出入りを記録する",
          "現金の収支を予測する",
          "現金の紛失を防ぐ"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳の目的は何ですか？",
        choices: [
          "財務諸表を正確に作成するため",
          "現金の出入りを確認するため",
          "仕訳帳の内容を修正するため",
          "勘定科目の残高を確認するため"
        ],
        correctAnswerIndex: 0,
        explanation: "決算整理仕訳は、財務諸表を正確に作成するために、期末に行われる修正仕訳です。"
            ),
            QuizQuestion(
        question: "買掛金元帳の主な利用目的は何ですか？",
        choices: [
          "仕入先ごとの買掛金の管理",
          "現金の出入りの管理",
          "売上の記録管理",
          "固定資産の記録管理"
        ],
        correctAnswerIndex: 0,
        explanation: "買掛金元帳は、仕入先ごとの買掛金の取引を管理し、未払金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法として適切なものはどれですか？",
        choices: [
          "修正液で訂正する",
          "二重線を引いて訂正印を押す",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、誤った箇所に二重線を引き、その上に訂正印を押す方法が適切です。修正液や消しゴムでの訂正は不適切です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、仕訳帳の役割は何ですか？",
        choices: [
          "すべての取引を日付順に記録する",
          "各勘定科目ごとに取引を集計する",
          "現金の管理を行う",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は、すべての取引を日付順に記録する帳簿です。各勘定科目ごとに取引を集計するのは総勘定元帳の役割です。"
            ),
            QuizQuestion(
        question: "帳簿組織における試算表の役割は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "財務諸表を作成するための基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収予定を確認する"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "製造原価報告書はどのような目的で作成されますか？",
        choices: [
          "製品の製造原価を計算するため",
          "現金の出入りを管理するため",
          "売上の記録を管理するため",
          "仕入の記録を管理するため"
        ],
        correctAnswerIndex: 0,
        explanation: "製造原価報告書は、製品の製造原価を計算し、その内容を報告するために作成されます。"
            ),
            QuizQuestion(
        question: "仕入帳の役割は何ですか？",
        choices: [
          "仕入取引の記録を管理する",
          "売上取引の記録を管理する",
          "現金の出入りを管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕入帳は、商品の仕入取引に関する詳細な記録を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "資本金の増減を記録するための帳簿はどれですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "資本金元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 2,
        explanation: "資本金元帳は、会社の資本金の増減を記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、仕訳日計表の役割は何ですか？",
        choices: [
          "日々の仕訳を集計する",
          "現金の出入りを記録する",
          "売掛金の管理を行う",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳日計表は、日々の仕訳を集計し、総勘定元帳への転記を容易にするための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法で正しいものはどれですか？",
        choices: [
          "修正液で訂正する",
          "訂正印を押して訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、訂正印を押して行う方法が正しいです。修正液や消しゴムは使用しません。"
            ),
            QuizQuestion(
        question: "売掛金管理帳の目的は何ですか？",
        choices: [
          "売掛金の回収状況を管理する",
          "仕入取引を記録する",
          "現金の出入りを記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金管理帳は、顧客ごとの売掛金の回収状況を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、減価償却費を計上する目的は何ですか？",
        choices: [
          "資産の価値を適切に評価するため",
          "現金の出入りを記録するため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "減価償却費を計上することで、資産の価値を適切に評価し、財務諸表に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿組織における補助簿の目的は何ですか？",
        choices: [
          "主要簿を補完し、詳細な取引を記録する",
          "財務諸表を作成するための基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する"
        ],
        correctAnswerIndex: 2,
        explanation: "補助簿は、主要簿を補完し、詳細な取引を記録するために使用されます。"
            ),
            QuizQuestion(
        question: "伝票制度において、入金伝票の役割は何ですか？",
        choices: [
          "現金の入金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "入金伝票は、現金の入金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、振替伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "現金の入金取引を記録する",
          "現金を伴わない取引を記録する",
          "売掛金の回収を記録する"
        ],
        correctAnswerIndex: 2,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、試算表の作成目的は何ですか？",
        choices: [
          "財務諸表の基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表の基礎資料として提供するために作成されます。"
            ),
            QuizQuestion(
        question: "現金過不足帳の目的は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、引当金を設定する目的は何ですか？",
        choices: [
          "将来の費用や損失に備えるため",
          "現金の管理を行うため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "引当金を設定することで、将来の費用や損失に備え、財務諸表に正確に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間が通常7年間である理由は何ですか？",
        choices: [
          "税法上の要件を満たすため",
          "会社の内部規定によるため",
          "業界標準に従うため",
          "取引先との契約によるため"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の保存期間が通常7年間である理由は、税法上の要件を満たすためです。"
            ),
            QuizQuestion(
        question: "売上帳の役割は何ですか？",
        choices: [
          "売上取引の詳細を記録する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売上帳は、売上取引の詳細を記録し、売上の管理を行うための補助簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、出金伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "出金伝票は、現金の出金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、総勘定元帳の役割は何ですか？",
        choices: [
          "各勘定科目ごとに取引を集計する",
          "日々の取引を記録する",
          "現金の出入りを記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "試算表を作成する目的は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 2,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "売掛金元帳の役割は何ですか？",
        choices: [
          "売掛金の取引を管理する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金元帳は、顧客ごとの売掛金の取引を管理し、未収金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の役割は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "小口現金出納帳の役割は何ですか？",
        choices: [
          "小口現金の取引を詳細に記録する",
          "売掛金の管理を行う",
          "固定資産の記録を行う",
          "大口の現金取引を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳は、小口現金の取引を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "固定資産台帳にはどのような情報が記載されますか？",
        choices: [
          "固定資産の取得日、取得原価、減価償却費など",
          "現金の入出金日、金額、残高など",
          "売掛金の発生日、金額、回収予定日など",
          "仕入商品の発注日、仕入先、金額など"
        ],
        correctAnswerIndex: 0,
        explanation: "固定資産台帳には、固定資産の取得日、取得原価、減価償却費、除却日などの情報が記載されます。"
            ),
            QuizQuestion(
        question: "帳簿組織における試算表の役割は何ですか？",
        choices: [
          "各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするため",
          "財務諸表を作成するため",
          "取引の証拠を保管するため",
          "現金の管理を行うため"
        ],
        correctAnswerIndex: 2,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "棚卸資産台帳の目的は何ですか？",
        choices: [
          "棚卸資産の数量と金額を管理する",
          "固定資産の数量と金額を管理する",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 3,
        explanation: "棚卸資産台帳は、棚卸資産の数量と金額を詳細に管理し、期末の棚卸高を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "買掛金元帳の管理対象は何ですか？",
        choices: [
          "買掛金",
          "売掛金",
          "現金",
          "資産"
        ],
        correctAnswerIndex: 1,
        explanation: "買掛金元帳は、各仕入先ごとの買掛金の取引を管理し、未払金の状態を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金回収予定表の役割は何ですか？",
        choices: [
          "売掛金の回収予定を管理する",
          "買掛金の支払予定を管理する",
          "現金の出入りを管理する",
          "売上の記録を管理する"
        ],
        correctAnswerIndex: 2,
        explanation: "売掛金回収予定表は、売掛金の回収予定を管理し、資金繰りの計画に役立てるための帳簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、仕訳日計表の役割は何ですか？",
        choices: [
          "日々の仕訳を集計する",
          "現金の出入りを記録する",
          "売掛金の管理を行う",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳日計表は、日々の仕訳を集計し、総勘定元帳への転記を容易にするための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法で正しいものはどれですか？",
        choices: [
          "修正液で訂正する",
          "訂正印を押して訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、訂正印を押して行う方法が正しいです。修正液や消しゴムは使用しません。"
            ),
            QuizQuestion(
        question: "売掛金管理帳の目的は何ですか？",
        choices: [
          "売掛金の回収状況を管理する",
          "仕入取引を記録する",
          "現金の出入りを記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金管理帳は、顧客ごとの売掛金の回収状況を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、減価償却費を計上する目的は何ですか？",
        choices: [
          "資産の価値を適切に評価するため",
          "現金の出入りを記録するため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "減価償却費を計上することで、資産の価値を適切に評価し、財務諸表に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿組織における補助簿の目的は何ですか？",
        choices: [
          "主要簿を補完し、詳細な取引を記録する",
          "財務諸表を作成するための基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "補助簿は、主要簿を補完し、詳細な取引を記録するために使用されます。"
            ),
            QuizQuestion(
        question: "伝票制度において、入金伝票の役割は何ですか？",
        choices: [
          "現金の入金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "入金伝票は、現金の入金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、振替伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "現金の入金取引を記録する",
          "現金を伴わない取引を記録する",
          "売掛金の回収を記録する"
        ],
        correctAnswerIndex: 2,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、試算表の作成目的は何ですか？",
        choices: [
          "財務諸表の基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表の基礎資料として提供するために作成されます。"
            ),
            QuizQuestion(
        question: "現金過不足帳の目的は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、引当金を設定する目的は何ですか？",
        choices: [
          "将来の費用や損失に備えるため",
          "現金の管理を行うため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "引当金を設定することで、将来の費用や損失に備え、財務諸表に正確に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間が通常7年間である理由は何ですか？",
        choices: [
          "税法上の要件を満たすため",
          "会社の内部規定によるため",
          "業界標準に従うため",
          "取引先との契約によるため"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の保存期間が通常7年間である理由は、税法上の要件を満たすためです。"
            ),
            QuizQuestion(
        question: "売上帳の役割は何ですか？",
        choices: [
          "売上取引の詳細を記録する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売上帳は、売上取引の詳細を記録し、売上の管理を行うための補助簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、出金伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "出金伝票は、現金の出金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、総勘定元帳の役割は何ですか？",
        choices: [
          "各勘定科目ごとに取引を集計する",
          "日々の取引を記録する",
          "現金の出入りを記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "試算表を作成する目的は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "売掛金元帳の役割は何ですか？",
        choices: [
          "売掛金の取引を管理する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金元帳は、顧客ごとの売掛金の取引を管理し、未収金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の役割は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "小口現金出納帳の役割は何ですか？",
        choices: [
          "小口現金の取引を詳細に記録する",
          "売掛金の管理を行う",
          "固定資産の記録を行う",
          "大口の現金取引を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳は、小口現金の取引を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "固定資産台帳にはどのような情報が記載されますか？",
        choices: [
          "固定資産の取得日、取得原価、減価償却費など",
          "現金の入出金日、金額、残高など",
          "売掛金の発生日、金額、回収予定日など",
          "仕入商品の発注日、仕入先、金額など"
        ],
        correctAnswerIndex: 0,
        explanation: "固定資産台帳には、固定資産の取得日、取得原価、減価償却費、除却日などの情報が記載されます。"
            ),
            QuizQuestion(
        question: "帳簿組織における試算表の役割は何ですか？",
        choices: [
          "各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするため",
          "財務諸表を作成するため",
          "取引の証拠を保管するため",
          "現金の管理を行うため"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "棚卸資産台帳の目的は何ですか？",
        choices: [
          "棚卸資産の数量と金額を管理する",
          "固定資産の数量と金額を管理する",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "棚卸資産台帳は、棚卸資産の数量と金額を詳細に管理し、期末の棚卸高を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "買掛金元帳の管理対象は何ですか？",
        choices: [
          "買掛金",
          "売掛金",
          "現金",
          "資産"
        ],
        correctAnswerIndex: 0,
        explanation: "買掛金元帳は、各仕入先ごとの買掛金の取引を管理し、未払金の状態を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金回収予定表の役割は何ですか？",
        choices: [
          "売掛金の回収予定を管理する",
          "買掛金の支払予定を管理する",
          "現金の出入りを管理する",
          "売上の記録を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金回収予定表は、売掛金の回収予定を管理し、資金繰りの計画に役立てるための帳簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、仕訳日計表の役割は何ですか？",
        choices: [
          "日々の仕訳を集計する",
          "現金の出入りを記録する",
          "売掛金の管理を行う",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳日計表は、日々の仕訳を集計し、総勘定元帳への転記を容易にするための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法で正しいものはどれですか？",
        choices: [
          "修正液で訂正する",
          "訂正印を押して訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、訂正印を押して行う方法が正しいです。修正液や消しゴムは使用しません。"
            ),
            QuizQuestion(
        question: "売掛金管理帳の目的は何ですか？",
        choices: [
          "売掛金の回収状況を管理する",
          "仕入取引を記録する",
          "現金の出入りを記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金管理帳は、顧客ごとの売掛金の回収状況を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、減価償却費を計上する目的は何ですか？",
        choices: [
          "資産の価値を適切に評価するため",
          "現金の出入りを記録するため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "減価償却費を計上することで、資産の価値を適切に評価し、財務諸表に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿組織における補助簿の目的は何ですか？",
        choices: [
          "主要簿を補完し、詳細な取引を記録する",
          "財務諸表を作成するための基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "補助簿は、主要簿を補完し、詳細な取引を記録するために使用されます。"
            ),
            QuizQuestion(
        question: "伝票制度において、入金伝票の役割は何ですか？",
        choices: [
          "現金の入金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "入金伝票は、現金の入金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、振替伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "現金の入金取引を記録する",
          "現金を伴わない取引を記録する",
          "売掛金の回収を記録する"
        ],
        correctAnswerIndex: 2,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、試算表の作成目的は何ですか？",
        choices: [
          "財務諸表の基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表の基礎資料として提供するために作成されます。"
            ),
            QuizQuestion(
        question: "現金過不足帳の目的は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、引当金を設定する目的は何ですか？",
        choices: [
          "将来の費用や損失に備えるため",
          "現金の管理を行うため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "引当金を設定することで、将来の費用や損失に備え、財務諸表に正確に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間が通常7年間である理由は何ですか？",
        choices: [
          "税法上の要件を満たすため",
          "会社の内部規定によるため",
          "業界標準に従うため",
          "取引先との契約によるため"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の保存期間が通常7年間である理由は、税法上の要件を満たすためです。"
            ),
            QuizQuestion(
        question: "売上帳の役割は何ですか？",
        choices: [
          "売上取引の詳細を記録する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売上帳は、売上取引の詳細を記録し、売上の管理を行うための補助簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、出金伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "出金伝票は、現金の出金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、総勘定元帳の役割は何ですか？",
        choices: [
          "各勘定科目ごとに取引を集計する",
          "日々の取引を記録する",
          "現金の出入りを記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "試算表を作成する目的は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "売掛金元帳の役割は何ですか？",
        choices: [
          "売掛金の取引を管理する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金元帳は、顧客ごとの売掛金の取引を管理し、未収金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の役割は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、仕訳日計表の役割は何ですか？",
        choices: [
          "日々の仕訳を集計する",
          "現金の出入りを記録する",
          "売掛金の管理を行う",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳日計表は、日々の仕訳を集計し、総勘定元帳への転記を容易にするための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法で正しいものはどれですか？",
        choices: [
          "修正液で訂正する",
          "訂正印を押して訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、訂正印を押して行う方法が正しいです。修正液や消しゴムは使用しません。"
            ),
            QuizQuestion(
        question: "売掛金管理帳の目的は何ですか？",
        choices: [
          "売掛金の回収状況を管理する",
          "仕入取引を記録する",
          "現金の出入りを記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金管理帳は、顧客ごとの売掛金の回収状況を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、減価償却費を計上する目的は何ですか？",
        choices: [
          "資産の価値を適切に評価するため",
          "現金の出入りを記録するため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "減価償却費を計上することで、資産の価値を適切に評価し、財務諸表に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿組織における補助簿の目的は何ですか？",
        choices: [
          "主要簿を補完し、詳細な取引を記録する",
          "財務諸表を作成するための基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "補助簿は、主要簿を補完し、詳細な取引を記録するために使用されます。"
            ),
            QuizQuestion(
        question: "伝票制度において、入金伝票の役割は何ですか？",
        choices: [
          "現金の入金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "入金伝票は、現金の入金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "伝票制度において、振替伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "現金の入金取引を記録する",
          "現金を伴わない取引を記録する",
          "売掛金の回収を記録する"
        ],
        correctAnswerIndex: 2,
        explanation: "振替伝票は、現金を伴わない取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、試算表の作成目的は何ですか？",
        choices: [
          "財務諸表の基礎資料を提供する",
          "現金の管理を行う",
          "売掛金の回収を管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表の基礎資料として提供するために作成されます。"
            ),
            QuizQuestion(
        question: "現金過不足帳の目的は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳において、引当金を設定する目的は何ですか？",
        choices: [
          "将来の費用や損失に備えるため",
          "現金の管理を行うため",
          "売掛金の回収を促進するため",
          "仕入取引を記録するため"
        ],
        correctAnswerIndex: 0,
        explanation: "引当金を設定することで、将来の費用や損失に備え、財務諸表に正確に反映させることができます。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間が通常7年間である理由は何ですか？",
        choices: [
          "税法上の要件を満たすため",
          "会社の内部規定によるため",
          "業界標準に従うため",
          "取引先との契約によるため"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の保存期間が通常7年間である理由は、税法上の要件を満たすためです。"
            ),
            QuizQuestion(
        question: "売上帳の役割は何ですか？",
        choices: [
          "売上取引の詳細を記録する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売上帳は、売上取引の詳細を記録し、売上の管理を行うための補助簿です。"
            ),
            QuizQuestion(
        question: "伝票制度において、出金伝票の役割は何ですか？",
        choices: [
          "現金の出金取引を記録する",
          "売上取引を記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "出金伝票は、現金の出金取引を記録するための伝票です。"
            ),
            QuizQuestion(
        question: "帳簿組織において、総勘定元帳の役割は何ですか？",
        choices: [
          "各勘定科目ごとに取引を集計する",
          "日々の取引を記録する",
          "現金の出入りを記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "試算表を作成する目的は何ですか？",
        choices: [
          "各勘定科目の残高を確認する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "売掛金元帳の役割は何ですか？",
        choices: [
          "売掛金の取引を管理する",
          "現金の出入りを記録する",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金元帳は、顧客ごとの売掛金の取引を管理し、未収金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の役割は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "現金出納帳の目的は何ですか？",
        choices: [
          "現金の入出金を記録する",
          "売掛金の管理を行う",
          "仕入取引を記録する",
          "固定資産の記録を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "現金出納帳は、現金の入出金を詳細に記録し、現金の管理を行うための帳簿です。"
            ),
            QuizQuestion(
        question: "資産の増加を記録するのはどの帳簿ですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "補助元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 3,
        explanation: "固定資産台帳は、資産の取得や減価償却、除却など、資産の増減を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金元帳の管理対象は何ですか？",
        choices: [
          "現金",
          "売上高",
          "顧客ごとの売掛金",
          "仕入れ"
        ],
        correctAnswerIndex: 2,
        explanation: "売掛金元帳は、各顧客ごとの売掛金の取引を管理し、未収金の状況を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "現金過不足帳の役割は何ですか？",
        choices: [
          "現金の不足や余剰を記録する",
          "売上高を記録する",
          "仕入れを記録する",
          "顧客ごとの売掛金を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の不足や余剰を記録し、その原因を追跡するための帳簿です。"
            ),
            QuizQuestion(
        question: "仕訳帳に記録される情報は何ですか？",
        choices: [
          "取引の日付、勘定科目、金額",
          "売掛金の管理",
          "現金の出入金",
          "固定資産の管理"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳には、取引の日付、勘定科目、金額などの基本情報が記録されます。"
            ),
            QuizQuestion(
        question: "総勘定元帳の役割は何ですか？",
        choices: [
          "取引を日付順に記録する",
          "各勘定科目ごとに取引を集計する",
          "現金の出入金を記録する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 1,
        explanation: "総勘定元帳は、各勘定科目ごとに仕訳帳から転記された取引を集計し、財務諸表作成の基礎となる帳簿です。"
            ),
            QuizQuestion(
        question: "試算表の目的は何ですか？",
        choices: [
          "財務諸表を作成するための基礎資料を提供する",
          "取引の証拠を保管する",
          "現金の管理を行う",
          "売掛金の回収予定を確認する"
        ],
        correctAnswerIndex: 0,
        explanation: "試算表は、各勘定科目の残高を確認し、財務諸表作成のための基礎資料として使用されます。"
            ),
            QuizQuestion(
        question: "決算整理仕訳の目的は何ですか？",
        choices: [
          "期末における収益と費用を適切に計上する",
          "取引の証拠を保管する",
          "現金の管理を行う",
          "売掛金の回収予定を確認する"
        ],
        correctAnswerIndex: 0,
        explanation: "決算整理仕訳は、期末における収益と費用を適切に計上し、正確な財務諸表を作成するために行われます。"
            ),
            QuizQuestion(
        question: "仕訳帳と総勘定元帳の違いは何ですか？",
        choices: [
          "仕訳帳は取引を日付順に記録し、総勘定元帳は勘定科目ごとに集計する",
          "仕訳帳は勘定科目ごとに集計し、総勘定元帳は日付順に記録する",
          "仕訳帳は現金の管理を行い、総勘定元帳は売掛金の管理を行う",
          "仕訳帳は取引の証拠を保管し、総勘定元帳は現金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕訳帳は取引を日付順に記録し、総勘定元帳は各勘定科目ごとに取引を集計する帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法として適切なのはどれですか？",
        choices: [
          "二重線で訂正箇所を消し、訂正印を押す",
          "修正液で訂正する",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 0,
        explanation: "帳簿の訂正は、誤った箇所に二重線を引き、その上に訂正印を押す方法が適切です。修正液や消しゴムでの訂正は不適切です。"
            ),
            QuizQuestion(
        question: "小口現金出納帳の役割は何ですか？",
        choices: [
          "小口現金の取引を詳細に記録する",
          "売掛金の管理を行う",
          "固定資産の記録を行う",
          "大口の現金取引を記録する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳は、小口現金の取引を詳細に記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間は通常どれくらいですか？",
        choices: [
          "3年間",
          "5年間",
          "7年間",
          "10年間"
        ],
        correctAnswerIndex: 2,
        explanation: "帳簿の保存期間は通常7年間と定められており、この期間内に保存しておく必要があります。"
            ),
            QuizQuestion(
        question: "棚卸資産台帳の目的は何ですか？",
        choices: [
          "棚卸資産の数量と金額を管理する",
          "固定資産の数量と金額を管理する",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "棚卸資産台帳は、棚卸資産の数量と金額を詳細に管理し、期末の棚卸高を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金回収予定表の役割は何ですか？",
        choices: [
          "売掛金の回収予定を管理する",
          "買掛金の支払予定を管理する",
          "現金の出入りを管理する",
          "売上の記録を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金回収予定表は、売掛金の回収予定を管理し、資金繰りの計画に役立てるための帳簿です。"
            ),
            QuizQuestion(
        question: "製造原価報告書はどのような目的で作成されますか？",
        choices: [
          "製品の製造原価を計算するため",
          "現金の出入りを管理するため",
          "売上の記録を管理するため",
          "仕入の記録を管理するため"
        ],
        correctAnswerIndex: 0,
        explanation: "製造原価報告書は、製品の製造原価を計算し、その内容を報告するために作成されます。"
            ),
            QuizQuestion(
        question: "仕入帳の役割は何ですか？",
        choices: [
          "仕入取引の記録を管理する",
          "売上取引の記録を管理する",
          "現金の出入りを管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕入帳は、商品の仕入取引に関する詳細な記録を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "資本金の増減を記録するための帳簿はどれですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "資本金元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 2,
        explanation: "資本金元帳は、会社の資本金の増減を記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "製造原価報告書はどのような目的で作成されますか？",
        choices: [
          "製品の製造原価を計算するため",
          "現金の出入りを管理するため",
          "売上の記録を管理するため",
          "仕入の記録を管理するため"
        ],
        correctAnswerIndex: 0,
        explanation: "製造原価報告書は、製品の製造原価を計算し、その内容を報告するために作成されます。"
            ),
            QuizQuestion(
        question: "仕入帳の役割は何ですか？",
        choices: [
          "仕入取引の記録を管理する",
          "売上取引の記録を管理する",
          "現金の出入りを管理する",
          "固定資産の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "仕入帳は、商品の仕入取引に関する詳細な記録を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "資本金の増減を記録するための帳簿はどれですか？",
        choices: [
          "仕訳帳",
          "総勘定元帳",
          "資本金元帳",
          "固定資産台帳"
        ],
        correctAnswerIndex: 2,
        explanation: "資本金元帳は、会社の資本金の増減を記録するための帳簿です。"
            ),
            QuizQuestion(
        question: "棚卸資産台帳の目的は何ですか？",
        choices: [
          "棚卸資産の数量と金額を管理する",
          "固定資産の数量と金額を管理する",
          "現金の出入りを管理する",
          "売掛金の管理を行う"
        ],
        correctAnswerIndex: 0,
        explanation: "棚卸資産台帳は、棚卸資産の数量と金額を詳細に管理し、期末の棚卸高を把握するための帳簿です。"
            ),
            QuizQuestion(
        question: "売掛金回収予定表の役割は何ですか？",
        choices: [
          "売掛金の回収予定を管理する",
          "買掛金の支払予定を管理する",
          "現金の出入りを管理する",
          "売上の記録を管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "売掛金回収予定表は、売掛金の回収予定を管理し、資金繰りの計画に役立てるための帳簿です。"
            ),
            QuizQuestion(
        question: "固定資産台帳にはどのような情報が記載されますか？",
        choices: [
          "固定資産の取得日、取得原価、減価償却費など",
          "現金の入出金日、金額、残高など",
          "売掛金の発生日、金額、回収予定日など",
          "仕入商品の発注日、仕入先、金額など"
        ],
        correctAnswerIndex: 0,
        explanation: "固定資産台帳には、固定資産の取得日、取得原価、減価償却費、除却日などの情報が記載されます。"
            ),
            QuizQuestion(
        question: "帳簿組織において、補助簿の役割は何ですか？",
        choices: [
          "主要簿の内容を補完するため",
          "取引の二重記録を防ぐため",
          "財務諸表を作成するため",
          "監査を容易にするため"
        ],
        correctAnswerIndex: 0,
        explanation: "補助簿は、主要簿の内容を補完し、詳細な取引記録を管理するための帳簿です。主要簿だけでは把握しきれない詳細な情報を提供します。"
            ),
            QuizQuestion(
        question: "帳簿の保存期間は通常どれくらいですか？",
        choices: [
          "3年間",
          "5年間",
          "7年間",
          "10年間"
        ],
        correctAnswerIndex: 2,
        explanation: "帳簿の保存期間は通常7年間と定められており、この期間内に保存しておく必要があります。"
            ),
            QuizQuestion(
        question: "現金過不足帳の役割は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "現金の出入りを記録する",
          "現金の収支を予測する",
          "現金の紛失を防ぐ"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
            ),
            QuizQuestion(
        question: "損益計算書の目的は何ですか？",
        choices: [
          "一定期間の収益と費用を計算し、利益を示す",
          "財政状態を示す",
          "現金の流れを示す",
          "資本の変動を示す"
        ],
        correctAnswerIndex: 0,
        explanation: "損益計算書は、一定期間の収益と費用を計算し、その期間の利益や損失を示す財務諸表です。"
            ),
            QuizQuestion(
        question: "伝票を用いる帳簿組織の利点は何ですか？",
        choices: [
          "取引の証拠を保管しやすい",
          "取引を簡潔に記録できる",
          "誤った仕訳を防げる",
          "現金の管理が容易になる"
        ],
        correctAnswerIndex: 0,
        explanation: "伝票を用いる帳簿組織では、取引の証拠を伝票として保管しやすく、後で確認や修正がしやすい利点があります。"
            ),
            QuizQuestion(
        question: "帳簿の訂正方法として適切なものはどれですか？",
        choices: [
          "修正液で訂正する",
          "二重線を引いて訂正印を押す",
          "消しゴムで消す",
          "新しい帳簿に書き直す"
        ],
        correctAnswerIndex: 1,
        explanation: "帳簿の訂正は、誤った箇所に二重線を引き、その上に訂正印を押す方法が適切です。修正液や消しゴムでの訂正は不適切です。"
            ),
            QuizQuestion(
        question: "小口現金の管理を効率化するための方法は何ですか？",
        choices: [
          "小口現金出納帳を使用する",
          "総勘定元帳に記録する",
          "現金過不足帳を使用する",
          "試算表を作成する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金の管理を効率化するために、小口現金出納帳を使用し、詳細な取引記録を行うことが重要です。"
            ),
            QuizQuestion(
        question: "小口現金出納帳の役割は何ですか？",
        choices: [
          "小口現金の取引を記録する",
          "現金の出入りを管理する",
          "大口の現金取引を管理する",
          "仕訳帳の内容を補完する"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳は、小口現金の取引を詳細に記録するための補助簿です。"
            ),
            QuizQuestion(
        question: "試算表の目的は何ですか？",
        choices: [
          "財務諸表の作成",
          "勘定科目の残高確認",
          "予算の作成",
          "税務申告のためのデータ収集"
        ],
        correctAnswerIndex: 1,
        explanation: "試算表は、各勘定科目の残高を確認し、帳簿が正しく記録されているかをチェックするために作成されます。"
            ),
            QuizQuestion(
        question: "帳簿組織において、伝票を用いる目的は何ですか？",
        choices: [
          "取引を簡潔に記録するため",
          "取引の証拠として保管するため",
          "現金の出入りを管理するため",
          "勘定科目の残高を確認するため"
        ],
        correctAnswerIndex: 1,
        explanation: "伝票は、取引の証拠として記録し、保管するために使用されます。伝票を基に仕訳帳に記録されます。"
            ),
            QuizQuestion(
        question: "総勘定元帳への転記を行う際の注意点は何ですか？",
        choices: [
          "仕訳帳と同じ日付順に記録する",
          "各勘定科目ごとに記録する",
          "金額を省略せずに記録する",
          "摘要欄を埋める必要はない"
        ],
        correctAnswerIndex: 1,
        explanation: "総勘定元帳には、各勘定科目ごとに仕訳帳から転記されるため、勘定科目ごとに記録する必要があります。"
            ),
            QuizQuestion(
        question: "売上帳はどのような補助簿ですか？",
        choices: [
          "売上の記録を管理する",
          "売掛金の管理を行う",
          "仕入の記録を管理する",
          "現金の出入りを管理する"
        ],
        correctAnswerIndex: 0,
        explanation: "売上帳は、商品の販売取引に関する詳細な記録を管理するための補助簿です。"
            ),
            QuizQuestion(
        question: "決算整理仕訳の目的は何ですか？",
        choices: [
          "財務諸表を正確に作成するため",
          "現金の出入りを確認するため",
          "仕訳帳の内容を修正するため",
          "勘定科目の残高を確認するため"
        ],
        correctAnswerIndex: 0,
        explanation: "決算整理仕訳は、財務諸表を正確に作成するために、期末に行われる修正仕訳です。"
            ),
            QuizQuestion(
        question: "買掛金元帳の主な利用目的は何ですか？",
        choices: [
          "仕入先ごとの買掛金の管理",
          "現金の出入りの管理",
          "売上の記録管理",
          "固定資産の記録管理"
        ],
        correctAnswerIndex: 0,
        explanation: "買掛金元帳は、仕入先ごとの買掛金の取引を管理し、未払金の状態を把握するための補助簿です。"
            ),
            QuizQuestion(
        question: "損益計算書の目的は何ですか？",
        choices: [
          "一定期間の収益と費用を計算し、利益を示す",
          "財政状態を示す",
          "現金の流れを示す",
          "資本の変動を示す"
        ],
        correctAnswerIndex: 0,
        explanation: "損益計算書は、一定期間の収益と費用を計算し、その期間の利益や損失を示す財務諸表です。"
            ),
            QuizQuestion(
        question: "財務諸表において、貸借対照表の役割は何ですか？",
        choices: [
          "会社の財政状態を示す",
          "会社の収益性を示す",
          "会社のキャッシュフローを示す",
          "会社の株主資本の変動を示す"
        ],
        correctAnswerIndex: 0,
        explanation: "貸借対照表は、会社の一定時点における財政状態を示し、資産、負債、資本の状況を明らかにします。"
            ),
            QuizQuestion(
        question: "現金過不足帳の役割は何ですか？",
        choices: [
          "現金の過不足を記録し調整する",
          "現金の出入りを記録する",
          "現金の収支を予測する",
          "現金の紛失を防ぐ"
        ],
        correctAnswerIndex: 0,
        explanation: "現金過不足帳は、現金の過不足を記録し、その原因を調査・調整するための帳簿です。"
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
        QuizView(quizzes: shuffledQuizList, quizLevel: .appliedStrategy, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizAppliedStrategyListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizAppliedStrategyListView(isPresenting: .constant(false))
    }
}
