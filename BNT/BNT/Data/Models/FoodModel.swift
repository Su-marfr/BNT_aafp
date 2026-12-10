//
//  FoodModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct FoodModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let name: String
    let caloriesPer100g: Double
    let proteinsPer100g: Double
    let carbohydratesPer100g: Double
    let fatsPer100g: Double
    let isCustom: Bool
}
