//
//  CreateMeal.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateMeal: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(MealModel.schema)
            .id()
            .field("meal_type", .string, .required)
            .field("meal_date", .datetime, .required)
            .field("notes", .string)
            .field("user_id", .uuid, .required, .references(UserModel.schema, "id", onDelete: .cascade))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(MealModel.schema).delete()
    }
}
