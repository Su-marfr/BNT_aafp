//
//  UserPayload.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import JWT
import Vapor

struct UserPayload: JWTPayload, Authenticatable {
    var id: UUID
    var email: String
    var exp: ExpirationClaim

    func verify(using signer: JWTSigner) throws {
        try self.exp.verifyNotExpired()
    }
}
