//
//  JWRMiddleware.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import JWT
import Vapor

final class JWTMiddleware: AsyncMiddleware {
    func respond(
        to request: Request,
        chainingTo next: any AsyncResponder
    ) async throws -> Response {
        guard let token = request.headers.bearerAuthorization?.token else {
            throw Abort(.unauthorized, reason: "Missing authentication token.")
        }

        let secret = Environment.get("SECRET_KEY") ?? "bnt-secret-key-2026"
        let signer = JWTSigner.hs256(key: secret)
        let payload: UserPayload

        do {
            payload = try signer.verify(String(token), as: UserPayload.self)
        } catch {
            throw Abort(.unauthorized, reason: "Invalid or expired token.")
        }

        request.auth.login(payload)
        return try await next.respond(to: request)
    }
}
