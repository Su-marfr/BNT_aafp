//
//  SeedData.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct SeedData: AsyncMigration {
    func prepare(on database: any Database) async throws {
        let count = try await FoodModel.query(on: database).count()
        guard count == 0 else { return }

        let starterFoods: [FoodModel] = [
            // Protéines animales & végétales
            FoodModel(name: "Grilled Chicken Breast", caloriesPer100g: 165, proteinsPer100g: 31.0, carbohydratesPer100g: 0.0, fatsPer100g: 3.6, dataSource: "USDA"),
            FoodModel(name: "Atlantic Salmon", caloriesPer100g: 208, proteinsPer100g: 20.4, carbohydratesPer100g: 0.0, fatsPer100g: 13.4, dataSource: "USDA"),
            FoodModel(name: "Whole Eggs", caloriesPer100g: 143, proteinsPer100g: 12.6, carbohydratesPer100g: 0.7, fatsPer100g: 9.5, dataSource: "USDA"),
            FoodModel(name: "Tofu Firm", caloriesPer100g: 144, proteinsPer100g: 17.3, carbohydratesPer100g: 2.8, fatsPer100g: 8.7, dataSource: "USDA"),
            FoodModel(name: "Cooked Lentils", caloriesPer100g: 116, proteinsPer100g: 9.0, carbohydratesPer100g: 20.1, fatsPer100g: 0.4, dataSource: "USDA"),

            // Produits laitiers
            FoodModel(name: "Greek Yogurt 0%", caloriesPer100g: 59, proteinsPer100g: 10.3, carbohydratesPer100g: 3.6, fatsPer100g: 0.4, dataSource: "USDA"),
            FoodModel(name: "Cottage Cheese Low-Fat", caloriesPer100g: 82, proteinsPer100g: 11.1, carbohydratesPer100g: 3.4, fatsPer100g: 2.3, dataSource: "USDA"),

            // Céréales & Féculents
            FoodModel(name: "Rolled Oats", caloriesPer100g: 379, proteinsPer100g: 13.2, carbohydratesPer100g: 67.7, fatsPer100g: 6.5, dataSource: "USDA"),
            FoodModel(name: "Cooked White Rice", caloriesPer100g: 130, proteinsPer100g: 2.7, carbohydratesPer100g: 28.2, fatsPer100g: 0.3, dataSource: "USDA"),
            FoodModel(name: "Cooked Quinoa", caloriesPer100g: 120, proteinsPer100g: 4.4, carbohydratesPer100g: 21.3, fatsPer100g: 1.9, dataSource: "USDA"),
            FoodModel(name: "Sweet Potato Baked", caloriesPer100g: 90, proteinsPer100g: 2.0, carbohydratesPer100g: 20.7, fatsPer100g: 0.2, dataSource: "USDA"),
            FoodModel(name: "Whole Wheat Bread", caloriesPer100g: 247, proteinsPer100g: 13.0, carbohydratesPer100g: 41.0, fatsPer100g: 3.4, dataSource: "USDA"),

            // Fruits & Légumes
            FoodModel(name: "Banana", caloriesPer100g: 89, proteinsPer100g: 1.1, carbohydratesPer100g: 22.8, fatsPer100g: 0.3, dataSource: "USDA"),
            FoodModel(name: "Apple", caloriesPer100g: 52, proteinsPer100g: 0.3, carbohydratesPer100g: 13.8, fatsPer100g: 0.2, dataSource: "USDA"),
            FoodModel(name: "Blueberries", caloriesPer100g: 57, proteinsPer100g: 0.7, carbohydratesPer100g: 14.5, fatsPer100g: 0.3, dataSource: "USDA"),
            FoodModel(name: "Steamed Broccoli", caloriesPer100g: 35, proteinsPer100g: 2.4, carbohydratesPer100g: 7.2, fatsPer100g: 0.4, dataSource: "USDA"),
            FoodModel(name: "Spinach Raw", caloriesPer100g: 23, proteinsPer100g: 2.9, carbohydratesPer100g: 3.6, fatsPer100g: 0.4, dataSource: "USDA"),

            // Bons lipides
            FoodModel(name: "Avocado", caloriesPer100g: 160, proteinsPer100g: 2.0, carbohydratesPer100g: 8.5, fatsPer100g: 14.7, dataSource: "USDA"),
            FoodModel(name: "Almonds", caloriesPer100g: 579, proteinsPer100g: 21.2, carbohydratesPer100g: 21.6, fatsPer100g: 49.9, dataSource: "USDA"),
            FoodModel(name: "Olive Oil", caloriesPer100g: 884, proteinsPer100g: 0.0, carbohydratesPer100g: 0.0, fatsPer100g: 100.0, dataSource: "USDA")
        ]

        for food in starterFoods {
            try await food.create(on: database)
        }
    }

    func revert(on database: any Database) async throws {
        try await FoodModel.query(on: database).delete()
    }
}
