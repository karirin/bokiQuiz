//
//  StoryMonsterModalView.swift
//  it
//
//  Created by Apple on 2024/11/30.
//

import SwiftUI

struct StoryUserModalView: View {
    @ObservedObject var viewModel: PositionViewModel
    @Binding var isPresented: Bool
    @Binding var showQuizList: Bool
    @State private var isMovingUp = false
    @State private var quizTitle: String = ""
    @ObservedObject var audioManager: AudioManager
    var user: User

    private var equippedAvatar: (name: String, attack: Int, health: Int)? {
        user.avatars.compactMap { avatarData in
            guard
                let name = avatarData["name"] as? String,
                let avatarAttack = avatarData["attack"] as? Int,
                let avatarHealth = avatarData["health"] as? Int,
                let usedFlag = avatarData["usedFlag"] as? Int,
                usedFlag == 1
            else {
                return nil
            }

            return (name, avatarAttack, avatarHealth)
        }.first
    }

    var body: some View {
        StoryModalContainer(width: isSmallDevice() ? 332 : 360, onClose: closeModal) {
            StoryModalBadge(text: "ライバル出現")

            if let avatar = equippedAvatar {
                ZStack {
                    Circle()
                        .fill(Color.blue.opacity(0.12))
                        .frame(width: 194, height: 194)
                    Circle()
                        .fill(Color.white.opacity(0.92))
                        .frame(width: 154, height: 154)

                    Image(avatar.name)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 182)
                        .offset(y: isMovingUp ? -6 : 6)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                                isMovingUp.toggle()
                            }
                        }
                }

                VStack(spacing: 6) {
                    Text(user.userName)
                        .font(.system(size: 26, weight: .black))
                        .foregroundColor(Color("fontGray"))
                        .multilineTextAlignment(.center)

                    Text("対戦カテゴリ")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color("fontGray").opacity(0.6))

                    Text(quizTitle)
                        .font(.system(size: isSmallDevice() ? 22 : 24, weight: .black))
                        .foregroundColor(Color("fontGray"))
                        .multilineTextAlignment(.center)
                }

                HStack(spacing: 12) {
                    StoryModalStatTile(
                        imageName: "攻撃マーク",
                        label: "ATK",
                        value: "\(user.userAttack + avatar.attack)",
                        tint: Color(red: 0.99, green: 0.68, blue: 0.28)
                    )
                    StoryModalStatTile(
                        imageName: "HPマーク",
                        label: "HP",
                        value: "\(user.userHp + avatar.health)",
                        tint: Color(red: 0.96, green: 0.43, blue: 0.53)
                    )
                }
            }

            StoryModalNoteBox(text: "勝てばスタミナ消費なしで1コマ進行\n負けるとスタミナ消費のみで進めません")

            Button(action: {
                isPresented = false
                showQuizList = true
                audioManager.playKetteiSound()
            }) {
                Text("対戦する")
            }
            .buttonStyle(StoryModalPrimaryButtonStyle())
        }
        .onAppear {
            switch viewModel.userPosition {
            case 1...20:
                quizTitle = "簿記4級"
            case 21...52:
                quizTitle = "簿記3級"
            case 53...101:
                quizTitle = "簿記2級"
            default:
                quizTitle = "簿記4級"
            }
        }
    }

    private func closeModal() {
        isPresented = false
        audioManager.playCancelSound()
    }

    func isSmallDevice() -> Bool {
        UIScreen.main.bounds.width < 390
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
            ],
            userMoney: 1000,
            userHp: 100,
            userAttack: 20,
            userFlag: 0,
            adminFlag: 0,
            rankMatchPoint: 100,
            rank: 1
        )

        StoryUserModalView(
            viewModel: PositionViewModel.shared,
            isPresented: .constant(true),
            showQuizList: .constant(false),
            audioManager: AudioManager(),
            user: selectedUser
        )
    }
}
