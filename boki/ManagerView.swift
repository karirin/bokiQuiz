//
//  ManagerView.swift
//  it
//
//  Created by Apple on 2024/03/22.
//

import SwiftUI

struct ManagerView: View {
    @ObservedObject var audioManager : AudioManager
    @ObservedObject var authManager = AuthManager.shared
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedTab: Int = 0
    @State private var canSwipe: Bool = false
    @ObservedObject var viewModel: RankingViewModel
    @StateObject var reward = Reward()
    @State private var showAlert: Bool = false
    
    let list: [String] = ["４級", "３級", "２級", "１級"]
    
    var body: some View {
        NavigationView {
            VStack{
                TopTabView(list: list, selectedTab: $selectedTab)
                
                TabView(selection: $selectedTab,
                        content: {
                    ITManagerListView(isPresenting: .constant(false))
                        .tag(0)
                    InfoManagerListView(isPresenting: .constant(false))
                        .tag(1)
                    AppliedManagerListView(isPresenting: .constant(false))
                        .tag(2)
                    ITStoratagyManagerListView(isPresenting: .constant(false))
                        .tag(3)
                })
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                //                NavigationLink("", destination: ContentView().navigationBarBackButtonHidden(true), isActive: $isContentView)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .navigationBarBackButtonHidden(true)
        .navigationTitle("問題一覧")
        .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(leading: Button(action: {
                self.presentationMode.wrappedValue.dismiss()
                audioManager.playCancelSound()
            }) {
                Image(systemName: "chevron.left")
                    .foregroundColor(.gray)
                Text("戻る")
                    .foregroundColor(Color("fontGray"))
            })
            .onAppear{
//                    selectedTab=0
                print("selectedTab:\(selectedTab)")
            }
    }
}

#Preview {
//    ManagerView(audioManager: AudioManager(), viewModel: RankingViewModel())
    TopView()
}
