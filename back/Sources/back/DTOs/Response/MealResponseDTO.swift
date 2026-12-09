//
//  MealResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct MealItemResponseDTO: Content {
    let id: UUID
    let foodID: UUID
    let foodName: String
    let quantityGrams: Double
    let calories: Double
    let proteins: Double
    let carbohydrates: Double
    let fats: Double
}

struct MealResponseDTO: Content {
    let id: UUID
    let mealType: String
    let mealDate: Date
    let notes: String?
    let totalCalories: Double
    let totalProteins: Double
    let totalCarbohydrates: Double
    let totalFats: Double
    let items: [MealItemResponseDTO]
}
