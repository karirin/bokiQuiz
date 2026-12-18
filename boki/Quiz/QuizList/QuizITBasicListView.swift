//
//  QuizList.swift
//  it
//
//  Created by hashimo ryoya on 2023/09/16.
//

import SwiftUI

struct QuizITBasicList: View {
    @Binding var isPresenting: Bool
    let isInfiniteMode: Bool
    let isInitialDiagnostic: Bool
    let isLearningTour: Bool
    let learningContext: LearningEntryContext?
    let quizBeginnerList: [QuizQuestion] = [
        QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n広告費として現金10,000円を支払った。",
         choices: [
           "借方：広告費 10,000円／貸方：現金 10,000円",
           "借方：現金 10,000円／貸方：広告費 10,000円",
           "借方：広告費 10,000円／貸方：買掛金 10,000円",
           "借方：現金 10,000円／貸方：買掛金 10,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "広告費を現金で支払った場合、広告費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n会議費用として現金5,000円を支払った。",
         choices: [
           "借方：会議費 5,000円／貸方：現金 5,000円",
           "借方：現金 5,000円／貸方：会議費 5,000円",
           "借方：会議費 5,000円／貸方：買掛金 5,000円",
           "借方：現金 5,000円／貸方：買掛金 5,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "会議費用を現金で支払った場合、会議費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n事務用品を現金3,000円で購入した。",
         choices: [
           "借方：事務用品費 3,000円／貸方：現金 3,000円",
           "借方：現金 3,000円／貸方：事務用品費 3,000円",
           "借方：事務用品費 3,000円／貸方：買掛金 3,000円",
           "借方：現金 3,000円／貸方：買掛金 3,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "事務用品を現金で購入した場合、事務用品費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n交際費として現金8,000円を支払った。",
         choices: [
           "借方：交際費 8,000円／貸方：現金 8,000円",
           "借方：現金 8,000円／貸方：交際費 8,000円",
           "借方：交際費 8,000円／貸方：買掛金 8,000円",
           "借方：現金 8,000円／貸方：買掛金 8,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "交際費を現金で支払った場合、交際費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n電話代として現金2,000円を支払った。",
         choices: [
           "借方：通信費 2,000円／貸方：現金 2,000円",
           "借方：現金 2,000円／貸方：通信費 2,000円",
           "借方：通信費 2,000円／貸方：買掛金 2,000円",
           "借方：現金 2,000円／貸方：買掛金 2,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "電話代を現金で支払った場合、通信費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n備品の修理費用として現金15,000円を支払った。",
         choices: [
           "借方：修繕費 15,000円／貸方：現金 15,000円",
           "借方：現金 15,000円／貸方：修繕費 15,000円",
           "借方：修繕費 15,000円／貸方：買掛金 15,000円",
           "借方：現金 15,000円／貸方：買掛金 15,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "備品の修理費用を現金で支払った場合、修繕費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n消耗品を現金1,000円で購入した。",
         choices: [
           "借方：消耗品費 1,000円／貸方：現金 1,000円",
           "借方：現金 1,000円／貸方：消耗品費 1,000円",
           "借方：消耗品費 1,000円／貸方：買掛金 1,000円",
           "借方：現金 1,000円／貸方：買掛金 1,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "消耗品を現金で購入した場合、消耗品費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n保険料として現金7,000円を支払った。",
         choices: [
           "借方：保険料 7,000円／貸方：現金 7,000円",
           "借方：現金 7,000円／貸方：保険料 7,000円",
           "借方：保険料 7,000円／貸方：買掛金 7,000円",
           "借方：現金 7,000円／貸方：買掛金 7,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "保険料を現金で支払った場合、保険料（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n修繕費として現金4,000円を支払った。",
         choices: [
           "借方：修繕費 4,000円／貸方：現金 4,000円",
           "借方：現金 4,000円／貸方：修繕費 4,000円",
           "借方：修繕費 4,000円／貸方：買掛金 4,000円",
           "借方：現金 4,000円／貸方：買掛金 4,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "修繕費を現金で支払った場合、修繕費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n交通費として現金1,200円を支払った。",
         choices: [
           "借方：交通費 1,200円／貸方：現金 1,200円",
           "借方：現金 1,200円／貸方：交通費 1,200円",
           "借方：交通費 1,200円／貸方：買掛金 1,200円",
           "借方：現金 1,200円／貸方：買掛金 1,200円"
         ],
         correctAnswerIndex: 0,
         explanation: "交通費を現金で支払った場合、交通費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n当座預金口座に50,000円を預け入れた。",
         choices: [
           "借方：現金 50,000円／貸方：当座預金 50,000円",
           "借方：当座預金 50,000円／貸方：現金 50,000円",
           "借方：当座預金 50,000円／貸方：売掛金 50,000円",
           "借方：現金 50,000円／貸方：売掛金 50,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "当座預金口座に現金を預け入れた場合、当座預金（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\nパソコンを現金で購入し、50,000円支払った。",
         choices: [
           "借方：現金 50,000円／貸方：備品 50,000円",
           "借方：備品 50,000円／貸方：現金 50,000円",
           "借方：備品 50,000円／貸方：買掛金 50,000円",
           "借方：現金 50,000円／貸方：買掛金 50,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "パソコンを現金で購入した場合、備品（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n商品を30,000円で売り、代金は後払いとした。",
         choices: [
           "借方：現金 30,000円／貸方：売上 30,000円",
           "借方：売上 30,000円／貸方：売掛金 30,000円",
           "借方：売掛金 30,000円／貸方：売上 30,000円",
           "借方：現金 30,000円／貸方：売掛金 30,000円"
         ],
         correctAnswerIndex: 2,
         explanation: "商品を後払いで売った場合、売掛金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n給料として従業員に100,000円を現金で支払った。",
         choices: [
           "借方：現金 100,000円／貸方：給料 100,000円",
           "借方：給料 100,000円／貸方：現金 100,000円",
           "借方：給料 100,000円／貸方：買掛金 100,000円",
           "借方：現金 100,000円／貸方：買掛金 100,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "給料を現金で支払った場合、給料（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n借入金の返済として200,000円を現金で支払った。",
         choices: [
           "借方：借入金 200,000円／貸方：現金 200,000円",
           "借方：現金 200,000円／貸方：借入金 200,000円",
           "借方：借入金 200,000円／貸方：買掛金 200,000円",
           "借方：現金 200,000円／貸方：買掛金 200,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "借入金の返済として現金を支払った場合、借入金（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n事務用の備品を150,000円で購入し、代金は翌月支払うこととした。",
         choices: [
           "借方：備品 150,000円／貸方：未払金 150,000円",
           "借方：未払金 150,000円／貸方：備品 150,000円",
           "借方：備品 150,000円／貸方：現金 150,000円",
           "借方：現金 150,000円／貸方：備品 150,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "営業用の商品以外の資産である備品の後払い購入では、借方に備品、貸方に未払金を計上します。買掛金は通常の商品仕入れなどによる営業上の債務に用います。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n売掛金50,000円が銀行口座に振り込まれた。",
         choices: [
           "借方：当座預金 50,000円／貸方：売掛金 50,000円",
           "借方：売掛金 50,000円／貸方：当座預金 50,000円",
           "借方：現金 50,000円／貸方：売掛金 50,000円",
           "借方：売掛金 50,000円／貸方：現金 50,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "売掛金が銀行口座に振り込まれた場合、当座預金（借方）と売掛金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n備品の修理費用として現金20,000円を支払った。",
         choices: [
           "借方：修繕費 20,000円／貸方：現金 20,000円",
           "借方：現金 20,000円／貸方：修繕費 20,000円",
           "借方：修繕費 20,000円／貸方：買掛金 20,000円",
           "借方：現金 20,000円／貸方：買掛金 20,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "備品の修理費用を現金で支払った場合、修繕費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\nすでに未払配当金に計上している株主への配当金100,000円を、現金で支払った。",
         choices: [
           "借方：現金 100,000円／貸方：未払配当金 100,000円",
           "借方：未払配当金 100,000円／貸方：現金 100,000円",
           "借方：支払利息 100,000円／貸方：現金 100,000円",
           "借方：現金 100,000円／貸方：支払利息 100,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "配当の決定時に計上した未払配当金を借方で減らし、支払手段の現金を貸方で減らします。配当金の支払いは費用の発生ではありません。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n事務用品を現金で購入し、5,000円支払った。",
         choices: [
           "借方：事務用品費 5,000円／貸方：現金 5,000円",
           "借方：現金 5,000円／貸方：事務用品費 5,000円",
           "借方：事務用品費 5,000円／貸方：買掛金 5,000円",
           "借方：現金 5,000円／貸方：買掛金 5,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "事務用品を現金で購入した場合、事務用品費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n当座預金口座に100,000円を預け入れた。",
         choices: [
           "借方：現金 100,000円／貸方：当座預金 100,000円",
           "借方：当座預金 100,000円／貸方：現金 100,000円",
           "借方：当座預金 100,000円／貸方：売掛金 100,000円",
           "借方：現金 100,000円／貸方：売掛金 100,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "当座預金口座に現金を預け入れた場合、当座預金（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n家賃1,200円を現金で支払った。",
         choices: [
           "借方：現金 1,200円／貸方：家賃 1,200円",
           "借方：家賃 1,200円／貸方：現金 1,200円",
           "借方：家賃 1,200円／貸方：買掛金 1,200円",
           "借方：現金 1,200円／貸方：買掛金 1,200円"
         ],
         correctAnswerIndex: 1,
         explanation: "家賃を現金で支払った場合、家賃（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\nすでに未払配当金に計上している株主への配当金500円を、当座預金から振り込んだ。",
         choices: [
           "借方：未払配当金 500円／貸方：現金 500円",
           "借方：未払配当金 500円／貸方：当座預金 500円",
           "借方：当座預金 500円／貸方：未払配当金 500円",
           "借方：支払利息 500円／貸方：当座預金 500円"
         ],
         correctAnswerIndex: 1,
         explanation: "配当の決定時に計上した未払配当金を借方で減らし、支払手段の当座預金を貸方で減らします。配当金の支払いは費用の発生ではありません。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n商品を2,000円で売り、代金は掛け（後払い）とした。",
         choices: [
           "借方：現金 2,000円／貸方：売上 2,000円",
           "借方：売上 2,000円／貸方：売掛金 2,000円",
           "借方：売掛金 2,000円／貸方：売上 2,000円",
           "借方：現金 2,000円／貸方：売掛金 2,000円"
         ],
         correctAnswerIndex: 2,
         explanation: "商品を掛け（後払い）で売った場合、売掛金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n従業員の給料として現金3,500円を支払った。",
         choices: [
           "借方：現金 3,500円／貸方：給料 3,500円",
           "借方：給料 3,500円／貸方：現金 3,500円",
           "借方：給料 3,500円／貸方：買掛金 3,500円",
           "借方：現金 3,500円／貸方：買掛金 3,500円"
         ],
         correctAnswerIndex: 1,
         explanation: "従業員の給料を現金で支払った場合、給料（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n新しいパソコンを購入し、現金1,800円を支払った。",
         choices: [
           "借方：現金 1,800円／貸方：備品 1,800円",
           "借方：備品 1,800円／貸方：現金 1,800円",
           "借方：備品 1,800円／貸方：買掛金 1,800円",
           "借方：買掛金 1,800円／貸方：現金 1,800円"
         ],
         correctAnswerIndex: 1,
         explanation: "新しいパソコンを現金で購入した場合、備品（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n得意先に対して商品を4,000円で販売し、代金は後払いとした。",
         choices: [
           "借方：現金 4,000円／貸方：売上 4,000円",
           "借方：売上 4,000円／貸方：売掛金 4,000円",
           "借方：売掛金 4,000円／貸方：売上 4,000円",
           "借方：現金 4,000円／貸方：売掛金 4,000円"
         ],
         correctAnswerIndex: 2,
         explanation: "得意先に商品を後払いで販売した場合、売掛金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n備品を購入し、2,500円の小切手を振り出した。",
         choices: [
           "借方：備品 2,500円／貸方：当座預金 2,500円",
           "借方：当座預金 2,500円／貸方：備品 2,500円",
           "借方：備品 2,500円／貸方：現金 2,500円",
           "借方：現金 2,500円／貸方：備品 2,500円"
         ],
         correctAnswerIndex: 0,
         explanation: "備品を購入し、小切手を振り出した場合、備品（借方）と当座預金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n売掛金3,000円が銀行口座に振り込まれた。",
         choices: [
           "借方：当座預金 3,000円／貸方：売掛金 3,000円",
           "借方：売掛金 3,000円／貸方：当座預金 3,000円",
           "借方：現金 3,000円／貸方：売掛金 3,000円",
           "借方：売掛金 3,000円／貸方：現金 3,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "売掛金が銀行口座に振り込まれた場合、当座預金（借方）と売掛金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n取引先に対して買掛金2,700円を支払うため、小切手を振り出した。",
         choices: [
           "借方：買掛金 2,700円／貸方：当座預金 2,700円",
           "借方：当座預金 2,700円／貸方：買掛金 2,700円",
           "借方：買掛金 2,700円／貸方：現金 2,700円",
           "借方：現金 2,700円／貸方：買掛金 2,700円"
         ],
         correctAnswerIndex: 0,
         explanation: "買掛金を支払うために小切手を振り出した場合、買掛金（借方）と当座預金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n商品を1,600円で販売し、代金は現金で受け取った。",
         choices: [
           "借方：売掛金 1,600円／貸方：売上 1,600円",
           "借方：売上 1,600円／貸方：売掛金 1,600円",
           "借方：現金 1,600円／貸方：売上 1,600円",
           "借方：現金 1,600円／貸方：売掛金 1,600円"
         ],
         correctAnswerIndex: 2,
         explanation: "商品を現金で販売した場合、現金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "簿記の基本的なルールである「貸借平均の原則」とは何を意味しますか？",
         choices: [
           "借方の合計金額は貸方の合計金額と常に一致する",
           "現金の収入は常に支出を上回る",
           "資産は常に負債を上回る",
           "収益は常に費用を上回る"
         ],
         correctAnswerIndex: 0,
         explanation: "「貸借平均の原則」とは、借方の合計金額が貸方の合計金額と常に一致するという簿記の基本的なルールです。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n備品を現金で購入し、2,000円支払った。",
         choices: [
           "借方：現金 2,000円／貸方：備品 2,000円",
           "借方：備品 2,000円／貸方：現金 2,000円",
           "借方：備品 2,000円／貸方：買掛金 2,000円",
           "借方：現金 2,000円／貸方：買掛金 2,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "備品を現金で購入した場合、備品（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n得意先からの売掛金5,000円を現金で回収した。",
         choices: [
           "借方：売掛金 5,000円／貸方：現金 5,000円",
           "借方：現金 5,000円／貸方：売掛金 5,000円",
           "借方：売掛金 5,000円／貸方：買掛金 5,000円",
           "借方：現金 5,000円／貸方：買掛金 5,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "売掛金を現金で回収した場合、現金（借方）と売掛金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n従業員の交通費として現金300円を支払った。",
         choices: [
           "借方：交通費 300円／貸方：現金 300円",
           "借方：現金 300円／貸方：交通費 300円",
           "借方：交通費 300円／貸方：買掛金 300円",
           "借方：現金 300円／貸方：買掛金 300円"
         ],
         correctAnswerIndex: 0,
         explanation: "従業員の交通費を現金で支払った場合、交通費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n取引先からの借入金10,000円を銀行に振り込まれた。",
         choices: [
           "借方：現金 10,000円／貸方：借入金 10,000円",
           "借方：借入金 10,000円／貸方：現金 10,000円",
           "借方：現金 10,000円／貸方：売掛金 10,000円",
           "借方：売掛金 10,000円／貸方：現金 10,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "借入金が銀行に振り込まれた場合、現金（借方）と借入金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n商品を1,500円で売り、代金は後払いとした。",
         choices: [
           "借方：現金 1,500円／貸方：売上 1,500円",
           "借方：売掛金 1,500円／貸方：売上 1,500円",
           "借方：売上 1,500円／貸方：売掛金 1,500円",
           "借方：現金 1,500円／貸方：買掛金 1,500円"
         ],
         correctAnswerIndex: 1,
         explanation: "商品を後払いで販売した場合、売掛金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\nすでに未払配当金に計上している株主への配当金1,000円を、現金で支払った。",
         choices: [
           "借方：現金 1,000円／貸方：未払配当金 1,000円",
           "借方：未払配当金 1,000円／貸方：現金 1,000円",
           "借方：支払利息 1,000円／貸方：現金 1,000円",
           "借方：現金 1,000円／貸方：支払利息 1,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "配当の決定時に計上した未払配当金を借方で減らし、支払手段の現金を貸方で減らします。配当金の支払いは費用の発生ではありません。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n事務用品を現金で購入し、200円を支払った。",
         choices: [
           "借方：事務用品費 200円／貸方：現金 200円",
           "借方：現金 200円／貸方：事務用品費 200円",
           "借方：事務用品費 200円／貸方：買掛金 200円",
           "借方：現金 200円／貸方：買掛金 200円"
         ],
         correctAnswerIndex: 0,
         explanation: "事務用品を現金で購入した場合、事務用品費（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n当座預金口座に3,000円を預け入れた。",
         choices: [
           "借方：現金 3,000円／貸方：当座預金 3,000円",
           "借方：当座預金 3,000円／貸方：現金 3,000円",
           "借方：当座預金 3,000円／貸方：売掛金 3,000円",
           "借方：現金 3,000円／貸方：売掛金 3,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "当座預金口座に現金を預け入れた場合、当座預金（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "簿記の目的として正しいものを選びなさい。",
         choices: [
           "会社の規模を大きくするため",
           "会社の収益性や財務状況を把握するため",
           "会社の従業員数を増やすため",
           "会社の商品在庫を減らすため"
         ],
         correctAnswerIndex: 1,
         explanation: "簿記の目的は、会社の収益性や財務状況を正確に把握し、経営判断を行うためです。"
             ),
             QuizQuestion(
         question: "貸借対照表に関する記述で正しいものを選びなさい。",
         choices: [
           "貸借対照表は会社の利益を示す表である",
           "貸借対照表は会社の収益と費用を示す表である",
           "貸借対照表は会社の資産、負債、純資産を示す表である",
           "貸借対照表は会社の現金の動きを示す表である"
         ],
         correctAnswerIndex: 2,
         explanation: "貸借対照表は、会社の特定時点における資産、負債、純資産を示す表です。"
             ),
             QuizQuestion(
         question: "損益計算書に関する記述で正しいものを選びなさい。",
         choices: [
           "損益計算書は会社の資産と負債を示す表である",
           "損益計算書は会社の収益と費用を示し、利益を計算する表である",
           "損益計算書は会社の現金の流れを示す表である",
           "損益計算書は会社の純資産の変動を示す表である"
         ],
         correctAnswerIndex: 1,
         explanation: "損益計算書は、一定期間における会社の収益と費用を示し、その差額から利益を計算する表です。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n現金での売上500円があった。",
         choices: [
           "借方：現金 500円／貸方：売上 500円",
           "借方：売上 500円／貸方：現金 500円",
           "借方：現金 500円／貸方：買掛金 500円",
           "借方：売上 500円／貸方：買掛金 500円"
         ],
         correctAnswerIndex: 0,
         explanation: "現金での売上があった場合、現金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n得意先に商品を1,200円で掛け（後払い）で販売した。",
         choices: [
           "借方：売上 1,200円／貸方：売掛金 1,200円",
           "借方：売掛金 1,200円／貸方：売上 1,200円",
           "借方：現金 1,200円／貸方：売上 1,200円",
           "借方：売上 1,200円／貸方：現金 1,200円"
         ],
         correctAnswerIndex: 1,
         explanation: "得意先に商品を掛け（後払い）で販売した場合、売掛金（借方）と売上（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n従業員の給料として現金2,000円を支払った。",
         choices: [
           "借方：現金 2,000円／貸方：給料 2,000円",
           "借方：給料 2,000円／貸方：現金 2,000円",
           "借方：給料 2,000円／貸方：買掛金 2,000円",
           "借方：現金 2,000円／貸方：買掛金 2,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "従業員の給料を現金で支払った場合、給料（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n新しい設備を現金3,000円で購入した。",
         choices: [
           "借方：現金 3,000円／貸方：設備 3,000円",
           "借方：設備 3,000円／貸方：現金 3,000円",
           "借方：設備 3,000円／貸方：買掛金 3,000円",
           "借方：買掛金 3,000円／貸方：現金 3,000円"
         ],
         correctAnswerIndex: 1,
         explanation: "新しい設備を現金で購入した場合、設備（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "簿記の基礎知識として、正しいものを選びなさい。",
         choices: [
           "簿記は企業の財務状況を記録・計算する技術である。",
           "簿記は商品管理の方法を学ぶ学問である。",
           "簿記は労務管理の技術である。",
           "簿記はマーケティング戦略を策定するための技術である。"
         ],
         correctAnswerIndex: 0,
         explanation: "簿記は、企業の財務状況を記録・計算し、財務諸表を作成する技術です。"
             ),
             QuizQuestion(
         question: "簿記の役割として最も適切なものを選びなさい。",
         choices: [
           "企業のマーケティング活動を記録する",
           "企業の財務状況や経営成績を明らかにする",
           "企業の従業員の労働時間を管理する",
           "企業の商品在庫を管理する"
         ],
         correctAnswerIndex: 1,
         explanation: "簿記は、企業の財務状況や経営成績を明らかにするために記録を行う技術です。"
             ),
             QuizQuestion(
         question: "簿記の基本的な帳簿でないものを選びなさい。",
         choices: [
           "総勘定元帳",
           "仕訳帳",
           "現金出納帳",
           "給与台帳"
         ],
         correctAnswerIndex: 3,
         explanation: "簿記の基本的な帳簿には総勘定元帳、仕訳帳、現金出納帳がありますが、給与台帳は含まれません。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n商品を1,000円で現金で購入した。",
         choices: [
           "借方：仕入 1,000円／貸方：現金 1,000円",
           "借方：現金 1,000円／貸方：売上 1,000円",
           "借方：仕入 1,000円／貸方：売掛金 1,000円",
           "借方：現金 1,000円／貸方：仕入 1,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "商品を現金で購入した場合、仕入（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n商品を500円で掛け（後払い）で購入した。",
         choices: [
           "借方：仕入 500円／貸方：現金 500円",
           "借方：仕入 500円／貸方：買掛金 500円",
           "借方：現金 500円／貸方：買掛金 500円",
           "借方：仕入 500円／貸方：売掛金 500円"
         ],
         correctAnswerIndex: 1,
         explanation: "商品を掛け（後払い）で購入した場合、仕入（借方）と買掛金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n借入金を返済するために、現金1,000円を支払った。",
         choices: [
           "借方：借入金 1,000円／貸方：現金 1,000円",
           "借方：現金 1,000円／貸方：借入金 1,000円",
           "借方：借入金 1,000円／貸方：仕入 1,000円",
           "借方：現金 1,000円／貸方：仕入 1,000円"
         ],
         correctAnswerIndex: 0,
         explanation: "借入金を返済するために現金を支払った場合、借入金（借方）と現金（貸方）の仕訳になります。"
             ),
             QuizQuestion(
         question: "次の取引の仕訳を選びなさい：\n得意先からの売掛金1,500円を現金で回収した。",
         choices: [
           "借方：売掛金 1,500円／貸方：現金 1,500円",
           "借方：現金 1,500円／貸方：売掛金 1,500円",
           "借方：売掛金 1,500円／貸方：買掛金 1,500円",
           "借方：現金 1,500円／貸方：買掛金 1,500円"
         ],
         correctAnswerIndex: 1,
         explanation: "売掛金を現金で回収した場合、現金（借方）と売掛金（貸方）の仕訳になります。"
     )

    ] + ReviewedBookkeeping2026Questions.grade3Journal + ChatGPTBookkeeping2026Questions.grade3Journal
        
    @State private var shuffledQuizList: [QuizQuestion]
    @State private var dailyQuizLoaded = false
    @State private var dailyQuizDayKey: String?
    @State private var dailyQuizUserId: String?
    @State private var dailyQuizQuestionCount = 0
    private var authManager = AuthManager.shared
    private var audioManager = AudioManager.shared

    init(
        isPresenting: Binding<Bool>,
        isInfiniteMode: Bool = false,
        questionLimit: Int? = nil,
        isInitialDiagnostic: Bool = false,
        isLearningTour: Bool = false,
        learningContext: LearningEntryContext? = nil
    ) {
        _isPresenting = isPresenting
        self.isInfiniteMode = isInfiniteMode
        self.isInitialDiagnostic = isInitialDiagnostic
        self.isLearningTour = isLearningTour
        self.learningContext = learningContext
        let shuffledQuestions = quizBeginnerList.shuffled()
        if isInitialDiagnostic {
            _shuffledQuizList = State(initialValue: InitialPracticeContent.questions)
        } else if isLearningTour {
            // 操作の案内では、身近な費用の支払いを仕訳する1問を出す。
            let tourQuestion = quizBeginnerList.first { $0.question == "次の取引の仕訳を選びなさい：\n交通費として現金1,200円を支払った。" }
            _shuffledQuizList = State(initialValue: tourQuestion.map { [$0] } ?? Array(quizBeginnerList.prefix(1)))
        } else if let questionLimit {
            _shuffledQuizList = State(initialValue: Array(shuffledQuestions.prefix(questionLimit)))
        } else {
            _shuffledQuizList = State(initialValue: shuffledQuestions)
        }
    }
    @StateObject var sharedInterstitial = Interstitial()
    var body: some View {
        Group {
            if learningContext?.activity == .quickQuiz && !dailyQuizLoaded {
                SlimeFullScreenLoadingView(message: "今日の3問を準備中")
            } else {
                quizContent
            }
        }
        .onAppear { prepareDailyQuizIfNeeded() }
    }

    private var quizContent: some View {
        QuizView(
            quizzes: shuffledQuizList,
            quizLevel: .itBasic,
            isInfiniteMode: isInfiniteMode,
            isInitialDiagnostic: isInitialDiagnostic,
            isLearningTour: isLearningTour,
            onAnswered: dailyQuizAnswerRecorder,
            learningContext: learningContext,
            authManager: authManager,
            audioManager: audioManager,
            isPresenting: $isPresenting,
            interstitial: sharedInterstitial
        )
    }

    private func prepareDailyQuizIfNeeded() {
        guard let context = learningContext, context.activity == .quickQuiz, !dailyQuizLoaded else { return }
        let userId = context.usesLocalGuest ? InitialLearningPlanStore.localGuestID : authManager.currentUserId
        guard let userId else {
            shuffledQuizList = []
            dailyQuizLoaded = true
            return
        }
        let questionsByKey = Dictionary(quizBeginnerList.map { ($0.dailyReviewKey, $0) }, uniquingKeysWith: { first, _ in first })
        let state = DailyQuickQuizStore.startOrResume(userId: userId, shuffledAvailableKeys: questionsByKey.keys.shuffled())
        dailyQuizDayKey = state.dayKey
        dailyQuizUserId = userId
        dailyQuizQuestionCount = state.questionKeys.count
        shuffledQuizList = DailyReviewStore.remainingKeys(state: state, availableKeys: Array(questionsByKey.keys)).compactMap { questionsByKey[$0] }
        dailyQuizLoaded = true
    }

    private var dailyQuizAnswerRecorder: ((QuizQuestion) -> Void)? {
        guard let context = learningContext, context.activity == .quickQuiz,
              let userId = dailyQuizUserId, let dayKey = dailyQuizDayKey else { return nil }
        return { question in
            guard context.usesLocalGuest || authManager.currentUserId == userId else { return }
            if DailyQuickQuizStore.recordAnswer(key: question.dailyReviewKey, userId: userId, expectedDayKey: dayKey) {
                GrowthAnalytics.logDailyLearningComplete(context: context, questionCount: dailyQuizQuestionCount)
            }
        }
    }
}

struct QuizITBasicList_Previews: PreviewProvider {
    static var previews: some View {
        QuizITBasicList(isPresenting: .constant(false))
    }
}
