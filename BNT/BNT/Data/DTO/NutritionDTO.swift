//
//  NutritionDTO.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct CreateFoodDTORequest: Encodable {
    let name: String
    let caloriesPer100g: Double
    let proteinsPer100g: Double
    let carbohydratesPer100g: Double
    let fatsPer100g: Double
}

struct MealItemInputDTO: Encodable {
    let foodID: UUID
    let quantityGrams: Double
}

struct CreateMealDTORequest: Encodable {
    let mealType: String
    let mealDate: Date?
    let notes: String?
    let items: [MealItemInputDTO]
}
