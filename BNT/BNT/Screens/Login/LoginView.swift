//
//  LoginView.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import SwiftUI

struct LoginView: View {
    @Environment(AuthService.self) private var authService
    @State private var viewModel = LoginViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bntBackground.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 36) {
                        AuthHeaderView()
                            .padding(.top, 56)

                        VStack(spacing: 20) {
                            VStack(alignment: .leading, spacing: 8) {
                                AuthFieldLabel(text: "Email address")
                                AuthTextField(placeholder: "fernando@example.com", text: $viewModel.email)
                                    .keyboardType(.emailAddress)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled()
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                AuthFieldLabel(text: "Password")
                                AuthSecureField(placeholder: "••••••••••••", text: $viewModel.password)
                            }
                        }

                        VStack(spacing: 24) {
                            Button {
                                Task {
                                    await viewModel.login(authService: authService)
                                }
                            } label: {
                                LabelButton(
                                    label: viewModel.isLoading ? "Logging in..." : "Login"
                                )
                            }
                            .disabled(viewModel.isLoading)

                            if viewModel.isLoading {
                                ProgressView().tint(Color.bntInk)
                            }

                            if let errorMessage = viewModel.errorMessage {
                                Text(errorMessage)
                                    .font(.caption.weight(.medium))
                                    .foregroundStyle(.white)
                                    .padding(10)
                                    .frame(maxWidth: .infinity)
                                    .background(Color.bntOrange)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            }

                            HStack(spacing: 4) {
                                Text("Don’t have an account ?")
                                    .foregroundStyle(Color.bntInk)
                                NavigationLink {
                                    SignUpView()
                                } label: {
                                    Text("Sign-up")
                                        .underline()
                                        .foregroundStyle(Color.bntInk)
                                }
                            }
                            .font(.subheadline)
                        }
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 28)
                }
            }
        }
    }
}

#Preview {
    LoginView()
        .environment(AuthService())
}
