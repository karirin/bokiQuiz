//
//  InventoryTypes.swift
//  boki
//

import SwiftUI

enum InventoryItemType: String, Codable, CaseIterable {
    case normalGachaTicket
    case rareGachaTicket
    case mekaGachaTicket
    case godGachaTicket
    case staminaPotion
    case boostTicket

    var displayName: String {
        switch self {
        case .normalGachaTicket: return "レギュラーガチャチケット"
        case .rareGachaTicket:   return "幸福ガチャチケット"
        case .mekaGachaTicket:   return "メカガチャチケット"
        case .godGachaTicket:    return "神ガチャチケット"
        case .staminaPotion:     return "スタミナ回復薬"
        case .boostTicket:       return "ブースト薬"
        }
    }

    var shortName: String {
        switch self {
        case .normalGachaTicket: return "レギュラー"
        case .rareGachaTicket:   return "幸福"
        case .mekaGachaTicket:   return "メカ"
        case .godGachaTicket:    return "神"
        case .staminaPotion:     return "回復薬"
        case .boostTicket:       return "ブースト薬"
        }
    }

    var assetImageName: String {
        switch self {
        case .normalGachaTicket: return "レギュラーガチャチケット"
        case .rareGachaTicket:   return "幸福ガチャチケット"
        case .mekaGachaTicket:   return "メカガチャチケット"
        case .godGachaTicket:    return "神ガチャチケット"
        case .staminaPotion:     return "スタミナ回復薬"
        case .boostTicket:       return "ブースト薬"
        }
    }

    var accentColor: Color {
        switch self {
        case .normalGachaTicket: return Color(red: 1.0, green: 0.72, blue: 0.24)
        case .rareGachaTicket:   return Color(red: 1.0, green: 0.42, blue: 0.36)
        case .mekaGachaTicket:   return Color(red: 0.43, green: 0.49, blue: 0.92)
        case .godGachaTicket:    return Color(red: 1.0, green: 0.84, blue: 0.22)
        case .staminaPotion:     return Color(red: 0.24, green: 0.74, blue: 0.48)
        case .boostTicket:       return Color(red: 1.0, green: 0.45, blue: 0.24)
        }
    }

    var userFieldKey: String { rawValue }
}

struct InventoryReward: Codable, Hashable {
    let type: InventoryItemType
    let amount: Int
}

struct InventoryItemArtworkView: View {
    let type: InventoryItemType
    let width: CGFloat
    let height: CGFloat
    var cornerRadius: CGFloat = 12

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(type.accentColor.opacity(0.12))
            Image(type.assetImageName)
                .resizable()
                .scaledToFit()
                .padding(6)
        }
        .frame(width: width, height: height)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(type.accentColor.opacity(0.25), lineWidth: 1)
        )
    }
}
