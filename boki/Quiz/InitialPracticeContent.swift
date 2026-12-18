import Foundation

/// 簿記の入門テーマで操作と解説を体験する。3問の成績から検定全体の実力は推定しない。
enum InitialPracticeContent {
    static let practiceVersion = "bookkeeping_basics_v1"
    static let stepTitles = ["簿記の5要素", "借方と貸方", "仕訳の実践"]
    static let reviewTopics = ["資産と負債", "借方と貸方", "借入金の仕訳"]
    static let learningTopics = [
        "財産は「資産」、返す義務は「負債」",
        "資産が増えたら借方（左）に書く",
        "増減を当てはめれば仕訳できる"
    ]
    static let questions: [QuizQuestion] = [
        QuizQuestion(
            id: "onboarding.bookkeeping.assets.v1",
            question: "お店が持っている現金や商品、建物のような財産を、簿記では何という？",
            choices: ["資産", "負債", "収益", "費用"],
            correctAnswerIndex: 0,
            explanation: "現金・商品・建物のように、会社が持っている財産を「資産」といいます。\n\n簿記では取引を「資産・負債・純資産・収益・費用」の5つのグループに分けて記録します。借入金のように返す義務があるものは「負債」です。"
        ),
        QuizQuestion(
            id: "onboarding.bookkeeping.debit.v1",
            question: "仕訳では左側を「借方」、右側を「貸方」といいます。資産である現金が増えたとき、現金はどちらに書く？",
            choices: ["貸方（右）", "借方（左）", "どちらにも書かない", "左右の両方に書く"],
            correctAnswerIndex: 1,
            explanation: "資産が増えたときは借方（左）に書きます。減ったときは反対の貸方（右）です。\n\n反対に、負債が増えたときは貸方（右）に書きます。1つの取引では、借方と貸方の金額が必ず同じになります。"
        ),
        QuizQuestion(
            id: "onboarding.bookkeeping.loan.v1",
            question: "銀行から現金100,000円を借りました。先ほどの学びを使うと、正しい仕訳は？",
            choices: [
                "（借）借入金 100,000 ／（貸）現金 100,000",
                "（借）現金 100,000 ／（貸）売上 100,000",
                "（借）現金 100,000 ／（貸）借入金 100,000",
                "（借）現金 100,000 ／（貸）現金 100,000"
            ],
            correctAnswerIndex: 2,
            explanation: "現金（資産）が増えたので借方に、返す義務である借入金（負債）が増えたので貸方に書きます。\n\nこのように「何が増えて、何が減ったか」を5つのグループに当てはめると、どんな取引でも仕訳できるようになります。"
        )
    ]
}
