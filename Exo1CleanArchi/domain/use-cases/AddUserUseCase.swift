//
//  AddUserUseCase.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//
import Foundation

class AddUserUseCase {
    private let apiUserRepository: UserRepository

    init(apiUserRepository: UserRepository) {
        self.apiUserRepository = apiUserRepository
    }

    func execute(user: User) async throws {
        guard try await !self.apiUserRepository.exists(email: user.email.value) else {
            throw UserRepositoryError.userAlreadyExist
        }

        try await self.apiUserRepository.addUser(user: user)
    }
}
