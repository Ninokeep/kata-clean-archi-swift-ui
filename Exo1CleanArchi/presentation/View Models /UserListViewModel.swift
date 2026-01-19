//
//  UserListViewModel.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 16/01/2026.
//

import Combine
import Foundation
import SwiftUI

@MainActor
class UserListViewModel: ObservableObject {
    @Published var users: [User] = []
    let getUserUseCase: GetUserUseCase

    init(getUserUseCase: GetUserUseCase) {
        self.getUserUseCase = getUserUseCase
    }

    func loadUsers() async {
        do {
            let domainUsers = try await getUserUseCase.execute()
            self.users = domainUsers
        } catch {
            print("Erreur: \(error.localizedDescription)")
        }
    }
}
