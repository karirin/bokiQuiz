//
//  HelpStoryModalView.swift
//  it
//
//  Created by Apple on 2024/12/07.
//

import SwiftUI

struct HelpStoryModalView: View {
    @ObservedObject var audioManager: AudioManager
    @ObservedObject var authManager = AuthManager.shared
    @Binding var isPresented: Bool
    @State var toggle = false
    @State private var text: String = ""
    @State private var showAlert = false

    var body: some View {
        StoryModalContainer(width: isSmallDevice() ? 338 : 372, onClose: closeModal) {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    StoryModalBadge(text: "ご意見を送る")

                    Text("ダンジョンモードをより遊びやすくするため、改善してほしい点や追加してほしい機能があれば気軽に教えてください。")
                        .font(.system(size: isSmallDevice() ? 16 : 17, weight: .semibold))
                        .foregroundColor(Color("fontGray"))
                        .multilineTextAlignment(.center)
                        .lineSpacing(5)

                    TextField(
                        "例）遊び方の説明をもう少し増やしてほしい",
                        text: $text,
                        axis: .vertical
                    )
                    .lineLimit(5...8)
                    .padding(16)
                    .frame(minHeight: 128, alignment: .topLeading)
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color.white)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(Color.gray.opacity(0.18), lineWidth: 1)
                    )

                    Toggle(isOn: $toggle) {
                        VStack(alignment: .leading, spacing: 3) {
                            Text("今後は表示しない")
                                .font(.system(size: 15, weight: .bold))
                            Text("お問い合わせ表示を閉じます")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color("fontGray").opacity(0.6))
                        }
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color.black.opacity(0.05))
                    )

                    Button(action: submitFeedback) {
                        Text("送信する")
                    }
                    .buttonStyle(StoryModalPrimaryButtonStyle())
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .opacity(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.55 : 1)

                    Button(action: closeModal) {
                        Text("閉じる")
                    }
                    .buttonStyle(StoryModalSecondaryButtonStyle())
                }
            }
            .frame(maxHeight: 440)
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("送信されました"),
                message: Text("お問い合わせありがとうございます！"),
                dismissButton: .default(Text("OK")) {
                    isPresented = false
                }
            )
        }
    }

    private func submitFeedback() {
        let shouldHideFutureModal = toggle
        if shouldHideFutureModal {
            authManager.updateUserStoryCsFlag(userId: authManager.currentUserId!, userCsFlag: 1) { _ in }
        }

        authManager.updateContact(userId: authManager.currentUserId!, newContact: text) { success in
            if success {
                showAlert = true
            } else {
                print("Failed to send contact.")
            }
        }
    }

    private func closeModal() {
        audioManager.playCancelSound()
        if toggle {
            authManager.updateUserStoryCsFlag(userId: authManager.currentUserId!, userCsFlag: 1) { _ in }
        }
        isPresented = false
    }

    private func isSmallDevice() -> Bool {
        UIScreen.main.bounds.width < 390
    }
}

#Preview {
    HelpStoryModalView(audioManager: AudioManager(), isPresented: .constant(true))
}
