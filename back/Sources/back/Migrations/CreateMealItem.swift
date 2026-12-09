//
//  CreateMealItem.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateMealItem: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(MealItemModel.schema)
            .id()
            .field("quantity_grams", .double, .required)
            .field("calories", .double, .required)
            .field("proteins", .double, .required)
            .field("carbohydrates", .double, .required)
            .field("fats", .double, .required)
            .field("meal_id", .uuid, .required, .references(MealModel.schema, "id", onDelete: .cascade))
            .field("food_id", .uuid, .required, .references(FoodModel.schema, "id", onDelete: .cascade))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(MealItemModel.schema).delete()
    }
}
