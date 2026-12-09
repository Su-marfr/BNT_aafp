//
//  CreateNotification.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent

struct CreateNotification: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema(NotificationModel.schema)
            .id()
            .field("title", .string, .required)
            .field("message", .string, .required)
            .field("category", .string, .required)
            .field("is_read", .bool, .required)
            .field("created_at", .datetime)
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
        try await database.schema(NotificationModel.schema).delete()
    }
}
