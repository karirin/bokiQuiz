//
//  QuizITManagementListView.swift
//  it
//
//  Created by Apple on 2024/03/10.
//

import SwiftUI

struct QuizITManagementListView: View {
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
            question: "利益率を計算するために必要な項目はどれですか？",
            choices: [
                "売上高と総資産",
                "売上高と売上原価",
                "売上高と利益",
                "売上高と負債"
            ],
            correctAnswerIndex: 2,
            explanation: "利益率は、売上高に対する利益の割合であり、売上高と利益を用いて計算されます。"
        ),
        QuizQuestion(
            question: "固定費の例として正しいものはどれですか？",
            choices: [
                "原材料費",
                "直接労務費",
                "工場の家賃",
                "販売手数料"
            ],
            correctAnswerIndex: 2,
            explanation: "固定費は生産量に関係なく一定の費用であり、工場の家賃がその一例です。"
        ),
        QuizQuestion(
            question: "変動費率とは何ですか？",
            choices: [
                "総費用に占める変動費の割合",
                "売上高に占める変動費の割合",
                "利益に占める変動費の割合",
                "資産に占める変動費の割合"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費率は、売上高に占める変動費の割合を示し、売上が増加するにつれて変動費も増加します。"
        ),
        QuizQuestion(
            question: "原価計算における「棚卸減耗費」とは何ですか？",
            choices: [
                "棚卸資産の購入費用",
                "棚卸資産の保管費用",
                "棚卸資産の減耗や劣化による損失費用",
                "棚卸資産の販売費用"
            ],
            correctAnswerIndex: 2,
            explanation: "棚卸減耗費は、棚卸資産の減耗や劣化による損失費用を指します。"
        ),
        QuizQuestion(
            question: "管理会計の一環として行われる「コストコントロール」とは何ですか？",
            choices: [
                "コストを計算すること",
                "コストを予算に従って管理し、コスト削減を図ること",
                "コストを報告すること",
                "コストを分析すること"
            ],
            correctAnswerIndex: 1,
            explanation: "コストコントロールは、コストを予算に従って管理し、コスト削減を図るための活動です。"
        ),
        QuizQuestion(
            question: "製造間接費の配賦基準として適切なものはどれですか？",
            choices: [
                "売上高",
                "作業時間",
                "販売数量",
                "広告費"
            ],
            correctAnswerIndex: 1,
            explanation: "製造間接費は、作業時間や機械時間などの基準に基づいて配賦されます。"
        ),
        QuizQuestion(
            question: "標準原価計算において「標準原価」とは何ですか？",
            choices: [
                "実際にかかった原価",
                "予算で計画された原価",
                "過去のデータに基づく原価",
                "予め設定された理想的な原価"
            ],
            correctAnswerIndex: 3,
            explanation: "標準原価は、予め設定された理想的な原価であり、効率的な製造活動を行うための基準となります。"
        ),
        QuizQuestion(
            question: "直接費と間接費の違いは何ですか？",
            choices: [
                "直接費は製品の製造に直接かかる費用であり、間接費は製品の製造に直接かからない費用である。",
                "直接費は固定費であり、間接費は変動費である。",
                "直接費は管理費であり、間接費は販売費である。",
                "直接費は原価であり、間接費は経費である。"
            ],
            correctAnswerIndex: 0,
            explanation: "直接費は製品の製造に直接かかる費用であり、間接費は製品の製造に直接かからない費用です。"
        ),
        QuizQuestion(
            question: "管理会計における「予算管理」の目的は何ですか？",
            choices: [
                "財務諸表の作成",
                "資金調達の計画",
                "経営計画の具体化と実績の評価",
                "株主への報告"
            ],
            correctAnswerIndex: 2,
            explanation: "予算管理は、経営計画を具体化し、実績を評価するためのツールです。"
        ),
        QuizQuestion(
            question: "原価計算における「直接材料費」とは何ですか？",
            choices: [
                "生産に必要な原材料の購入費用",
                "製造に直接関与しない材料の費用",
                "販売促進のための材料費",
                "管理活動に必要な材料費"
            ],
            correctAnswerIndex: 0,
            explanation: "直接材料費は、生産に必要な原材料の購入費用を指します。"
        ),
        QuizQuestion(
            question: "損益計算書において、売上総利益を求めるために必要な項目はどれですか？",
            choices: [
                "売上高と販売費",
                "売上高と売上原価",
                "売上高と営業利益",
                "売上高と固定費"
            ],
            correctAnswerIndex: 1,
            explanation: "売上総利益は、売上高から売上原価を差し引いて計算されます。"
        ),
        QuizQuestion(
            question: "費用配分とは何ですか？",
            choices: [
                "費用を各部門や製品に適切に配分すること",
                "収益を各部門や製品に適切に配分すること",
                "利益を各部門や製品に適切に配分すること",
                "資産を各部門や製品に適切に配分すること"
            ],
            correctAnswerIndex: 0,
            explanation: "費用配分は、費用を各部門や製品に適切に配分することです。これにより、正確な原価計算が可能になります。"
        ),
        QuizQuestion(
            question: "直接原価計算における「貢献利益」とは何ですか？",
            choices: [
                "売上高から変動費を差し引いた利益",
                "売上高から固定費を差し引いた利益",
                "総収益から総費用を差し引いた利益",
                "営業利益から営業外収益を差し引いた利益"
            ],
            correctAnswerIndex: 0,
            explanation: "貢献利益は、売上高から変動費を差し引いた利益です。これにより、固定費のカバーと利益創出のための貢献度を示します。"
        ),
        QuizQuestion(
            question: "予算差異の分析とは何ですか？",
            choices: [
                "予算と実際の数値の差を分析すること",
                "予算と計画の差を分析すること",
                "実際の数値と計画の差を分析すること",
                "収益と費用の差を分析すること"
            ],
            correctAnswerIndex: 0,
            explanation: "予算差異の分析は、予算と実際の数値の差を分析することです。これにより、計画通りに進んでいるかどうかを確認し、必要に応じて対策を講じます。"
        ),
        QuizQuestion(
            question: "工業簿記で用いられる「作業別原価計算」とは何ですか？",
            choices: [
                "製品ごとに原価を計算する方法",
                "作業ごとに原価を計算する方法",
                "部門ごとに原価を計算する方法",
                "全体として原価を一括して計算する方法"
            ],
            correctAnswerIndex: 1,
            explanation: "作業別原価計算は、作業ごとに原価を計算する方法であり、特定の作業にかかるコストを明確にするために使用されます。"
        ),
        QuizQuestion(
            question: "総合原価計算とは何ですか？",
            choices: [
                "製品ごとに原価を計算する方法",
                "部門ごとに原価を計算する方法",
                "全体としての原価を一括して計算する方法",
                "標準原価を基に計算する方法"
            ],
            correctAnswerIndex: 2,
            explanation: "総合原価計算は、全体としての原価を一括して計算する方法であり、製品別ではなく、全体の製造活動の原価を集計します。"
        ),
        QuizQuestion(
            question: "差異分析の目的は何ですか？",
            choices: [
                "財務諸表の作成",
                "予算と実績の差を分析し、原因を特定すること",
                "新製品の開発",
                "市場調査"
            ],
            correctAnswerIndex: 1,
            explanation: "差異分析の目的は、予算と実績の差を分析し、その原因を特定して経営改善に役立てることです。"
        ),
        QuizQuestion(
            question: "原価管理の主要な方法はどれですか？",
            choices: [
                "標準原価計算",
                "実際原価計算",
                "活動基準原価計算",
                "すべての方法"
            ],
            correctAnswerIndex: 3,
            explanation: "原価管理には標準原価計算、実際原価計算、活動基準原価計算などの主要な方法があります。それぞれの方法が異なる原価管理の目的や状況に応じて使用されます。"
        ),
        QuizQuestion(
            question: "ABC（活動基準原価計算）の利点は何ですか？",
            choices: [
                "簡単で迅速な計算ができる",
                "製品やサービスの原価をより正確に把握できる",
                "他の原価計算方法よりも低コストである",
                "一般に受け入れられている会計原則に基づいている"
            ],
            correctAnswerIndex: 1,
            explanation: "ABC（活動基準原価計算）は、製品やサービスの原価をより正確に把握できる利点があります。これは、具体的な活動に基づいて原価を計算するためです。"
        ),
        QuizQuestion(
            question: "原価計算における「直接費」とは何ですか？",
            choices: [
                "生産活動に直接関連しない費用",
                "生産活動に直接関連する費用",
                "固定費",
                "変動費"
            ],
            correctAnswerIndex: 1,
            explanation: "直接費は、生産活動に直接関連する費用です。具体的には、原材料費や直接労務費が含まれます。"
        ),
        QuizQuestion(
            question: "製品原価に含まれる費用として正しいのはどれですか？",
            choices: [
                "販管費",
                "間接材料費",
                "営業外費用",
                "特別利益"
            ],
            correctAnswerIndex: 1,
            explanation: "製品原価には、製品の製造に直接関連する費用である直接材料費や間接材料費が含まれます。"
        ),
        QuizQuestion(
            question: "原価計算で用いられる「標準原価」とは何ですか？",
            choices: [
                "過去の実績に基づく原価",
                "未来の予測に基づく原価",
                "予め設定された基準原価",
                "実際にかかった原価"
            ],
            correctAnswerIndex: 2,
            explanation: "標準原価は、予め設定された基準に基づく原価であり、実際原価との比較により効率性を評価するために用いられます。"
        ),
        QuizQuestion(
            question: "原価計算における「直接労務費」とは何ですか？",
            choices: [
                "工場の管理職の給与",
                "製品の製造に直接かかわる労働者の賃金",
                "営業部門の従業員の給与",
                "間接部門の従業員の給与"
            ],
            correctAnswerIndex: 1,
            explanation: "直接労務費は、製品の製造に直接かかわる労働者の賃金を指します。"
        ),
        QuizQuestion(
            question: "変動費と固定費の違いは何ですか？",
            choices: [
                "変動費は生産量に関係なく一定の費用であり、固定費は生産量に比例して変動する費用である。",
                "変動費は生産量に比例して変動する費用であり、固定費は生産量に関係なく一定の費用である。",
                "変動費は製品の製造に直接関連する費用であり、固定費は製品の製造に直接関連しない費用である。",
                "変動費は長期的に一定の費用であり、固定費は短期的に変動する費用である。"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費は生産量に比例して変動する費用であり、固定費は生産量に関係なく一定の費用です。"
        ),
        QuizQuestion(
            question: "予算編成の目的は何ですか？",
            choices: [
                "資金調達のため",
                "従業員のモチベーション向上のため",
                "経営計画の具体化とコントロールのため",
                "市場シェアの拡大のため"
            ],
            correctAnswerIndex: 2,
            explanation: "予算編成の目的は、経営計画を具体化し、コントロールするためです。これにより、企業の目標達成に向けた具体的な行動計画を策定できます。"
        ),
        QuizQuestion(
            question: "工業簿記における「製品原価」に含まれないものはどれですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "製造間接費",
                "販売費"
            ],
            correctAnswerIndex: 3,
            explanation: "製品原価には、直接材料費、直接労務費、製造間接費が含まれますが、販売費は含まれません。"
        ),
        QuizQuestion(
            question: "部門別原価計算の目的は何ですか？",
            choices: [
                "製品の販売価格を決定するため",
                "各部門の原価を明確にし、原価管理を行うため",
                "財務諸表を作成するため",
                "税務申告を行うため"
            ],
            correctAnswerIndex: 1,
            explanation: "部門別原価計算は、各部門の原価を明確にし、原価管理を行うために行われます。"
        ),
        QuizQuestion(
            question: "原価管理の目的は何ですか？",
            choices: [
                "原価を削減し、利益を最大化するため",
                "製品の品質を向上させるため",
                "市場シェアを拡大するため",
                "従業員の満足度を向上させるため"
            ],
            correctAnswerIndex: 0,
            explanation: "原価管理の目的は、原価を削減し、利益を最大化することです。"
        ),
        QuizQuestion(
            question: "損益分岐点分析で求めるのは何ですか？",
            choices: [
                "総収益が総費用を上回る点",
                "総収益が総費用と等しくなる点",
                "総収益が総費用を下回る点",
                "総収益が最大となる点"
            ],
            correctAnswerIndex: 1,
            explanation: "損益分岐点分析では、総収益が総費用と等しくなる点を求めます。この点で、企業は利益も損失も出さない状態となります。"
        ),
        QuizQuestion(
            question: "工業簿記で「変動費」として扱われるのは次のうちどれですか？",
            choices: [
                "家賃",
                "直接材料費",
                "減価償却費",
                "管理費"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費は生産量や販売量に比例して増減する費用であり、直接材料費がその一例です。"
        ),
        QuizQuestion(
            question: "製品原価に含まれる費用はどれですか？",
            choices: [
                "販売費",
                "一般管理費",
                "直接材料費",
                "利息費用"
            ],
            correctAnswerIndex: 2,
            explanation: "製品原価には、製品の製造に直接かかる費用、例えば直接材料費や直接労務費が含まれます。"
        ),
        QuizQuestion(
            question: "製造間接費とは何ですか？",
            choices: [
                "直接材料費",
                "直接労務費",
                "製品の製造に直接関連しない費用",
                "販売費"
            ],
            correctAnswerIndex: 2,
            explanation: "製造間接費は、製品の製造に直接関連しない費用で、例えば工場の光熱費や間接労務費などが含まれます。"
        ),
        QuizQuestion(
            question: "変動費の例として正しいものはどれですか？",
            choices: [
                "家賃",
                "減価償却費",
                "直接労務費",
                "固定資産税"
            ],
            correctAnswerIndex: 2,
            explanation: "変動費は生産量や販売量に比例して変動する費用であり、直接労務費がその一例です。"
        ),
        QuizQuestion(
            question: "利益計画のために使用される会計手法は何ですか？",
            choices: [
                "財務会計",
                "管理会計",
                "税務会計",
                "監査会計"
            ],
            correctAnswerIndex: 1,
            explanation: "管理会計は、企業の内部管理や意思決定のために使用される会計手法で、利益計画などに役立ちます。"
        ),
        QuizQuestion(
            question: "当期純利益の計算において、総収益から差し引く項目はどれですか？",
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
            question: "変動費とは何ですか？",
            choices: [
                "生産量や販売量に関係なく一定の費用",
                "生産量や販売量に比例して増減する費用",
                "原材料費や労務費などの費用",
                "製品の製造に直接関連しない費用"
            ],
            correctAnswerIndex: 1,
            explanation: "変動費は、生産量や販売量に比例して増減する費用です。例としては、原材料費や直接労務費があります。"
        ),
        QuizQuestion(
            question: "固定費とは何ですか？",
            choices: [
                "生産量や販売量に関係なく一定の費用",
                "生産量や販売量に比例して増減する費用",
                "製品の製造に直接関連しない費用",
                "販売促進費や広告費などの費用"
            ],
            correctAnswerIndex: 0,
            explanation: "固定費は、生産量や販売量に関係なく一定の費用です。例としては、家賃や給与などがあります。"
        ),
        QuizQuestion(
            question: "管理会計の目的は何ですか？",
            choices: [
                "企業の外部関係者に対する報告",
                "企業の内部管理や意思決定の支援",
                "税務申告のための資料作成",
                "財務諸表の作成"
            ],
            correctAnswerIndex: 1,
            explanation: "管理会計の目的は、企業の内部管理や意思決定の支援です。これは、経営者が効果的な経営戦略を立てるために重要な情報を提供します。"
        ),
        QuizQuestion(
            question: "原価計算の主な方法は何ですか？",
            choices: [
                "標準原価計算、実際原価計算、直接原価計算",
                "標準原価計算、変動原価計算、完全原価計算",
                "標準原価計算、実際原価計算、変動原価計算",
                "標準原価計算、実際原価計算、変動原価計算、完全原価計算"
            ],
            correctAnswerIndex: 3,
            explanation: "原価計算の主な方法には、標準原価計算、実際原価計算、変動原価計算、完全原価計算があります。それぞれの方法は、異なる目的や状況に応じて使用されます。"
        ),
        QuizQuestion(
            question: "標準原価計算とは何ですか？",
            choices: [
                "生産量や販売量に比例して増減する費用を計算する方法",
                "実際にかかった費用を計算する方法",
                "事前に設定した標準的な費用を基準に原価を計算する方法",
                "すべての費用を均等に配分して計算する方法"
            ],
            correctAnswerIndex: 2,
            explanation: "標準原価計算は、事前に設定した標準的な費用を基準に原価を計算する方法です。これにより、実際の原価と標準原価の差異を分析し、効率的な原価管理を行います。"
        )
    ] + ReviewedBookkeeping2026Questions.grade2CostFoundation + ChatGPTBookkeeping2026Questions.grade2CostFoundation
        
    @State private var shuffledQuizList: [QuizQuestion]
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(isPresenting: Binding<Bool>, isInfiniteMode: Bool = false) {
        _isPresenting = isPresenting
        self.isInfiniteMode = isInfiniteMode
        _shuffledQuizList = State(
            initialValue: (quizBeginnerList + grade2CostStandardCVPQuestions).shuffled()
        )
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        QuizView(quizzes: shuffledQuizList, quizLevel: .itManagement, isInfiniteMode: isInfiniteMode, authManager: authManager, audioManager: audioManager, isPresenting: $isPresenting, interstitial: sharedInterstitial)
    }
}

struct QuizITManagementListView_Previews: PreviewProvider {
    static var previews: some View {
        QuizITManagementListView(isPresenting: .constant(false))
    }
}
