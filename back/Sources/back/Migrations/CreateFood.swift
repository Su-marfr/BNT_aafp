//
//  CreateFood.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateFood: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(FoodModel.schema)
            .id()
            .field("name", .string, .required)
            .field("calories_per_100g", .double, .required)
            .field("proteins_per_100g", .double, .required)
            .field("carbohydrates_per_100g", .double, .required)
            .field("fats_per_100g", .double, .required)
            .field("data_source", .string, .required)
            .field("user_id", .uuid, .references(UserModel.schema, "id", onDelete: .cascade))
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(FoodModel.schema).delete()
    }
}
