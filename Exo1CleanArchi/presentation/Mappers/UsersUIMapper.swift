//
//  UsersUIMapper.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 16/01/2026.
//

class UsersUIMapper {
    static func modelTo(_ user: User) -> UserModel {
        UserModel(email: user.email.value, password: user.email.value, name: user.name.value)
    }

    static func modelTo(_ users: [User]) -> [UserModel] {
        users.map { modelTo($0) }
    }
}
