//
//  LoginRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct LoginRequestDTO: Content {
    let email: String
    let password: String
}
