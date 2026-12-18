//
//  TutorialStoryModalView.swift
//  it
//
//  Created by Apple on 2024/12/07.
//

import SwiftUI

struct StoryTutorialStep {
    let title: String
    let body: String
    let iconName: String
    let colors: [Color]
}

struct TutorialStoryModalView: View {
    @Binding var isPresented: Bool
    @Binding var isTutorialStart: Bool
    @State private var currentStep = 0

    private let steps: [StoryTutorialStep] = [
        StoryTutorialStep(
            title: "進む・戦う・報酬を得る",
            body: "ダンジョンでは次のマスを選び、モンスターやライバルのいる部屋でクイズを解いて進みます。",
            iconName: "figure.walk.motion",
            colors: [Color(hex: "2462a5"), Color(hex: "067f9c")]
        ),
        StoryTutorialStep(
            title: "次のマスを確かめる",
            body: "モンスターや宝箱をタップして内容を確認できます。ダンジョンは150階。少しずつ進めましょう。",
            iconName: "sparkles.rectangle.stack.fill",
            colors: [Color(hex: "7e4aa6"), Color(hex: "b53259")]
        ),
        StoryTutorialStep(
            title: "学習しながら冒険を続ける",
            body: "スタミナが足りない時は、簿記の3問復習や回復薬で学習を続けられます。",
            iconName: "book.fill",
            colors: [Color(hex: "187b68"), Color(hex: "185a9d")]
        )
    ]

    var body: some View {
        let step = steps[currentStep]

        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()
                .onTapGesture {
                    finishTutorial()
                }

            VStack(spacing: 18) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: step.colors,
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)

                    Image("電太くん")
                        .resizable().scaledToFit()
                        .frame(width: 120, height: 120)
                        .overlay(alignment: .bottomTrailing) {
                            Image(systemName: step.iconName)
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(step.colors.first ?? .black)
                                .frame(width: 38, height: 38)
                                .background(.white, in: Circle())
                        }
                        .accessibilityHidden(true)
                }

                Text(step.title)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                Text(step.body)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white.opacity(0.86))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)

                HStack(spacing: 8) {
                    ForEach(steps.indices, id: \.self) { index in
                        Capsule()
                            .fill(index == currentStep ? Color.white : Color.white.opacity(0.24))
                            .frame(width: index == currentStep ? 30 : 10, height: 10)
                    }
                }

                Button(action: {
                    if currentStep + 1 < steps.count {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.82)) {
                            currentStep += 1
                        }
                    } else {
                        finishTutorial()
                    }
                }) {
                    Text(currentStep + 1 == steps.count ? "ガイドを始める" : "次へ")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.white.opacity(0.14))
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
                .buttonStyle(.plain)
            }
            .padding(24)
            .frame(width: isSmallDevice() ? 330 : 360)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(
                        LinearGradient(
                            colors: [step.colors.first ?? .black, step.colors.last ?? .black],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(Color.white.opacity(0.18), lineWidth: 1)
                    )
            )
            .padding(24)
        }
    }

    private func finishTutorial() {
        generateHapticFeedback()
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
