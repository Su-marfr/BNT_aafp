//
//  CreateGoal.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateGoal: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(GoalModel.schema)
            .id()
            .field("daily_calorie_target", .int, .required)
            .field("daily_protein_target_g", .int, .required)
            .field("daily_carbohydrate_target_g", .int, .required)
            .field("daily_fat_target_g", .int, .required)
            .field("calculation_method", .string, .required)
            .field("weekly_sessions_target", .int, .required)
            .field("weekly_duration_minutes_target", .int, .required)
            .field("weekly_calories_burned_target", .int, .required)
            .field("user_id", .uuid, .required, .references(UserModel.schema, "id", onDelete: .cascade))
            .unique(on: "user_id")
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(GoalModel.schema).delete()
    }
}
