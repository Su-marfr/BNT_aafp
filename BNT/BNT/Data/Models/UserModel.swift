//
//  UserModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct UserModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let firstName: String
    let lastName: String
    let email: String
    let healthGoal: String
    let currentWeightKg: Double?
    let targetWeightKg: Double?
    let heightCm: Double?
    let age: Int?
    let biologicalSex: String?
    let activityLevel: String?
}
