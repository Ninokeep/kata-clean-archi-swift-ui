//
//  Exo1CleanArchiTests.swift
//  Exo1CleanArchiTests
//
//  Created by Fababy on 17/12/2025.
//

@testable import Exo1CleanArchi
import Foundation
import Testing

@MainActor
struct Exo1CleanArchiTests {
    @Test("User creation fails with invalid email")
    func createUserWithInvalidFormatEmailTest() {
        #expect(throws: EmailError.invalidFormat) {
            try User.create(
                name: "john",
                email: "invalid",
                password: "1#test123Tazb"
            )
        }
    }

    @Test("User creation success")
    func createUserSuccessTest() throws {
        let expectedName = try Name("john")
        let expectedPassword = try Password("ABCDe123@_")
        let expectedEmail = try Email("john.doe@gmail.com")

        let expectedUser = User(id: UUID(), name: expectedName, email: expectedEmail, password: expectedPassword)

        let currentUser = try User.create(name: "john", email: "john.doe@gmail.com", password: "ABCDe123@_")

        #expect(expectedUser == currentUser)
    }

    @Test("execute throws userAlreadyExist if user email exists")
    func addUserUseCaseTestFail() async throws {
        let fakeApiUserRepository = FakeApiUserRepository()
        let addUserUseCase = AddUserUseCase(apiUserRepository: fakeApiUserRepository)

        let expectedName = try Name("john")
        let expectedPassword = try Password("ABCDe123@_")
        let expectedEmail = try Email("john.doe@gmail.com")

        let expectedUser = User(id: UUID(), name: expectedName, email: expectedEmail, password: expectedPassword)

        await #expect(throws: UserRepositoryError.userAlreadyExist) {
            try await addUserUseCase.execute(user: expectedUser)
        }
    }
}
