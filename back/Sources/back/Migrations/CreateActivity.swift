//
//  CreateActivity.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateActivity: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(ActivityModel.schema)
            .id()
            .field("activity_type", .string, .required)
            .field("title", .string, .required)
            .field("duration_minutes", .int, .required)
            .field("calories_burned", .int, .required)
            .field("activity_date", .datetime, .required)
            .field("notes", .string)
            .field(
                "user_id",
                .uuid,
                .required,
                .references(
                    UserModel.schema,
                    "id",
                    onDelete: .cascade
                )
            )
            .create()
    }
    
    func revert(on database: any Database) async throws {
        try await database.schema(ActivityModel.schema).delete()
    }
}
