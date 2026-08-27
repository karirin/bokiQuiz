//
//  UsersListView.swift
//  it
//
//  Created by Apple on 2024/12/15.
//

import SwiftUI
import Foundation
import FirebaseDatabase
import Combine

class UsersViewModel: ObservableObject {
    @Published var users: [User] = []
    private var dbRef: DatabaseReference

    init() {
        self.dbRef = Database.database().reference().child("users") // "users" ノードに合わせて変更
        fetchUsers()
    }

    func fetchUsers() {
        dbRef.observe(.value) { snapshot in
            var fetchedUsers: [User] = []
            for child in snapshot.children {
                if let childSnapshot = child as? DataSnapshot,
                   let userDict = childSnapshot.value as? [String: Any] {
                    let user = User(
                        id: childSnapshot.key,
                        userName: userDict["userName"] as? String ?? "",
                        level: userDict["level"] as? Int ?? 1,
                        experience: userDict["experience"] as? Int ?? 0,
                        avatars: userDict["avatars"] as? [[String: Any]] ?? [],
                        userMoney: userDict["userMoney"] as? Int ?? 0,
                        userHp: userDict["userHp"] as? Int ?? 0,
                        userAttack: userDict["userAttack"] as? Int ?? 0,
                        userFlag: userDict["userFlag"] as? Int ?? 0,
                        adminFlag: userDict["adminFlag"] as? Int ?? 0,
                        rankMatchPoint: userDict["rankMatchPoint"] as? Int ?? 0,
                        rank: userDict["rank"] as? Int ?? 0
                    )
                    fetchedUsers.append(user)
                }
            }
            DispatchQueue.main.async {
                self.users = fetchedUsers
            }
        }
    }
}

struct UsersListView: View {
    @ObservedObject var viewModel = UsersViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.users) { user in
                VStack(alignment: .leading, spacing: 8) {
                    Text(user.userName)
                        .font(.headline)

                    Text("レベル: \(user.level) | ランク: \(user.rank)")
                        .font(.subheadline)

                    // アバターの表示
                    if !user.avatars.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(Array(user.avatars.enumerated()), id: \.offset) { _, avatar in
                                    VStack {
                                        Text(avatar["name"] as? String ?? "")
                                            .font(.caption)
                                        Text("ATK: \(avatar["attack"] as? Int ?? 0)")
                                        Text("HP: \(avatar["health"] as? Int ?? 0)")
                                    }
                                    .padding(8)
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(8)
                                }
                            }
                        }
                        .frame(height: 60)
                    }
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("ユーザー一覧")
        }
    }

}

struct UsersListView_Previews: PreviewProvider {
    static var previews: some View {
        UsersListView()
    }
}
