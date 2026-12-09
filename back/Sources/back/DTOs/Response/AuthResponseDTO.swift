//
//  AuthResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct AuthResponseDTO: Content {
    let token: String
    let user: UserResponseDTO
}
