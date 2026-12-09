//
//  NotificationController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct NotificationController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let notifications = routes.grouped("notifications")
        let protected = notifications.grouped(JWTMiddleware())

        protected.get(use: index)
        protected.patch(":id", "read", use: markAsRead)
    }

    // GET /notifications
    func index(req: Request) async throws -> [NotificationResponseDTO] {
        let payload = try req.auth.require(UserPayload.self)

        var list = try await NotificationModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .sort(\.$createdAt, .descending)
            .all()

        // Si l'utilisateur n'a encore aucune notification, on lui génère 2 notifications de bienvenue/rappel
        if list.isEmpty {
            let welcome = NotificationModel(
                title: "Welcome to BNT!",
                message: "Set your daily nutrition and activity targets to start tracking.",
                category: "Goal",
                userID: payload.id
            )
            let reminder = NotificationModel(
                title: "Log your lunch",
                message: "Keep your chameleon fueled! Remember to log your midday meal.",
                category: "Reminder",
                userID: payload.id
            )
            try await welcome.create(on: req.db)
            try await reminder.create(on: req.db)
            list = [reminder, welcome]
        }

        return try list.map { try $0.convertToResponseDTO() }
    }

    // PATCH /notifications/:id/read
    func markAsRead(req: Request) async throws -> NotificationResponseDTO {
        let payload = try req.auth.require(UserPayload.self)

        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid notification ID.")
        }

        guard let notification = try await NotificationModel.query(on: req.db)
            .filter(\.$id == id)
            .filter(\.$user.$id == payload.id)
            .first()
        else {
            throw Abort(.notFound, reason: "Notification not found.")
        }

        notification.isRead = true
        try await notification.update(on: req.db)
        return try notification.convertToResponseDTO()
    }
}
