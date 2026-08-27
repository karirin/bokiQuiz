//
//  StoryMonsterModalView.swift
//  it
//
//  Created by Apple on 2024/11/30.
//

import SwiftUI

enum StoryModalPalette {
    static let primary = [
        Color(red: 0.25, green: 0.55, blue: 0.98),
        Color(red: 0.29, green: 0.81, blue: 0.82)
    ]
    static let accent = [
        Color(red: 1.00, green: 0.69, blue: 0.28),
        Color(red: 0.97, green: 0.40, blue: 0.32)
    ]
}

struct StoryModalContainer<Content: View>: View {
    let width: CGFloat
    let onClose: () -> Void
    let content: Content

    init(width: CGFloat = 348, onClose: @escaping () -> Void, @ViewBuilder content: () -> Content) {
        self.width = width
        self.onClose = onClose
        self.content = content()
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.48)
                .ignoresSafeArea()
                .onTapGesture(perform: onClose)

            VStack(spacing: 18) {
                content
            }
            .padding(.horizontal, 22)
            .padding(.vertical, 24)
            .frame(maxWidth: width)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.white, Color("Color2")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(Color.white.opacity(0.92), lineWidth: 1.5)
            )
            .shadow(color: .black.opacity(0.22), radius: 22, x: 0, y: 12)
            .overlay(alignment: .topTrailing) {
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .frame(width: 42, height: 42)
                        .foregroundColor(.gray)
                        .background(Circle().fill(Color.white))
                        .shadow(color: .black.opacity(0.12), radius: 6, x: 0, y: 4)
                }
                .offset(x: 10, y: -10)
            }
            .padding(.horizontal, 24)
        }
    }
}

struct StoryModalBadge: View {
    let text: String
    var colors: [Color] = StoryModalPalette.primary

    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .black, design: .rounded))
            .tracking(1.2)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: colors,
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            )
    }
}

struct StoryModalStatTile: View {
    let imageName: String
    let label: String
    let value: String
    let tint: Color

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                Text(label)
                    .font(.system(size: 13, weight: .bold))
            }
            .foregroundColor(tint)

            Text(value)
                .font(.system(size: 24, weight: .black, design: .rounded))
                .foregroundColor(Color("fontGray"))
                .monospacedDigit()
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(tint.opacity(0.12))
        )
    }
}

struct StoryModalNoteBox: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 14, weight: .semibold))
            .foregroundColor(Color("fontGray").opacity(0.9))
            .multilineTextAlignment(.center)
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.black.opacity(0.05))
            )
    }
}

struct StoryModalPrimaryButtonStyle: ButtonStyle {
    var colors: [Color] = StoryModalPalette.primary

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .bold))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .background(
                LinearGradient(
                    colors: colors,
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .shadow(color: colors.last?.opacity(0.28) ?? .clear, radius: 12, x: 0, y: 8)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
    }
}

struct StoryModalSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 17, weight: .bold))
            .foregroundColor(Color("fontGray"))
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.black.opacity(0.05))
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
    }
}

struct StoryMonsterModalView: View {
    @Binding var monster: Int
    @Binding var isPresented: Bool
    @Binding var showQuizList: Bool
    @State private var isMovingUp = false
    @State private var monsterName: String = ""
    @State private var monsterHP: Int = 100
    @State private var monsterAttack: Int = 10
    @State private var quizTitle: String = ""
    @ObservedObject var audioManager: AudioManager
    @ObservedObject var viewModel: PositionViewModel

    let monsters: [Int: Monster] = [
        1: Monster(name: "モンスター1", playerExperience: 30, playerMoney: 30, monsterHP: 160, monsterUnderHP: 160, monsterAttack: 30),
        2: Monster(name: "モンスター2", playerExperience: 20, playerMoney: 20, monsterHP: 100, monsterUnderHP: 100, monsterAttack: 10),
        3: Monster(name: "モンスター3", playerExperience: 15, playerMoney: 15, monsterHP: 120, monsterUnderHP: 120, monsterAttack: 15),
        4: Monster(name: "モンスター4", playerExperience: 25, playerMoney: 25, monsterHP: 110, monsterUnderHP: 110, monsterAttack: 12),
        5: Monster(name: "モンスター5", playerExperience: 22, playerMoney: 22, monsterHP: 115, monsterUnderHP: 115, monsterAttack: 14),
        6: Monster(name: "モンスター6", playerExperience: 28, playerMoney: 28, monsterHP: 125, monsterUnderHP: 125, monsterAttack: 18),
        7: Monster(name: "モンスター7", playerExperience: 35, playerMoney: 35, monsterHP: 150, monsterUnderHP: 150, monsterAttack: 25),
        8: Monster(name: "モンスター8", playerExperience: 18, playerMoney: 18, monsterHP: 95, monsterUnderHP: 95, monsterAttack: 9),
        9: Monster(name: "モンスター9", playerExperience: 40, playerMoney: 40, monsterHP: 160, monsterUnderHP: 160, monsterAttack: 28),
        10: Monster(name: "モンスター10", playerExperience: 45, playerMoney: 45, monsterHP: 170, monsterUnderHP: 170, monsterAttack: 30),
        11: Monster(name: "モンスター11", playerExperience: 50, playerMoney: 50, monsterHP: 180, monsterUnderHP: 180, monsterAttack: 32),
        12: Monster(name: "モンスター12", playerExperience: 55, playerMoney: 55, monsterHP: 190, monsterUnderHP: 190, monsterAttack: 35),
        13: Monster(name: "モンスター13", playerExperience: 60, playerMoney: 60, monsterHP: 200, monsterUnderHP: 200, monsterAttack: 38),
        14: Monster(name: "モンスター14", playerExperience: 65, playerMoney: 65, monsterHP: 210, monsterUnderHP: 210, monsterAttack: 40),
        15: Monster(name: "ボス15", playerExperience: 500, playerMoney: 1000, monsterHP: 3000, monsterUnderHP: 3000, monsterAttack: 500),
        16: Monster(name: "ボス16", playerExperience: 300, playerMoney: 300, monsterHP: 3000, monsterUnderHP: 3000, monsterAttack: 300),
        17: Monster(name: "モンスター17", playerExperience: 80, playerMoney: 80, monsterHP: 240, monsterUnderHP: 240, monsterAttack: 48),
        18: Monster(name: "モンスター18", playerExperience: 85, playerMoney: 85, monsterHP: 250, monsterUnderHP: 250, monsterAttack: 50),
        19: Monster(name: "モンスター19", playerExperience: 90, playerMoney: 90, monsterHP: 260, monsterUnderHP: 260, monsterAttack: 52),
        20: Monster(name: "モンスター20", playerExperience: 95, playerMoney: 95, monsterHP: 270, monsterUnderHP: 270, monsterAttack: 55),
        21: Monster(name: "モンスター21", playerExperience: 100, playerMoney: 100, monsterHP: 280, monsterUnderHP: 280, monsterAttack: 58),
        22: Monster(name: "モンスター22", playerExperience: 105, playerMoney: 105, monsterHP: 290, monsterUnderHP: 290, monsterAttack: 60),
        23: Monster(name: "モンスター23", playerExperience: 110, playerMoney: 110, monsterHP: 300, monsterUnderHP: 300, monsterAttack: 62),
        24: Monster(name: "モンスター24", playerExperience: 115, playerMoney: 115, monsterHP: 310, monsterUnderHP: 310, monsterAttack: 65),
        25: Monster(name: "モンスター25", playerExperience: 120, playerMoney: 120, monsterHP: 320, monsterUnderHP: 320, monsterAttack: 68),
        26: Monster(name: "モンスター26", playerExperience: 125, playerMoney: 125, monsterHP: 330, monsterUnderHP: 330, monsterAttack: 70),
        27: Monster(name: "モンスター27", playerExperience: 130, playerMoney: 130, monsterHP: 340, monsterUnderHP: 340, monsterAttack: 72),
        28: Monster(name: "モンスター28", playerExperience: 135, playerMoney: 135, monsterHP: 350, monsterUnderHP: 350, monsterAttack: 75),
        29: Monster(name: "モンスター29", playerExperience: 140, playerMoney: 140, monsterHP: 360, monsterUnderHP: 360, monsterAttack: 78),
        30: Monster(name: "モンスター30", playerExperience: 145, playerMoney: 145, monsterHP: 370, monsterUnderHP: 370, monsterAttack: 80),
        31: Monster(name: "モンスター31", playerExperience: 150, playerMoney: 150, monsterHP: 380, monsterUnderHP: 380, monsterAttack: 82),
        32: Monster(name: "モンスター32", playerExperience: 155, playerMoney: 155, monsterHP: 390, monsterUnderHP: 390, monsterAttack: 85),
        33: Monster(name: "モンスター33", playerExperience: 160, playerMoney: 160, monsterHP: 400, monsterUnderHP: 400, monsterAttack: 88),
        34: Monster(name: "モンスター34", playerExperience: 170, playerMoney: 165, monsterHP: 420, monsterUnderHP: 420, monsterAttack: 92),
        35: Monster(name: "ボス35", playerExperience: 1000, playerMoney: 1000, monsterHP: 5000, monsterUnderHP: 5000, monsterAttack: 500),
        36: Monster(name: "モンスター36", playerExperience: 190, playerMoney: 185, monsterHP: 460, monsterUnderHP: 460, monsterAttack: 100),
        37: Monster(name: "モンスター37", playerExperience: 200, playerMoney: 190, monsterHP: 480, monsterUnderHP: 480, monsterAttack: 105),
        38: Monster(name: "モンスター38", playerExperience: 200, playerMoney: 200, monsterHP: 500, monsterUnderHP: 500, monsterAttack: 110),
        39: Monster(name: "モンスター39", playerExperience: 210, playerMoney: 210, monsterHP: 510, monsterUnderHP: 510, monsterAttack: 120),
        40: Monster(name: "モンスター40", playerExperience: 220, playerMoney: 220, monsterHP: 520, monsterUnderHP: 520, monsterAttack: 130),
        41: Monster(name: "モンスター41", playerExperience: 230, playerMoney: 230, monsterHP: 530, monsterUnderHP: 530, monsterAttack: 150),
        42: Monster(name: "モンスター42", playerExperience: 240, playerMoney: 240, monsterHP: 550, monsterUnderHP: 550, monsterAttack: 170),
        43: Monster(name: "モンスター43", playerExperience: 250, playerMoney: 250, monsterHP: 570, monsterUnderHP: 570, monsterAttack: 190),
        44: Monster(name: "モンスター44", playerExperience: 260, playerMoney: 270, monsterHP: 600, monsterUnderHP: 600, monsterAttack: 210),
        45: Monster(name: "モンスター45", playerExperience: 280, playerMoney: 280, monsterHP: 630, monsterUnderHP: 630, monsterAttack: 230),
        46: Monster(name: "モンスター46", playerExperience: 310, playerMoney: 310, monsterHP: 660, monsterUnderHP: 660, monsterAttack: 250),
        47: Monster(name: "モンスター47", playerExperience: 340, playerMoney: 340, monsterHP: 690, monsterUnderHP: 690, monsterAttack: 270),
        48: Monster(name: "モンスター48", playerExperience: 370, playerMoney: 370, monsterHP: 720, monsterUnderHP: 720, monsterAttack: 290),
        49: Monster(name: "モンスター49", playerExperience: 400, playerMoney: 400, monsterHP: 750, monsterUnderHP: 550, monsterAttack: 310),
        50: Monster(name: "モンスター50", playerExperience: 430, playerMoney: 430, monsterHP: 800, monsterUnderHP: 800, monsterAttack: 350),
        51: Monster(name: "モンスター51", playerExperience: 460, playerMoney: 460, monsterHP: 850, monsterUnderHP: 850, monsterAttack: 400),
        52: Monster(name: "モンスター52", playerExperience: 500, playerMoney: 500, monsterHP: 900, monsterUnderHP: 900, monsterAttack: 500),
    ]

    var body: some View {
        StoryModalContainer(width: isSmallDevice() ? 332 : 360, onClose: closeModal) {
            StoryModalBadge(text: "モンスター出現", colors: StoryModalPalette.accent)

            ZStack {
                Circle()
                    .fill(Color.orange.opacity(0.14))
                    .frame(width: 194, height: 194)
                Circle()
                    .fill(Color.white.opacity(0.92))
                    .frame(width: 154, height: 154)

                Image(monsterName)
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
                Text(monsterName)
                    .font(.system(size: 26, weight: .black))
                    .foregroundColor(Color("fontGray"))
                    .multilineTextAlignment(.center)

                Text("出題カテゴリ")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(Color("fontGray").opacity(0.6))

                Text(quizTitle)
                    .font(.system(size: isSmallDevice() ? 22 : 24, weight: .black))
                    .foregroundColor(Color("fontGray"))
                    .multilineTextAlignment(.center)
            }

            HStack(spacing: 12) {
                StoryModalStatTile(
                    imageName: "HPマーク",
                    label: "HP",
                    value: "\(monsterHP)",
                    tint: Color(red: 0.96, green: 0.43, blue: 0.53)
                )
                StoryModalStatTile(
                    imageName: "攻撃マーク",
                    label: "ATK",
                    value: "\(monsterAttack)",
                    tint: Color(red: 0.99, green: 0.68, blue: 0.28)
                )
            }

            Button(action: {
                isPresented = false
                showQuizList = true
                audioManager.playKetteiSound()
            }) {
                Text("たたかう")
            }
            .buttonStyle(StoryModalPrimaryButtonStyle(colors: StoryModalPalette.accent))
        }
        .onAppear {
            setMonsterParameters(monster: monster)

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

    private func setMonsterParameters(monster: Int) {
        if let monster = monsters[monster] {
            monsterName = monster.name
            monsterHP = monster.monsterHP
            monsterAttack = monster.monsterAttack
        } else {
            print("未知のモンスター")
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

#Preview {
    StoryMonsterModalView(monster: .constant(1), isPresented: .constant(true), showQuizList: .constant(false), audioManager: AudioManager(), viewModel: PositionViewModel.shared)
}
