//
//  SignUpView.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import SwiftUI

struct SignUpView: View {
    @Environment(AuthService.self) private var authService
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = SignUpViewModel()

    var body: some View {
        ZStack {
            Color.bntBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(Color.bntInk)
                        }
                        Spacer()
                    }
                    .padding(.top, 12)

                    AuthHeaderView()

                    VStack(spacing: 16) {
                        VStack(alignment: .leading, spacing: 6) {
                            AuthFieldLabel(text: "First Name*")
                            AuthTextField(placeholder: "Fernando", text: $viewModel.firstName)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            AuthFieldLabel(text: "Last Name*")
                            AuthTextField(placeholder: "Orozco", text: $viewModel.lastName)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            AuthFieldLabel(text: "Email address*")
                            AuthTextField(placeholder: "fernando@example.com", text: $viewModel.email)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            AuthFieldLabel(text: "Password (min. 8 characters)*")
                            AuthSecureField(placeholder: "Minimum 8 characters", text: $viewModel.password)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            AuthFieldLabel(text: "Retype Password*")
                            AuthSecureField(placeholder: "Retype password", text: $viewModel.confirmPassword)
                        }
                    }

                    VStack(spacing: 16) {
                        Button {
                            Task {
                                await viewModel.signUp(authService: authService)
                            }
                        } label: {
                            LabelButton(
                                label: viewModel.isLoading ? "Creating account..." : "Sign-up"
                            )
                        }
                        .disabled(viewModel.isLoading)
                        .padding(.top, 12)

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
                    }
                    .padding(.bottom, 32)
                }
                .padding(.horizontal, 28)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    SignUpView()
        .environment(AuthService())
}
