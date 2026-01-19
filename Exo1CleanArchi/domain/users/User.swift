//
//  user.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//

import SwiftUI

class User: Decodable, Encodable, Equatable, Identifiable {
    var id: UUID
    private(set) var name: Name
    private(set) var email: Email
    private(set) var password: Password

    init(id: UUID, name: Name, email: Email, password: Password) {
        self.id = id
        self.name = name
        self.email = email
        self.password = password
    }

    static func create(name: String, email: String, password: String) throws -> User {
        let nameValueObject = try Name(name)
        let emailValueObject = try Email(email)
        let passwordValueObject = try Password(password)

        return User(id: UUID(), name: nameValueObject, email: emailValueObject, password: passwordValueObject)
    }

    static func == (lhs: User, rhs: User) -> Bool {
        lhs.name == rhs.name &&
            lhs.email == rhs.email &&
            lhs.password == rhs.password
    }
}
