//
//  GodGachaView.swift
//  boki
//
//  Stub retained after gacha revert (feature removed from bokiQuiz).
//

import SwiftUI

struct GodGachaView: View {
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        VStack(spacing: 16) {
            Text("このガチャは現在ご利用いただけません")
                .font(.headline)
            Button("戻る") { presentationMode.wrappedValue.dismiss() }
        }
        .padding()
    }
}
