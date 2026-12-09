//
//  CreateFoodRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct CreateFoodRequestDTO: Content {
    let name: String
    let caloriesPer100g: Double
    let proteinsPer100g: Double
    let carbohydratesPer100g: Double
    let fatsPer100g: Double
}
