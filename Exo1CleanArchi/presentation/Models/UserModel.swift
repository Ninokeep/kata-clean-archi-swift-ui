//
//  UserModel.swift
//  Exo1CleanArchi
//
//  Created by Fababy on 16/01/2026.
//
import SwiftUI

struct UserModel: Identifiable {
    let id: UUID = .init()
    let email: String
    let password: String
    let name: String
}
