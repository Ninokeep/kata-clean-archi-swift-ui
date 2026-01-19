//
//  GetUserUseCase.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 16/01/2026.
//

class GetUserUseCase {
    private let apiUserRepository: UserRepository

    init(apiUserRepository: UserRepository) {
        self.apiUserRepository = apiUserRepository
    }

    func execute() async throws -> [User] {
        return try await self.apiUserRepository.getUsers()
    }
}
