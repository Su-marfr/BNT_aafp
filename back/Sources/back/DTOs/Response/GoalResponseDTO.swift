//
//  GoalResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct GoalResponseDTO: Content {
    let id: UUID
    let dailyCalorieTarget: Int
    let dailyProteinTargetG: Int
    let dailyCarbohydrateTargetG: Int
    let dailyFatTargetG: Int
    let calculationMethod: String
    let weeklySessionsTarget: Int
    let weeklyDurationMinutesTarget: Int
    let weeklyCaloriesBurnedTarget: Int
}
