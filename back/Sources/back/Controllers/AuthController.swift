//
//  AuthController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import JWT
import Vapor

struct AuthController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let auth = routes.grouped("auth")
        auth.post("register", use: register)
        auth.post("login", use: login)
    }

    // POST /auth/register
    func register(req: Request) async throws -> AuthResponseDTO {
        let dto = try req.content.decode(RegisterRequestDTO.self)

        guard !dto.firstName.trimmingCharacters(in: .whitespaces).isEmpty,
              !dto.lastName.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw Abort(.badRequest, reason: "First name and last name are required.")
        }

        let cleanEmail = dto.email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard cleanEmail.contains("@"), cleanEmail.contains(".") else {
            throw Abort(.badRequest, reason: "Invalid email format.")
        }

        guard dto.password.count >= 8 else {
            throw Abort(.badRequest, reason: "Password must be at least 8 characters long.")
        }

        guard dto.password == dto.confirmPassword else {
            throw Abort(.badRequest, reason: "Passwords do not match.")
        }

        // Vérifier que l'email n'existe pas déjà
        if try await UserModel.query(on: req.db)
            .filter(\.$email == cleanEmail)
            .first() != nil {
            throw Abort(.conflict, reason: "An account with this email already exists.")
        }

        let passwordHash = try Bcrypt.hash(dto.password)

        let user = UserModel(
            firstName: dto.firstName.trimmingCharacters(in: .whitespaces),
            lastName: dto.lastName.trimmingCharacters(in: .whitespaces),
            email: cleanEmail,
            passwordHash: passwordHash
        )

        try await user.create(on: req.db)

        let userID = try user.requireID()
        let payload = UserPayload(
            id: userID,
            email: user.email,
            exp: .init(value: Date().addingTimeInterval(60 * 60 * 24 * 7)) // Valide 7 jours
        )
        let secret = Environment.get("SECRET_KEY") ?? "bnt-secret-key-2026"
        let signer = JWTSigner.hs256(key: secret)
        let token = try signer.sign(payload)

        return AuthResponseDTO(
            token: token,
            user: try user.convertToResponseDTO()
        )
    }

    // POST /auth/login
    func login(req: Request) async throws -> AuthResponseDTO {
        let dto = try req.content.decode(LoginRequestDTO.self)
        let cleanEmail = dto.email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        guard let user = try await UserModel.query(on: req.db)
            .filter(\.$email == cleanEmail)
            .first()
        else {
            throw Abort(.unauthorized, reason: "Invalid email or password.")
        }

        guard try Bcrypt.verify(dto.password, created: user.passwordHash) else {
            throw Abort(.unauthorized, reason: "Invalid email or password.")
        }

        let userID = try user.requireID()
        let payload = UserPayload(
            id: userID,
            email: user.email,
            exp: .init(value: Date().addingTimeInterval(60 * 60 * 24 * 7))
        )
        
        let secret = Environment.get("SECRET_KEY") ?? "bnt-secret-key-2026"
        let signer = JWTSigner.hs256(key: secret)
        let token = try signer.sign(payload)

        return AuthResponseDTO(
            token: token,
            user: try user.convertToResponseDTO()
        )
    }
}
