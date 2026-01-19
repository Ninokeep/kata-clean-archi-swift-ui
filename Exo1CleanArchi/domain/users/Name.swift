//
//  Name.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 17/12/2025.
//
import Foundation

struct Name: Decodable, Encodable, Equatable {
    let value: String

    init(_ value: String) throws {
        guard !value.isEmpty else {
            throw NSError(domain: "Name can't be empty !", code: 0)
        }
        self.value = value
    }
}
