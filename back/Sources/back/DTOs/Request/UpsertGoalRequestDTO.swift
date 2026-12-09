//
//  UpsertGoalRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct UpsertGoalRequestDTO: Content {
    let calculationMethod: String
    // "Auto (BMR)" ou "Custom"
    let dailyCalorieTarget: Int?
    let dailyProteinTargetG: Int?
    let dailyCarbohydrateTargetG: Int?
    let dailyFatTargetG: Int?
    let weeklySessionsTarget: Int
    let weeklyDurationMinutesTarget: Int
    let weeklyCaloriesBurnedTarget: Int
}
