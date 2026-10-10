//
//  QuizITStrategyListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizSystemKaihatuListView: View {
    @Binding var isPresenting: Bool
    
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
        question: "帳簿組織において、内部取引を記録するための帳簿はどれですか？",
        choices: [
            "内部取引帳",
            "仕訳帳",
            "総勘定元帳",
            "補助元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "内部取引帳は、企業内部の取引を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、資本取引を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "資本取引帳",
            "現金出納帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "資本取引帳は、資本取引を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、棚卸資産の増減を記録する帳簿はどれですか？",
        choices: [
            "棚卸帳",
            "仕訳帳",
            "総勘定元帳",
            "在庫台帳"
        ],
        correctAnswerIndex: 3,
        explanation: "在庫台帳は、棚卸資産の増減を記録するための帳簿です。"
        ),
        QuizQuestion(
        question: "帳簿組織において、買掛金の支払い状況を記録する帳簿はどれですか？",
        choices: [
            "仕入帳",
            "買掛金元帳",
            "現金出納帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "買掛金元帳は、買掛金の支払い状況を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、受取利息を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "利息記入帳",
            "現金出納帳",
            "売掛金元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "受取利息は、利息記入帳に記録されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、支払利息を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "利息記入帳",
            "現金出納帳",
            "買掛金元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "支払利息は、利息記入帳に記録されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、長期負債の管理を行う帳簿はどれですか？",
        choices: [
            "長期負債台帳",
            "総勘定元帳",
            "仕訳帳",
            "補助元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "長期負債台帳は、長期負債の管理を行うための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、短期借入金を記録する帳簿はどれですか？",
        choices: [
            "短期借入金台帳",
            "仕訳帳",
            "現金出納帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "短期借入金台帳は、短期借入金を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、決算整理仕訳を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "決算整理仕訳帳",
            "総勘定元帳",
            "補助元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "決算整理仕訳は、決算整理仕訳帳に記録されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、会計期間末の財務状況をまとめる帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "総勘定元帳",
            "貸借対照表",
            "補助元帳"
        ],
        correctAnswerIndex: 2,
        explanation: "貸借対照表は、会計期間末の財務状況をまとめるための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、損益計算書の作成に必要な帳簿はどれですか？",
        choices: [
            "総勘定元帳",
            "試算表",
            "仕訳帳",
            "決算整理仕訳帳"
        ],
        correctAnswerIndex: 1,
        explanation: "損益計算書の作成には、試算表が必要です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、企業の資産を記録する帳簿はどれですか？",
        choices: [
            "資産台帳",
            "総勘定元帳",
            "仕訳帳",
            "補助元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "資産台帳は、企業の資産を記録するための帳簿です。"
        ),
        QuizQuestion(
        question: "帳簿組織において、財務諸表の作成前に行うべき手続きは何ですか？",
        choices: [
            "棚卸",
            "仕訳記帳",
            "試算表作成",
            "減価償却計算"
        ],
        correctAnswerIndex: 2,
        explanation: "財務諸表の作成前には、試算表を作成して各勘定科目の残高を確認する必要があります。"
        ),

        QuizQuestion(
        question: "帳簿組織において、売上原価の算定に使用される帳簿はどれですか？",
        choices: [
            "仕入帳",
            "売上帳",
            "原価計算帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 2,
        explanation: "売上原価の算定には、原価計算帳が使用されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、企業の負債を記録する帳簿はどれですか？",
        choices: [
            "負債台帳",
            "仕訳帳",
            "貸借対照表",
            "補助元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "負債台帳は、企業の負債を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、仕入割引を記録する帳簿はどれですか？",
        choices: [
            "仕入帳",
            "売上帳",
            "割引記入帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 2,
        explanation: "仕入割引は、割引記入帳に記録されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、各部門の費用を管理するために使用される帳簿はどれですか？",
        choices: [
            "費用配分表",
            "部門費用帳",
            "総勘定元帳",
            "試算表"
        ],
        correctAnswerIndex: 1,
        explanation: "部門費用帳は、各部門の費用を管理するために使用される帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、利息の支払いや受取を記録する帳簿はどれですか？",
        choices: [
            "利息記入帳",
            "仕訳帳",
            "現金出納帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "利息の支払いや受取は、利息記入帳に記録されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、現金の収支を定期的に確認する帳簿はどれですか？",
        choices: [
            "現金予算表",
            "現金出納帳",
            "仕訳帳",
            "試算表"
        ],
        correctAnswerIndex: 1,
        explanation: "現金の収支は、現金出納帳で定期的に確認されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、企業の資本構成を記録する帳簿はどれですか？",
        choices: [
            "資本台帳",
            "総勘定元帳",
            "仕訳帳",
            "試算表"
        ],
        correctAnswerIndex: 0,
        explanation: "資本台帳は、企業の資本構成を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、税金の支払いや納付を記録する帳簿はどれですか？",
        choices: [
            "税金記入帳",
            "仕訳帳",
            "現金出納帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "税金の支払いや納付は、税金記入帳に記録されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、前払費用や未払費用を調整するための帳簿はどれですか？",
        choices: [
            "調整記入帳",
            "総勘定元帳",
            "仕訳帳",
            "試算表"
        ],
        correctAnswerIndex: 2,
        explanation: "前払費用や未払費用の調整は、仕訳帳に記録されます。"
        ),
        QuizQuestion(
        question: "帳簿組織において、月次の締め処理を行う帳簿はどれですか？",
        choices: [
            "現金出納帳",
            "総勘定元帳",
            "仕訳帳",
            "月次試算表"
        ],
        correctAnswerIndex: 3,
        explanation: "月次試算表は、月次の締め処理を行うために使用される帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、銀行勘定調整表の目的は何ですか？",
        choices: [
            "現金残高の確認",
            "銀行残高と帳簿残高の一致確認",
            "売掛金の管理",
            "備品の管理"
        ],
        correctAnswerIndex: 1,
        explanation: "銀行勘定調整表は、銀行残高と帳簿残高の一致を確認するために使用されます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、給与支払を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "給与台帳",
            "現金出納帳",
            "買掛金元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "給与台帳は、給与支払を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、商品の仕入れを記録する帳簿はどれですか？",
        choices: [
            "仕入帳",
            "売上帳",
            "現金出納帳",
            "備品台帳"
        ],
        correctAnswerIndex: 0,
        explanation: "仕入帳は、商品の仕入れに関する取引を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、財務諸表を作成するための基礎となる帳簿はどれですか？",
        choices: [
            "総勘定元帳",
            "仕訳帳",
            "試算表",
            "補助元帳"
        ],
        correctAnswerIndex: 2,
        explanation: "試算表は、財務諸表を作成するための基礎となる帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、定期的に棚卸しを行う際に使用される帳簿はどれですか？",
        choices: [
            "在庫台帳",
            "総勘定元帳",
            "仕訳帳",
            "現金出納帳"
        ],
        correctAnswerIndex: 0,
        explanation: "在庫台帳は、定期的に棚卸しを行う際に使用される帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、受取手形を管理する帳簿はどれですか？",
        choices: [
            "支払手形記入帳",
            "受取手形元帳",
            "仕訳帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "受取手形元帳は、受取手形を管理するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、支払手形の発行を記録する帳簿はどれですか？",
        choices: [
            "支払手形記入帳",
            "受取手形元帳",
            "仕訳帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "支払手形記入帳は、支払手形の発行を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、固定資産の減価償却を記録する帳簿はどれですか？",
        choices: [
            "備品台帳",
            "減価償却台帳",
            "現金出納帳",
            "売掛金元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "減価償却台帳は、固定資産の減価償却を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、売上の詳細を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "売上帳",
            "現金出納帳",
            "備品台帳"
        ],
        correctAnswerIndex: 1,
        explanation: "売上帳は、売上の詳細を記録するための帳簿です。"
        ),
        QuizQuestion(
        question: "小口現金出納帳の主な目的は何ですか？",
        choices: [
            "大口の現金取引を記録する",
            "小口の現金支出を管理する",
            "売掛金の管理を行う",
            "固定資産の取得を記録する"
        ],
        correctAnswerIndex: 1,
        explanation: "小口現金出納帳は小口の現金支出を管理するための帳簿です。"
        ),

        QuizQuestion(
        question: "備品台帳にはどのような情報が記載されますか？",
        choices: [
            "現金の収入と支出",
            "備品の取得日、取得金額、廃棄日など",
            "売掛金の回収状況",
            "仕入先への支払い状況"
        ],
        correctAnswerIndex: 1,
        explanation: "備品台帳には、備品の取得日、取得金額、廃棄日などの情報が記載されます。"
        ),

        QuizQuestion(
        question: "帳簿組織における補助元帳の役割は何ですか？",
        choices: [
            "主要な勘定科目の集計を行う",
            "特定の取引の詳細を補足的に記録する",
            "試算表の作成を支援する",
            "財務諸表の作成を補助する"
        ],
        correctAnswerIndex: 1,
        explanation: "補助元帳は、特定の取引の詳細を補足的に記録する役割を持ちます。"
        ),

        QuizQuestion(
        question: "総勘定元帳に転記される前に取引を記録する帳簿はどれですか？",
        choices: [
            "試算表",
            "補助元帳",
            "仕訳帳",
            "現金出納帳"
        ],
        correctAnswerIndex: 2,
        explanation: "取引はまず仕訳帳に記録され、その後総勘定元帳に転記されます。"
        ),

        QuizQuestion(
        question: "試算表の作成時に確認されるのはどの情報ですか？",
        choices: [
            "各勘定科目の取引履歴",
            "各勘定科目の残高",
            "現金の収入と支出の詳細",
            "備品の取得と廃棄の詳細"
        ],
        correctAnswerIndex: 1,
        explanation: "試算表の作成時には、各勘定科目の残高が確認されます。"
        ),

        QuizQuestion(
        question: "小口現金出納帳の残高を確認する目的は何ですか？",
        choices: [
            "現金の不足や過剰を確認するため",
            "売掛金の回収状況を確認するため",
            "仕入先への支払い状況を確認するため",
            "備品の取得と廃棄を確認するため"
        ],
        correctAnswerIndex: 0,
        explanation: "小口現金出納帳の残高を確認することで、現金の不足や過剰を把握することができます。"
        ),

        QuizQuestion(
        question: "帳簿組織において、売上を記録する帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "売上帳",
            "現金出納帳",
            "備品台帳"
        ],
        correctAnswerIndex: 1,
        explanation: "売上帳は売上に関する取引を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、買掛金の管理を行う帳簿はどれですか？",
        choices: [
            "仕訳帳",
            "買掛金元帳",
            "現金出納帳",
            "備品台帳"
        ],
        correctAnswerIndex: 1,
        explanation: "買掛金元帳は買掛金の管理を行うための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、支払手形を記録する帳簿はどれですか？",
        choices: [
            "支払手形記入帳",
            "受取手形記入帳",
            "仕訳帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 0,
        explanation: "支払手形記入帳は支払手形に関する取引を記録するための帳簿です。"
        ),

        QuizQuestion(
        question: "帳簿組織において、受取手形を記録する帳簿はどれですか？",
        choices: [
            "支払手形記入帳",
            "受取手形記入帳",
            "仕訳帳",
            "総勘定元帳"
        ],
        correctAnswerIndex: 1,
        explanation: "受取手形記入帳は受取手形に関する取引を記録するための帳簿です。"
        )

    ] + ReviewedBookkeeping2026Questions.grade3BooksPractice + ChatGPTBookkeeping2026Questions.grade3BooksPractice
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
        _shuffledQuizList = State(initialValue: quizBeginnerList.shuffled())
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .kaihatu, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizSystemKaihatuListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizSystemKaihatuListView(isPresenting: .constant(false))
    }
}
