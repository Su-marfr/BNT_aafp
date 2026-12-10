//
//  ProfileGoalDTO.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct UpdateProfileDTORequest: Encodable {
    let firstName: String?
    let lastName: String?
    let healthGoal: String?
    let currentWeightKg: Double?
    let targetWeightKg: Double?
    let heightCm: Double?
    let age: Int?
    let biologicalSex: String?
    let activityLevel: String?
}

struct UpdateGoalDTORequest: Encodable {
    let goalType: String
    let dailyCalorieTarget: Int?
    let dailyProteinTargetG: Int?
    let dailyCarbohydrateTargetG: Int?
    let dailyFatTargetG: Int?
    let weeklyDurationMinutesTarget: Int
    let weeklySessionsTarget: Int
}
