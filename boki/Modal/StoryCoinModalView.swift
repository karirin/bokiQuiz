//
//  StoryCoinModalView.swift
//  it
//
//  Created by Apple on 2024/11/17.
//

import SwiftUI

struct Treasure: Codable {
    let coinImage: String
    let coinTitle: String
    let reward: Int
}

struct StoryCoinModalView: View {
    @ObservedObject var authManager = AuthManager.shared
    @ObservedObject var audioManager = AudioManager.shared
    let coin: Int
    @Binding var isPresented: Bool
    @State var toggle = false
    @State private var text: String = ""
    @State private var coinImage: String = ""
    @State private var coinTitle: String = ""
    @State private var isMovingUp = false
    @State private var hasGrantedTreasure = false
    
    static let treasures: [Int: Treasure] = [
        1: Treasure(coinImage: "コイン1", coinTitle: "100コインゲット！！", reward: 100),
        2: Treasure(coinImage: "コイン1", coinTitle: "100コインゲット！！", reward: 100),
        3: Treasure(coinImage: "コイン1", coinTitle: "100コインゲット！！", reward: 100),
        4: Treasure(coinImage: "コイン3", coinTitle: "300コインゲット！！", reward: 300),
        5: Treasure(coinImage: "コイン2", coinTitle: "200コインゲット！！", reward: 200),
        6: Treasure(coinImage: "コイン3", coinTitle: "300コインゲット！！", reward: 300),
        7: Treasure(coinImage: "コイン2", coinTitle: "200コインゲット！！", reward: 200),
        8: Treasure(coinImage: "コイン5", coinTitle: "500コインゲット！！", reward: 500),
        9: Treasure(coinImage: "コイン4", coinTitle: "400コインゲット！！", reward: 400),
        10: Treasure(coinImage: "コイン4", coinTitle: "400コインゲット！！", reward: 400),
        11: Treasure(coinImage: "コイン4", coinTitle: "400コインゲット！！", reward: 400),
        12: Treasure(coinImage: "コイン4", coinTitle: "400コインゲット！！", reward: 400),
        13: Treasure(coinImage: "コイン7", coinTitle: "800コインゲット！！", reward: 800),
        14: Treasure(coinImage: "コイン6", coinTitle: "600コインゲット！！", reward: 600),
        15: Treasure(coinImage: "コイン6", coinTitle: "600コインゲット！！", reward: 600),
        16: Treasure(coinImage: "宝箱16", coinTitle: "1000コインゲット！！", reward: 1000),
        17: Treasure(coinImage: "宝箱17", coinTitle: "1000コインゲット！！", reward: 1000),
        18: Treasure(coinImage: "宝箱18", coinTitle: "1000コインゲット！！", reward: 1000),
        19: Treasure(coinImage: "宝箱19", coinTitle: "1000コインゲット！！", reward: 1000),
        20: Treasure(coinImage: "宝箱20", coinTitle: "1000コインゲット！！", reward: 1000),
        21: Treasure(coinImage: "宝箱21", coinTitle: "1000コインゲット！！", reward: 1000),
        22: Treasure(coinImage: "宝箱22", coinTitle: "1000コインゲット！！", reward: 1000),
        23: Treasure(coinImage: "宝箱23", coinTitle: "1200コインゲット！！", reward: 1200),
        24: Treasure(coinImage: "宝箱24", coinTitle: "1200コインゲット！！", reward: 1200),
        25: Treasure(coinImage: "宝箱25", coinTitle: "1200コインゲット！！", reward: 1200),
        26: Treasure(coinImage: "宝箱26", coinTitle: "1200コインゲット！！", reward: 1200),
        27: Treasure(coinImage: "宝箱27", coinTitle: "1200コインゲット！！", reward: 1200),
        28: Treasure(coinImage: "宝箱28", coinTitle: "1200コインゲット！！", reward: 1200),
        29: Treasure(coinImage: "宝箱29", coinTitle: "1500コインゲット！！", reward: 1500),
        30: Treasure(coinImage: "宝箱30", coinTitle: "2000コインゲット！！", reward: 2000),
    ]
    
    var body: some View {
        DungeonEncounterPanel(imageName: coinImage, title: "宝箱を発見！",
                              accent: Color(hex: "d99b22"), actionTitle: "ダンジョンに戻る",
                              actionSymbol: "arrow.right", onAction: close, onClose: close, celebratesReward: true) {
            Text(coinTitle).font(.title2.bold()).multilineTextAlignment(.center)
            if let treasure = Self.treasures[coin] {
                DungeonStatBadge(title: "獲得コイン", symbol: "circle.fill",
                                 value: treasure.reward, color: Color(hex: "b78015"))
            }
        }
        .onAppear { setTreasureParameters(coin: coin) }
    }

    private func close() {
        isPresented = false
        audioManager.playCancelSound()
    }
        @discardableResult
    static func prepareTreasure(coin: Int, position: Int) -> Bool {
        guard let treasure = treasures[coin] else { return false }
        return QuestDungeonOperations.shared.enqueue(id: "treasure-" + String(position), coins: treasure.reward,
            expectedPosition: position - 1, staminaCost: 10)
    }

private func setTreasureParameters(coin: Int) {
        if let treasure = Self.treasures[coin] {
            coinImage = treasure.coinImage
            coinTitle = treasure.coinTitle
        }
    }
        }

#Preview {
    StoryCoinModalView(coin: 23, isPresented: .constant(true))
}
