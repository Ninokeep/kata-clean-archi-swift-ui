//
//  UserListView.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 16/01/2026.
//

import SwiftUI

struct UserListView: View {
    @StateObject var userListViewModel: UserListViewModel

    init(userListViewModel: UserListViewModel) {
        _userListViewModel = StateObject(wrappedValue: userListViewModel)
    }

    var body: some View {
        VStack {
            Text("Users")
            List(userListViewModel.users) { user in
                Text(user.name.value)
            }
        }
    }
}
