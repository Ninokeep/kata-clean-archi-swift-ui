//
//  UserRepositoryError.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//

enum UserRepositoryError: Error {
    case networkError
    case invalidUser
    case userNotFound
    case userAlreadyExist
}
