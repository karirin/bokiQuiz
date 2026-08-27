//
//  TutorialStoryModalView.swift
//  it
//
//  Created by Apple on 2024/12/07.
//

import SwiftUI

struct TutorialStoryModalView: View {
    @Binding var isPresented: Bool
    @Binding var isTutorialStart: Bool

    var body: some View {
        StoryModalContainer(width: isSmallDevice() ? 334 : 360, onClose: closeModal) {
            StoryModalBadge(text: "ダンジョンモード")

            Image("ダンジョンモード")
                .resizable()
                .scaledToFit()
                .frame(height: 155)

            Text("モンスターと戦いながらコマを進めて、お宝を集めたりボスを倒したりしながら楽しく学習できます。")
                .font(.system(size: isSmallDevice() ? 17 : 18, weight: .semibold))
                .foregroundColor(Color("fontGray"))
                .multilineTextAlignment(.center)
                .lineSpacing(6)

            Button(action: closeModal) {
                Text("始める")
            }
            .buttonStyle(StoryModalPrimaryButtonStyle())
        }
    }

    private func closeModal() {
        isPresented = false
        isTutorialStart = true
    }

    private func isSmallDevice() -> Bool {
        UIScreen.main.bounds.width < 390
    }
}

#Preview {
    TutorialStoryModalView(isPresented: .constant(true), isTutorialStart: .constant(false))
}
