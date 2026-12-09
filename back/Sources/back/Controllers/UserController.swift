//
//  UserController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct UserController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let users = routes.grouped("users")
        let protected = users.grouped(JWTMiddleware())

        protected.get("me", use: getProfile)
        protected.put("me", use: updateProfile)
    }

    // GET /users/me
    func getProfile(req: Request) async throws -> UserResponseDTO {
        let payload = try req.auth.require(UserPayload.self)

        guard let user = try await UserModel.find(payload.id, on: req.db) else {
            throw Abort(.notFound, reason: "User not found.")
        }

        return try user.convertToResponseDTO()
    }

    // PUT /users/me
    func updateProfile(req: Request) async throws -> UserResponseDTO {
        let payload = try req.auth.require(UserPayload.self)

        guard let user = try await UserModel.find(payload.id, on: req.db) else {
            throw Abort(.notFound, reason: "User not found.")
        }

        let dto = try req.content.decode(UpdateProfileRequestDTO.self)

        guard !dto.firstName.trimmingCharacters(in: .whitespaces).isEmpty,
              !dto.lastName.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw Abort(.badRequest, reason: "First name and last name are required.")
        }

        let cleanEmail = dto.email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard cleanEmail.contains("@"), cleanEmail.contains(".") else {
            throw Abort(.badRequest, reason: "Invalid email format.")
        }

        // Vérifier l'unicité de l'email si modifié
        if cleanEmail != user.email {
            if try await UserModel.query(on: req.db)
                .filter(\.$email == cleanEmail)
                .first() != nil {
                throw Abort(.conflict, reason: "This email is already taken.")
            }
            user.email = cleanEmail
        }

        // Mise à jour du mot de passe si renseigné
        if let newPassword = dto.newPassword, !newPassword.isEmpty {
            guard newPassword.count >= 8 else {
                throw Abort(.badRequest, reason: "New password must be at least 8 characters long.")
            }
            user.passwordHash = try Bcrypt.hash(newPassword)
        }

        user.firstName = dto.firstName.trimmingCharacters(in: .whitespaces)
        user.lastName = dto.lastName.trimmingCharacters(in: .whitespaces)
        user.heightCm = dto.heightCm
        user.currentWeightKg = dto.currentWeightKg
        user.healthGoal = dto.healthGoal
        user.dietaryPreferences = dto.dietaryPreferences

        try await user.update(on: req.db)
        return try user.convertToResponseDTO()
    }
}
