//
//  UserRepository.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//

protocol UserRepository {
    func addUser(user: User) async throws
    func getUsers() async throws -> [User]
    func exists(email: String) async throws -> Bool
}
