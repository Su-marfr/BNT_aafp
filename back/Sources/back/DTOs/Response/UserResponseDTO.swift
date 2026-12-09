//
//  UserResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct UserResponseDTO: Content {
    let id: UUID
    let firstName: String
    let lastName: String
    let email: String
    let heightCm: Double?
    let currentWeightKg: Double?
    let healthGoal: String?
    let dietaryPreferences: String?
}
