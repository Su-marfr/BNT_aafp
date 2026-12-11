//
//  LoginViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

@Observable
final class LoginViewModel {
    var email = ""
    var password = ""
    var isLoading = false
    var errorMessage: String?

    private func validateForm() -> Bool {
        let trimmedEmail = email.trimmingCharacters(in: .whitespaces)
        guard !trimmedEmail.isEmpty, trimmedEmail.contains("@") else {
            errorMessage = "Please enter a valid email address."
            return false
        }
        guard !password.isEmpty else {
            errorMessage = "Please enter your password."
            return false
        }
        return true
    }

    func login(authService: AuthService) async {
        guard !isLoading else { return }
        errorMessage = nil

        guard validateForm() else { return }

        isLoading = true
        defer { isLoading = false }

        do {
            try await authService.login(
                email: email.trimmingCharacters(in: .whitespaces),
                password: password
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
