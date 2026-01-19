//
//  Email.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//
import Foundation

struct Email: Decodable, Encodable, Equatable {
    let value: String

    init(_ value: String) throws {
        guard Email.isValidEmail(value) else {
            throw EmailError.invalidFormat
        }
        self.value = value
    }

    private static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "(?:[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,6})"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return emailPredicate.evaluate(with: email)
    }
}
