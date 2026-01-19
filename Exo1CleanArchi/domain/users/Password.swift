//
//  Password.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//
import Foundation

struct Password: Decodable, Encodable, Equatable {
    let value: String

    init(_ value: String) throws {
        guard Password.validatePassword(value) else {
            throw NSError(domain: "Password can't be empty !", code: 0)
        }
        self.value = value
    }

    private static func validatePassword(_ password: String) -> Bool {
        let passwordRegEx = "^(?=.*[A-Z])(?=.*[!@#$&*_-])(?=.*[0-9])(?=.*[a-z]).{8,}$"
        let passwordPredicate = NSPredicate(format: "SELF MATCHES %@", passwordRegEx)
        return passwordPredicate.evaluate(with: passwordRegEx)
    }
}
