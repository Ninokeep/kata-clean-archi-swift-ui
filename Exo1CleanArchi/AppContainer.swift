//
//  AppContainer.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/01/2026.
//

final class AppContainer {
    private lazy var userRepository: UserRepository = FakeApiUserRepository()

    private lazy var getUserUseCase = GetUserUseCase(apiUserRepository: userRepository)

    func makeUserListViewModel() -> UserListViewModel {
        UserListViewModel(getUserUseCase: getUserUseCase)
    }
}
