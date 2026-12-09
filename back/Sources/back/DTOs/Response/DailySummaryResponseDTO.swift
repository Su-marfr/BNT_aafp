//
//  DailySummaryResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct DailySummaryResponseDTO: Content {
    let date: String
    
    // Nutrition du jour
    let caloriesConsumed: Double
    let caloriesTarget: Int
    let proteinsConsumed: Double
    let proteinsTarget: Int
    let carbohydratesConsumed: Double
    let carbohydratesTarget: Int
    let fatsConsumed: Double
    let fatsTarget: Int
    
    // Activité physique du jour
    let activeMinutesToday: Int
    let caloriesBurnedToday: Int
    let weeklyDurationTarget: Int
}
