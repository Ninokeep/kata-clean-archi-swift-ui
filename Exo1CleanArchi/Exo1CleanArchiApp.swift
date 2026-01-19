//
//  Exo1CleanArchiApp.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//

import SwiftUI

@main
struct Exo1CleanArchiApp: App {
    private let container = AppContainer()
    var body: some Scene {
        WindowGroup {
            UserListView(userListViewModel: container.makeUserListViewModel())
        }
    }
}
