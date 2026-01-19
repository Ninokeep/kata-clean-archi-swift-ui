//
//  ApiUserRepository.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//
import Foundation

class ApiUserRepository: UserRepository {
    func exists(email: String) async throws -> Bool {
        guard let url = URL(string: "https://dummyjson.com/users?q=\(email)") else {
            throw NSError(domain: "Network error to contact the fake endpoint", code: 0)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let (data, _) = try await URLSession.shared.data(for: request)

        let user = try JSONDecoder().decode([User].self, from: data)

        return user.contains(where: { $0.email.value == email })
    }

    func addUser(user: User) async throws {
        guard let url = URL(string: "https://dummyjson.com/users") else {
            throw NSError(domain: "Network error to contact the fake endpoint", code: 0)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(user)
        let (data, _) = try await URLSession.shared.data(for: request)
    }

    func getUsers() async throws -> [User] {
        guard let url = URL(string: "https://dummyjson.com/users") else {
            throw NSError(domain: "Network error to contact the fake endpoint", code: 0)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let (data, _) = try await URLSession.shared.data(for: request)
        let users = try JSONDecoder().decode([User].self, from: data)

        return users
    }
}
