//
//  LogActivityView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct LogActivityView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = LogActivityViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    private var caloriesBinding: Binding<Int> {
        Binding(
            get: { viewModel.caloriesBurned ?? 0 },
            set: { newValue in
                viewModel.caloriesBurned = newValue > 0 ? newValue : nil
            }
        )
    }

    var body: some View {
        ZStack {
            Color.bntBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Header : < + Log Activity
                        HStack {
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "chevron.left")
                                    .font(.body.weight(.semibold))
                                    .foregroundStyle(Color.bntInk)
                                    .frame(width: 40, height: 40)
                                    .background(.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }

                            Spacer()

                            Text("Log Activity")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            Spacer()

                            Color.clear.frame(width: 40, height: 40)
                        }

                        // Activity type *
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Activity type *")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            LazyVGrid(columns: columns, spacing: 12) {
                                ForEach(WorkoutCategory.allCases) { category in
                                    ActivityCategoryTileView(
                                        category: category,
                                        isSelected: viewModel.selectedCategory == category
                                    ) {
                                        withAnimation(.snappy(duration: 0.2)) {
                                            viewModel.selectedCategory = category
                                        }
                                    }
                                }
                            }
                        }

                        // Session title
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Session title")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            TextField("Morning Run", text: $viewModel.title)
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(Color.bntInk)
                                .padding(16)
                                .background(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        // Duration (minutes) *
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Duration (minutes) *")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            HStack {
                                TextField("40", value: $viewModel.durationMinutes, format: .number)
                                    .keyboardType(.numberPad)
                                    .font(.subheadline.weight(.bold))
                                    .foregroundStyle(Color.bntInk)
                                    .contentTransition(.numericText())

                                Spacer()

                                InteractiveStepperChevrons(
                                    value: $viewModel.durationMinutes,
                                    step: 5,
                                    range: 5...300
                                )
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        // Calories burned (kcal)
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Calories burned (kcal)")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            HStack {
                                TextField("Leave blank if unknown", value: $viewModel.caloriesBurned, format: .number)
                                    .keyboardType(.numberPad)
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(Color.bntInk)
                                    .contentTransition(.numericText())

                                Spacer()

                                InteractiveStepperChevrons(
                                    value: caloriesBinding,
                                    step: 25,
                                    range: 0...3000
                                )
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 24)
                }

                // Bouton Save Activity
                Button {
                    Task {
                        if await viewModel.saveActivity() {
                            dismiss()
                        }
                    }
                } label: {
                    Text(viewModel.isSaving ? "Saving..." : "Save Activity")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(Color.bntInk)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(viewModel.canSave ? Color.bntGreen : Color.bntGreen.opacity(0.45))
                        .clipShape(Capsule())
                }
                .disabled(!viewModel.canSave)
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
            }
        }
    }
}

#Preview {
    LogActivityView()
}
