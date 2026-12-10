//
//  DailySummaryModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct DailySummaryModel: Decodable, Hashable {
    let date: String
    let caloriesConsumed: Double
    let caloriesTarget: Int
    let proteinsConsumed: Double
    let proteinsTarget: Int
    let carbohydratesConsumed: Double
    let carbohydratesTarget: Int
    let fatsConsumed: Double
    let fatsTarget: Int
    let activeMinutesToday: Int
    let caloriesBurnedToday: Int
    let weeklyDurationTarget: Int
}
