//
//  AuthDTO.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct LoginDTORequest: Encodable {
    let email: String
    let password: String
}

struct SignUpDTORequest: Encodable {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
    let confirmPassword: String
}

struct AuthDTOResponse: Decodable {
    let token: String
    let user: UserModel
}
