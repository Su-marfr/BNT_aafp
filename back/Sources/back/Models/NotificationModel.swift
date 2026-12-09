//
//  NotificationModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class NotificationModel: Model, Content, @unchecked Sendable {
    static let schema = "notifications"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "title")
    var title: String

    @Field(key: "message")
    var message: String

    @Field(key: "category")
    var category: String
    // "Reminder", "Motivation", "Goal"

    @Field(key: "is_read")
    var isRead: Bool

    @Timestamp(key: "created_at", on: .create)
    var createdAt: Date?

    @Parent(key: "user_id")
    var user: UserModel

    init() {}

    init(
        id: UUID? = nil,
        title: String,
        message: String,
        category: String = "Reminder",
        isRead: Bool = false,
        userID: UUID
    ) {
        self.id = id
        self.title = title
        self.message = message
        self.category = category
        self.isRead = isRead
        self.$user.id = userID
    }
}

extension NotificationModel {
    func convertToResponseDTO() throws -> NotificationResponseDTO {
        return NotificationResponseDTO(
            id: try requireID(),
            title: title,
            message: message,
            category: category,
            isRead: isRead,
            createdAt: createdAt ?? Date()
        )
    }
}
