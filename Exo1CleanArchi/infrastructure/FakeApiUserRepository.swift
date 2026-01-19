//
//  FakeApiUserRepository.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 16/01/2026.
//
import SwiftUI

class FakeApiUserRepository: UserRepository {
    private static var internalUsers: [User] = {
        let name = try! Name("john")
        let email = try! Email("john.doe@gmail.com")
        let password = try! Password("ABCDe123@_")
        return [User(id: UUID(), name: name, email: email, password: password)]
    }()

    func addUser(user: User) async throws {
        Self.internalUsers.append(user)
    }

    func getUsers() async throws -> [User] {
        Self.internalUsers
    }

    func exists(email: String) async throws -> Bool {
        return Self.internalUsers.contains { $0.email.value == email }
    }
}
