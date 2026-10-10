//
//  ModalView.swift
//  it
//
//  Created by hashimo ryoya on 2023/10/04.
//

import SwiftUI

struct RankModalView: View {
    @Binding var isSoundOn: Bool
    @Binding var isPresented: Bool
    @Binding var isPresenting: Bool
    @ObservedObject var audioManager:AudioManager
    @Binding var showHomeModal: Bool
    @Binding var tutorialNum: Int
    var pauseTimer: () -> Void
    var resumeTimer: () -> Void
    @Binding var userFlag: Int
    
    var body: some View {
        ModalView(
            isSoundOn: $isSoundOn,
            isPresented: $isPresented,
            isPresenting: $isPresenting,
            audioManager: audioManager,
            showHomeModal: $showHomeModal,
            tutorialNum: $tutorialNum,
            pauseTimer: pauseTimer,
            resumeTimer: resumeTimer,
            userFlag: $userFlag,
            helpTutorialStep: 3,
            resumeButtonTitle: "ダンジョンに戻る"
        )
    }
}

//struct ModalView1_Previews: PreviewProvider {
//    @State static private var isPresenting = true
//    static var previews: some View {
//        ModalView(isSoundOn: .constant(true), isPresented: .constant(true), isPresenting: $isPresenting, audioManager: AudioManager.shared)
////ModalView()
//    }
//}
