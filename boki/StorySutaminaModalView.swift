//
//  StorySutaminaModalView.swift
//  it
//
//  Created by Apple on 2024/12/01.
//

import SwiftUI

struct StorySutaminaModalView: View {
    @StateObject var reward = Reward()
    @State private var showAlert: Bool = false
    @Binding var isPresented: Bool
    @ObservedObject var audioManager = AudioManager()

    var body: some View {
        StoryModalContainer(width: isSmallDevice() ? 330 : 356, onClose: closeModal) {
            StoryModalBadge(text: "スタミナ不足")

            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.10))
                    .frame(width: 170, height: 170)

                Image(systemName: "bolt.heart.fill")
                    .font(.system(size: 74, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: StoryModalPalette.primary,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }

            VStack(spacing: 8) {
                Text("スタミナがありません")
                    .font(.system(size: isSmallDevice() ? 24 : 28, weight: .black))
                    .foregroundColor(Color("fontGray"))

                Text("1分ごとに1スタミナ回復します")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color("fontGray").opacity(0.68))
            }

            StoryModalNoteBox(text: "広告を見ると30スタミナをすぐ回復できます")

            Button(action: {
                reward.ShowSutaminaReward()
            }) {
                Group {
                    if reward.rewardLoaded {
                        HStack(spacing: 10) {
                            Image(systemName: "play.rectangle.fill")
                                .font(.system(size: 20, weight: .bold))
                            Text("広告を見て回復")
                        }
                    } else {
                        HStack(spacing: 12) {
                            ProgressView()
                                .tint(.white)
                            Text("広告を準備中")
                        }
                    }
                }
            }
            .buttonStyle(StoryModalPrimaryButtonStyle())
            .disabled(!reward.rewardLoaded)
            .opacity(reward.rewardLoaded ? 1 : 0.72)
            .onChange(of: reward.rewardEarned) { rewardEarned in
                showAlert = rewardEarned
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("報酬獲得！"),
                    message: Text("30スタミナが回復しました"),
                    dismissButton: .default(Text("OK"), action: {
                        showAlert = false
                        isPresented = false
                        reward.rewardEarned = false
                    })
                )
            }

            Button(action: closeModal) {
                Text("閉じる")
            }
            .buttonStyle(StoryModalSecondaryButtonStyle())
        }
        .onAppear {
            reward.LoadStoryReward()
        }
    }

    private func closeModal() {
        isPresented = false
        audioManager.playCancelSound()
    }

    private func isSmallDevice() -> Bool {
        UIScreen.main.bounds.width < 390
    }
}

#Preview {
    StorySutaminaModalView(isPresented: .constant(true))
}
