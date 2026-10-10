//
//  HelpStoryModalView.swift
//  it
//
//  Created by Apple on 2024/12/07.
//

import SwiftUI

struct HelpStoryModalView: View {
    @ObservedObject var audioManager:AudioManager
    @ObservedObject var authManager = AuthManager.shared
    @Binding var isPresented: Bool
    
    var body: some View {
        HelpModalView(isPresented: $isPresented) {
            guard let userId = authManager.currentUserId else { return }
            authManager.updateUserStoryCsFlag(userId: userId, userCsFlag: 1) { _ in }
        }
    }
}

#Preview {
    HelpStoryModalView(audioManager: AudioManager(), isPresented: .constant(true))
}
