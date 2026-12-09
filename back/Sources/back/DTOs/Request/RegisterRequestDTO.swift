//
//  RegisterRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct RegisterRequestDTO: Content {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
    let confirmPassword: String
}
