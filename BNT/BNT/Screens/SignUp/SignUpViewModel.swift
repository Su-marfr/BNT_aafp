//
//  SignUpViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

@Observable
final class SignUpViewModel {
    var firstName = ""
    var lastName = ""
    var email = ""
    var password = ""
    var confirmPassword = ""

    var isLoading = false
    var errorMessage: String?

    private func validateForm() -> Bool {
        guard !firstName.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Please enter your first name."
            return false
        }
        guard !lastName.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Please enter your last name."
            return false
        }
        let trimmedEmail = email.trimmingCharacters(in: .whitespaces)
        guard trimmedEmail.contains("@") && trimmedEmail.contains(".") else {
            errorMessage = "Please enter a valid email address."
            return false
        }
        guard password.count >= 8 else {
            errorMessage = "Password must be at least 8 characters long."
            return false
        }
        guard password == confirmPassword else {
            errorMessage = "Passwords do not match."
            return false
        }
        return true
    }

    func signUp(authService: AuthService) async {
        guard !isLoading else { return }
        errorMessage = nil

        guard validateForm() else { return }

        isLoading = true
        defer { isLoading = false }

        do {
            try await authService.signUp(
                firstName: firstName.trimmingCharacters(in: .whitespaces),
                lastName: lastName.trimmingCharacters(in: .whitespaces),
                email: email.trimmingCharacters(in: .whitespaces),
                password: password,
                confirmPassword: confirmPassword
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
