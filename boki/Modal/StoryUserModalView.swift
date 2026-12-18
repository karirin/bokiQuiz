//
//  StoryMonsterModalView.swift
//  it
//
//  Created by Apple on 2024/11/30.
//

import SwiftUI

struct StoryUserModalView: View {
    @ObservedObject var authManager = AuthManager.shared
    @ObservedObject var viewModel: PositionViewModel
//    @Binding var monster: Int
    @Binding var isPresented: Bool
    @Binding var showQuizList: Bool
    @State var toggle = false
    @State private var text: String = ""
    @State private var coinImage: String = ""
    @State private var coinTitle: String = ""
    @State private var isMovingUp = false
    @State private var monsterName: String = ""
    @State private var monsterHP: Int = 100
    @State private var monsterAttack: Int = 10
    @State private var quizTitle: String = ""
    @State private var slideOut = false
    @ObservedObject var audioManager: AudioManager
    var user: User

    private var activeAvatar: [String: Any]? {
        user.avatars.first { ($0["usedFlag"] as? Int) == 1 }
    }

    var body: some View {
        DungeonEncounterPanel(imageName: activeAvatar?["name"] as? String ?? "defaultIcon",
                              title: user.userName, accent: Color(hex: "5579dd"),
                              actionTitle: "対戦する", actionSymbol: "person.2.fill", onAction: {
            guard isPresented else { return }
            isPresented = false
            DispatchQueue.main.async { showQuizList = true }
            audioManager.playKetteiSound()
        }, onClose: {
            guard isPresented else { return }
            isPresented = false
            audioManager.playCancelSound()
        }) {
            HStack(spacing: 12) {
                DungeonStatBadge(title: "HP", symbol: "heart.fill",
                    value: user.userHp + (activeAvatar?["health"] as? Int ?? 0), color: .green)
                DungeonStatBadge(title: "攻撃", symbol: "bolt.fill",
                    value: user.userAttack + (activeAvatar?["attack"] as? Int ?? 0), color: .orange)
            }
            Text("勝てばスタミナを消費せずに1コマ進めます。負けた場合はスタミナを消費し、コマは進みません。")
                .font(.subheadline).fixedSize(horizontal: false, vertical: true)
                .padding(12).background(Color.blue.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
        }
    }

    func isSmallDevice() -> Bool {
        return UIScreen.main.bounds.width < 390
    }
}

struct StoryView_Previews: PreviewProvider {
    static var previews: some View {
        let selectedUser = User(
            id: "1",
            userName: "SampleUser",
            level: 1,
            experience: 100,
            avatars: [
                [
                    "name": "ネッキー",
                    "attack": 10,
                    "health": 20,
                    "usedFlag": 1,
                    "count": 1
                ]
            ], // [[String: Any]] 型
            userMoney: 1000,
            userHp: 100,
            userAttack: 20,
            userFlag: 0,
            adminFlag: 0,
            rankMatchPoint: 100,
            rank: 1
        )
        
        StoryUserModalView(
            viewModel: PositionViewModel.shared, isPresented: .constant(true),
            showQuizList: .constant(false),
            audioManager: AudioManager(),
            user: selectedUser
        )
    }
}
