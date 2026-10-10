//
//  AvatarListView.swift
//  it
//
//  Updated for modern design
//

import SwiftUI
import Firebase

struct AvatarListView: View {
    @State private var selectedItem: Avatar?
    @ObservedObject private var authManager = AuthManager.shared
    @Environment(\.presentationMode) private var presentationMode
    @ObservedObject private var audioManager = AudioManager.shared
    @State private var showingDetailSwitchAlert = false
    @State private var showingGridSwitchAlert = false
    @State private var switchingAvatar: Avatar?
    @Binding var isPresenting: Bool
    @Namespace private var heroAnimation
    @State private var selectedTab = 0

    private let columns = [
        GridItem(.adaptive(minimum: 85), spacing: 12)
    ]

    init(isPresenting: Binding<Bool>) {
        _isPresenting = isPresenting
    }

    var body: some View {
        GeometryReader { _ in
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color("Color2").opacity(0.8),
                        Color("Color").opacity(0.3)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 10) {
                    headerView
                    categoryTabs

                    if selectedTab == 0 {
                        if let selectedItem {
                            selectedAvatarDetailView(selected: selectedItem)
                                .transition(
                                    .asymmetric(
                                        insertion: .scale.combined(with: .opacity),
                                        removal: .opacity
                                    )
                                )
                        }

                        avatarGridView
                    } else {
                        InventoryView(showsNavigationTitle: false, showsOwnBackground: false)
                            .transition(.opacity)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(leading: backButton)
        .gesture(
            DragGesture()
                .onEnded { value in
                    if value.translation.width > 80 {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
        )
        .onReceive(authManager.$avatars) { newAvatars in
            if let updatedAvatar = newAvatars.first(where: { $0.usedFlag == 1 }) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    selectedItem = updatedAvatar
                }
            }
        }
        .onAppear {
            authManager.fetchAvatars {
                if let defaultAvatar = authManager.avatars.first(where: { $0.usedFlag == 1 }) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        selectedItem = defaultAvatar
                    }
                }
            }
        }
    }

    private var headerView: some View {
        HStack {
            Text(selectedTab == 0 ? "おとも一覧" : "持ち物")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color("fontGray"), Color("fontGray").opacity(0.7)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )

            Spacer()
        }
        .padding(.top, 10)
    }

    private var categoryTabs: some View {
        HStack(spacing: 0) {
            tabButton(title: "おとも", systemImage: "person.3.fill", index: 0)
            tabButton(title: "持ち物", systemImage: "shippingbox.fill", index: 1)
        }
        .padding(4)
        .background(Color.white.opacity(0.75))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func tabButton(title: String, systemImage: String, index: Int) -> some View {
        Button {
            generateHapticFeedback()
            audioManager.playSound()
            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                selectedTab = index
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                    .font(.system(size: 12, weight: .bold))
                Text(title)
                    .font(.system(size: 14, weight: .bold))
            }
            .foregroundColor(selectedTab == index ? .white : Color("fontGray"))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 11)
            .background {
                if selectedTab == index {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            LinearGradient(
                                colors: [Color.blue, Color.purple.opacity(0.85)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                }
            }
        }
        .buttonStyle(.plain)
    }

    private func selectedAvatarDetailView(selected: Avatar) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [Color.white, Color.white.opacity(0.9)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)

            VStack(spacing: 0) {
                HStack {
                    Text(selected.name)
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(Color("fontGray"))

                    Spacer()
                    statusBadge(selected: selected)
                }
                .padding(10)

                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [Color("Color").opacity(0.3), Color("Color").opacity(0.1)],
                                center: .center,
                                startRadius: 20,
                                endRadius: 80
                            )
                        )
                        .frame(width: 120, height: 120)

                    Image(selected.name)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 100, height: 100)
                        .matchedGeometryEffect(id: selected.name, in: heroAnimation)
                }

                HStack(spacing: 24) {
                    detailStatBar(
                        imageName: "ハートバー",
                        value: selected.health,
                        width: 120
                    )
                    detailStatBar(
                        imageName: "攻撃バー",
                        value: selected.attack,
                        width: 116
                    )
                    .padding(.top, 5)
                }
            }
            .padding(10)
        }
        .padding(.horizontal, 4)
        .frame(height: 230)
    }

    private func detailStatBar(imageName: String, value: Int, width: CGFloat) -> some View {
        ZStack {
            Image(imageName)
                .resizable()
                .frame(width: width, height: 40)
            Text("\(value)")
                .multilineTextAlignment(.leading)
                .font(.system(size: 26))
                .foregroundColor(Color("fontGray"))
                .padding(.leading, 65)
                .padding(.top, 15)
        }
    }

    @ViewBuilder
    private func statusBadge(selected: Avatar) -> some View {
        if selected.usedFlag == 1 {
            HStack(spacing: 4) {
                Image(systemName: "checkmark.circle.fill")
                Text("選択中")
                    .font(.caption.weight(.semibold))
            }
            .foregroundColor(.green)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.green.opacity(0.1))
            .cornerRadius(16)
        } else {
            Button {
                generateHapticFeedback()
                audioManager.playSound()
                switchingAvatar = selected
                showingDetailSwitchAlert = true
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "arrow.triangle.2.circlepath")
                    Text("切り替え")
                        .font(.caption.weight(.semibold))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    LinearGradient(
                        colors: [Color.blue, Color.blue.opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(16)
            }
            .buttonStyle(ScaleButtonStyle())
            .alert("おともを切り替えますか？", isPresented: $showingDetailSwitchAlert) {
                switchAlertButtons
            }
        }
    }

    private var avatarGridView: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(authManager.avatars, id: \.name) { avatar in
                    avatarGridItem(avatar: avatar)
                }
            }
            .padding(8)
        }
        .padding(.top, 12)
    }

    private func avatarGridItem(avatar: Avatar) -> some View {
        Button {
            generateHapticFeedback()
            audioManager.playSound()

            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                if selectedItem == avatar {
                    switchingAvatar = avatar
                    showingGridSwitchAlert = true
                } else {
                    selectedItem = avatar
                }
            }
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white)
                    .shadow(
                        color: selectedItem?.name == avatar.name
                            ? Color.blue.opacity(0.3)
                            : Color.black.opacity(0.08),
                        radius: selectedItem?.name == avatar.name ? 8 : 4,
                        x: 0,
                        y: selectedItem?.name == avatar.name ? 4 : 2
                    )

                VStack(spacing: 8) {
                    ZStack {
                        if avatar.usedFlag == 1 {
                            Circle()
                                .stroke(Color.green, lineWidth: 3)
                                .frame(width: 70, height: 70)
                        }

                        Image(avatar.name)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 60, height: 60)
                    }

                    HStack(spacing: 5) {
                        gridStat(imageName: "HPマーク", value: avatar.health)
                        gridStat(imageName: "攻撃マーク", value: avatar.attack)
                    }
                }
                .padding(.vertical, 12)

                if selectedItem?.name == avatar.name {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue, lineWidth: 2)
                }

                if avatar.usedFlag == 1 {
                    VStack {
                        HStack {
                            Spacer()
                            Circle()
                                .fill(Color.green)
                                .frame(width: 12, height: 12)
                                .overlay {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.white)
                                        .font(.system(size: 8, weight: .bold))
                                }
                        }
                        Spacer()
                    }
                    .padding(8)
                }
            }
        }
        .buttonStyle(ScaleButtonStyle())
        .alert("おともを切り替えますか？", isPresented: $showingGridSwitchAlert) {
            switchAlertButtons
        }
    }

    private func gridStat(imageName: String, value: Int) -> some View {
        HStack(spacing: 5) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 20)
            Text("\(value)")
                .multilineTextAlignment(.leading)
                .font(.system(size: value >= 100 ? 12 : 14))
                .foregroundColor(Color("fontGray"))
                .padding(.top, 5)
        }
    }

    @ViewBuilder
    private var switchAlertButtons: some View {
        Button("はい") {
            guard let switchingAvatar else { return }
            authManager.switchAvatar(to: switchingAvatar) { success in
                if !success {
                    print("Failed to switch avatar.")
                }
            }
            audioManager.playChangeSound()
        }
        Button("キャンセル", role: .cancel) {}
    }

    private var backButton: some View {
        Button {
            generateHapticFeedback()
            audioManager.playCancelSound()
            presentationMode.wrappedValue.dismiss()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                Text("戻る")
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(Color("fontGray"))
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.8))
            .cornerRadius(20)
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

struct AvatarListView_Previews: PreviewProvider {
    static var previews: some View {
        AvatarListView(isPresenting: .constant(false))
    }
}
