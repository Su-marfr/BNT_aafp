//
//  ProfileView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ProfileView: View {
    @Environment(AuthService.self) private var authService
    @State private var viewModel = ProfileViewModel()
    @AppStorage("bnt_diet_type") private var dietType: String = DietTypeOption.vegetarian.rawValue

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header : Profile + badge Unsaved edits
                    HStack(alignment: .center) {
                        Text("Profile")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(Color.bntInk)

                        Spacer()

                        if viewModel.hasUnsavedChanges {
                            Text("Unsaved edits")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(Color.bntOrange)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.bntOrange.opacity(0.15))
                                .clipShape(Capsule())
                                .transition(.scale.combined(with: .opacity))
                        }
                    }

                    // Perso info
                    VStack(alignment: .leading, spacing: 10) {
                        sectionTitle("PERSONAL INFO")

                        ProfileTextFieldCardView(label: "First Name", text: $viewModel.firstName)
                        ProfileTextFieldCardView(label: "Last Name", text: $viewModel.lastName)
                        ProfileTextFieldCardView(label: "Email", text: $viewModel.email, isEditable: false)
                    }

                    // Body & health goal
                    VStack(alignment: .leading, spacing: 10) {
                        sectionTitle("BODY & HEALTH GOAL")

                        ProfileBodyGoalCardView(
                            heightCm: $viewModel.heightCm,
                            weightKg: $viewModel.weightKg,
                            healthGoal: $viewModel.healthGoal
                        )
                    }

                    // Dietary preferences
                    VStack(alignment: .leading, spacing: 10) {
                        sectionTitle("DIETARY PREFERENCES")

                        HStack {
                            Text("Diet Type")
                                .font(.callout.weight(.semibold))
                                .foregroundStyle(Color.bntInkMuted)

                            Spacer()

                            Menu {
                                ForEach(DietTypeOption.allCases) { option in
                                    Button(option.rawValue) {
                                        dietType = option.rawValue
                                    }
                                }
                            } label: {
                                HStack(spacing: 6) {
                                    Text(dietType)
                                        .font(.headline.weight(.bold))
                                        .foregroundStyle(Color.bntInk)

                                    Image(systemName: "chevron.up.chevron.down")
                                        .font(.caption2.weight(.semibold))
                                        .foregroundStyle(Color.bntInkMuted)
                                }
                            }
                        }
                        .padding(16)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }

                    // account & security
                    VStack(alignment: .leading, spacing: 10) {
                        sectionTitle("ACCOUNT & SECURITY")

                        Button {
                            authService.logout()
                        } label: {
                            Text("Sign Out")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(Color.bntOrange)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }

                    // Boutons Discard & Save Changes
                    HStack(spacing: 12) {
                        Button {
                            withAnimation(.snappy(duration: 0.2)) {
                                viewModel.discardChanges()
                            }
                        } label: {
                            Text("Discard")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(Color.bntInkMuted)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(.white)
                                .clipShape(Capsule())
                        }
                        .disabled(!viewModel.hasUnsavedChanges || viewModel.isSaving)

                        Button {
                            Task {
                                await viewModel.saveChanges()
                            }
                        } label: {
                            Text(viewModel.isSaving ? "Saving..." : "Save Changes")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(viewModel.hasUnsavedChanges ? Color.bntGreen : Color.bntGreen.opacity(0.45))
                                .clipShape(Capsule())
                        }
                        .disabled(!viewModel.hasUnsavedChanges || viewModel.isSaving)
                    }
                    .padding(.top, 4)
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 100)
                .animation(.easeInOut(duration: 0.2), value: viewModel.hasUnsavedChanges)
            }
            .background(Color.bntBackground.ignoresSafeArea())
            .task {
                await viewModel.loadProfile()
            }
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.caption.weight(.bold))
            .foregroundStyle(Color.bntInkMuted)
            .padding(.leading, 4)
    }
}

#Preview {
    ProfileView()
        .environment(AuthService())
}
