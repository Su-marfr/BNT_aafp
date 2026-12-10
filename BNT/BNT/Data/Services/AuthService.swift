//
//  AuthService.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

@Observable
final class AuthService {
    private let webService: WebService

    var isLoggedIn: Bool = false
    var currentUser: UserModel?

    init(webService: WebService = WebService()) {
        self.webService = webService
        if let token = try? KeychainManager.read(), !token.isEmpty {
            self.isLoggedIn = true
        }
    }

    func login(email: String, password: String) async throws {
        let request = LoginDTORequest(email: email, password: password)

        let response = try await webService.apiCall(
            endpoint: "/auth/login",
            method: .post,
            responseType: AuthDTOResponse.self,
            body: request
        )

        try KeychainManager.save(token: response.token)
        self.currentUser = response.user
        self.isLoggedIn = true
    }

    func signUp(
        firstName: String,
        lastName: String,
        email: String,
        password: String,
        confirmPassword: String
    ) async throws {
        let request = SignUpDTORequest(
            firstName: firstName,
            lastName: lastName,
            email: email,
            password: password,
            confirmPassword: confirmPassword
        )

        let response = try await webService.apiCall(
            endpoint: "/auth/register",
            method: .post,
            responseType: AuthDTOResponse.self,
            body: request
        )

        try KeychainManager.save(token: response.token)
        self.currentUser = response.user
        self.isLoggedIn = true
    }

    func logout() {
        try? KeychainManager.delete()
        currentUser = nil
        isLoggedIn = false
    }

    func handleError(_ error: Error) {
        if let apiError = error as? APIError, case .unauthorized = apiError {
            logout()
        }
    }
}
