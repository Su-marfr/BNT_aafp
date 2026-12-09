//
//  CreateMealRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct MealItemInputDTO: Content {
    let foodID: UUID
    let quantityGrams: Double
}

struct CreateMealRequestDTO: Content {
    let mealType: String // "Breakfast", "Lunch", "Dinner", "Snacks"
    let mealDate: Date?
    let notes: String?
    let items: [MealItemInputDTO]
}
