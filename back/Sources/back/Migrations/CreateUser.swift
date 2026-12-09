//
//  CreateUser.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateUser: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(UserModel.schema)
            .id()
            .field("first_name", .string, .required)
            .field("last_name", .string, .required)
            .field("email", .string, .required)
            .field("password_hash", .string, .required)
            .field("height_cm", .double)
            .field("current_weight_kg", .double)
            .field("health_goal", .string)
            .field("dietary_preferences", .string)
            .unique(on: "email")
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema(UserModel.schema).delete()
    }
}
