//
//  StoryMonsterModalView.swift
//  it
//
//  Created by Apple on 2024/11/30.
//

import SwiftUI

struct StoryMonsterModalView: View {
    @ObservedObject var authManager = AuthManager.shared
    @Binding var monster: Int
    @Binding var isPresented: Bool
    @Binding var showQuizList: Bool
    @State private var quizTitle: String = ""
    @ObservedObject var audioManager: AudioManager
    @ObservedObject var viewModel: PositionViewModel

    private var artwork: String {
        let regular = "モンスター\(monster)"
        return monsters[regular] == nil ? "ボス\(monster)" : regular
    }

    private var preview: MonsterLevelStats? {
        let avatar = authManager.avatars.first { $0.usedFlag == 1 }
        let difficulty = MonsterDifficulty(userLevel: authManager.level, companionLevel: avatar?.parityOtomoProgress.level ?? 1,
            companionAttack: avatar?.attack ?? 0, companionHP: avatar?.health ?? 0)
        return monsters[artwork]?.scaled(by: difficulty)
    }

    var body: some View {
        let stats = preview
        let name = MonsterNames.name(for: artwork)
        DungeonEncounterPanel(imageName: artwork, title: stats?.title(name) ?? name,
                              accent: Color(hex: "e85c40"), actionTitle: "たたかう",
                              actionSymbol: "bolt.fill", onAction: {
            guard isPresented, let stats else { return }
            viewModel.monsterName = artwork
            viewModel.acceptedMonster = (authManager.currentUserId, artwork, stats)
            isPresented = false
            DispatchQueue.main.async { showQuizList = true }
            audioManager.playKetteiSound()
        }, onClose: {
            guard isPresented else { return }
            isPresented = false
            audioManager.playCancelSound()
        }) {
            if let stats {
                HStack(spacing: 12) {
                    DungeonStatBadge(title: "HP", symbol: "heart.fill", value: stats.hp, color: .green)
                    DungeonStatBadge(title: "攻撃", symbol: "bolt.fill", value: stats.attack, color: .orange)
                }
                Text("基本報酬").font(.caption).foregroundStyle(.white.opacity(0.7))
                HStack(spacing: 12) {
                    DungeonStatBadge(title: "経験値", symbol: "star.fill", value: stats.experience, color: .cyan)
                    DungeonStatBadge(title: "コイン", symbol: "circle.fill", value: stats.coins, color: .yellow)
                }
            }
            VStack(spacing: 6) {
                Text("出題カテゴリ").font(.caption).foregroundStyle(.secondary)
                Text(quizTitle).font(.headline)
            }
            .frame(maxWidth: .infinity).padding(12)
            .background(Color.orange.opacity(0.07), in: RoundedRectangle(cornerRadius: 14))
        }
        .onAppear {
            switch viewModel.userPosition {
            case 1...20: quizTitle = "簿記の基礎"
            case 101...150: quizTitle = "簿記2級"
            default: quizTitle = "簿記3級"
            }
        }
    }
}

#Preview {
    StoryMonsterModalView(monster: .constant(1), isPresented: .constant(true), showQuizList: .constant(false), audioManager: AudioManager(), viewModel: PositionViewModel.shared)
}
