//
//  ActivityController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct ActivityController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let activities = routes.grouped("activities")
        let protected = activities.grouped(JWTMiddleware())

        protected.get(use: index)
        protected.post(use: create)
        protected.delete(":id", use: delete)
    }

    // GET /activities?type=Cardio&minDuration=20&date=2026-12-09
    func index(req: Request) async throws -> [ActivityResponseDTO] {
        let payload = try req.auth.require(UserPayload.self)

        var query = ActivityModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)

        if let type = req.query[String.self, at: "type"], !type.isEmpty, type != "All" {
            query = query.filter(\.$activityType == type)
        }

        if let minDuration = req.query[Int.self, at: "minDuration"] {
            query = query.filter(\.$durationMinutes >= minDuration)
        }

        if let dateString = req.query[String.self, at: "date"] {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            formatter.timeZone = TimeZone(secondsFromGMT: 0)

            if let startOfDay = formatter.date(from: dateString),
               let endOfDay = Calendar(identifier: .gregorian).date(byAdding: .day, value: 1, to: startOfDay) {
                query = query
                    .filter(\.$activityDate >= startOfDay)
                    .filter(\.$activityDate < endOfDay)
            }
        }

        let activities = try await query
            .sort(\.$activityDate, .descending)
            .all()

        return try activities.map { try $0.convertToResponseDTO() }
    }

    // POST /activities
    func create(req: Request) async throws -> ActivityResponseDTO {
        let payload = try req.auth.require(UserPayload.self)
        let dto = try req.content.decode(CreateActivityRequestDTO.self)

        guard dto.durationMinutes > 0 else {
            throw Abort(.badRequest, reason: "Duration must be greater than 0 minutes.")
        }

        // Estimation automatique des calories brûlées si non renseignées
        let finalCalories: Int
        if let manualCalories = dto.caloriesBurned, manualCalories > 0 {
            finalCalories = manualCalories
        } else {
            let ratePerMinute: Int
            switch dto.activityType.lowercased() {
            case "cardio": ratePerMinute = 10
            case "strength": ratePerMinute = 7
            case "yoga": ratePerMinute = 4
            default: ratePerMinute = 5 // Walk
            }
            finalCalories = dto.durationMinutes * ratePerMinute
        }

        let activity = ActivityModel(
            activityType: dto.activityType,
            title: dto.title.trimmingCharacters(in: .whitespaces).isEmpty ? dto.activityType : dto.title,
            durationMinutes: dto.durationMinutes,
            caloriesBurned: finalCalories,
            activityDate: dto.activityDate ?? Date(),
            notes: dto.notes,
            userID: payload.id
        )

        try await activity.create(on: req.db)
        return try activity.convertToResponseDTO()
    }

    // DELETE /activities/:id
    func delete(req: Request) async throws -> HTTPStatus {
        let payload = try req.auth.require(UserPayload.self)

        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid activity ID.")
        }

        guard let activity = try await ActivityModel.query(on: req.db)
            .filter(\.$id == id)
            .filter(\.$user.$id == payload.id)
            .first()
        else {
            throw Abort(.notFound, reason: "Activity not found.")
        }

        try await activity.delete(on: req.db)
        return .noContent
    }
}
