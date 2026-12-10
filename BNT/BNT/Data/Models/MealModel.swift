//
//  MealModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct MealItemModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let foodID: UUID
    let foodName: String
    let quantityGrams: Double
    let calories: Double
    let proteins: Double
    let carbohydrates: Double
    let fats: Double
}

struct MealModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let mealType: String // "Breakfast", "Lunch", "Dinner", "Snack"
    let mealDate: Date
    let notes: String?
    let totalCalories: Double
    let totalProteins: Double
    let totalCarbohydrates: Double
    let totalFats: Double
    let items: [MealItemModel]
}
