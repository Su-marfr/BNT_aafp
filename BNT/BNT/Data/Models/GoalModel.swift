//
//  GoalModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct GoalModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let goalType: String
    let dailyCalorieTarget: Int
    let dailyProteinTargetG: Int
    let dailyCarbohydrateTargetG: Int
    let dailyFatTargetG: Int
    let weeklyDurationMinutesTarget: Int
    let weeklySessionsTarget: Int
}
