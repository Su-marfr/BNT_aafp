//
//  UpdateProfileRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct UpdateProfileRequestDTO: Content {
    let firstName: String
    let lastName: String
    let email: String
    let heightCm: Double?
    let currentWeightKg: Double?
    let healthGoal: String?
    let dietaryPreferences: String?
    let newPassword: String?
    // Optionnel : rempli uniquement si l'utilisateur change son mot de passe
}
