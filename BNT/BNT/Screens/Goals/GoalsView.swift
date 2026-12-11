//
//  GoalsView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct GoalsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = GoalsViewModel()
    
    var body: some View {
        ZStack {
            Color.bntBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    // Header avec bouton retour <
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
                        
                        Text("Goals Setup")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                        
                        Spacer()
                        
                        Color.clear.frame(width: 40, height: 40)
                    }
                    
                    // Carte Daily Calorie Target
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Daily Calorie Target")
                                .font(.title3.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                            Text("Automatic BMR calculation or custom target")
                                .font(.caption)
                                .foregroundStyle(Color.bntInkMuted)
                        }
                        
                        // Segmented Auto (BMR) / Custom
                        HStack(spacing: 0) {
                            ForEach(CalorieCalculationMode.allCases, id: \.self) { mode in
                                let isSelected = viewModel.calculationMode == mode
                                Button {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        viewModel.calculationMode = mode
                                    }
                                } label: {
                                    Text(mode.rawValue)
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundStyle(isSelected ? .white : Color.bntInkMuted)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(isSelected ? Color.bntInk : Color.clear)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                }
                            }
                        }
                        .padding(4)
                        .background(Color.bntBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        
                        // Encadré vert clair BMR x Activity
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(alignment: .center) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(viewModel.calculationMode == .auto ? "BMR x Activity" : "Custom Target")
                                        .font(.subheadline.weight(.bold))
                                        .foregroundStyle(Color.bntInk)
                                    Text(viewModel.bmrMetricsLabel)
                                        .font(.subheadline.weight(.bold))
                                        .foregroundStyle(Color.bntInk)
                                }
                                
                                Spacer()
                                
                                if viewModel.calculationMode == .auto {
                                    Text("\(viewModel.dailyCalorieTarget) kcal/d")
                                        .font(.title3.weight(.bold))
                                        .foregroundStyle(Color.bntInk)
                                } else {
                                    HStack(spacing: 4) {
                                        TextField("2100", value: $viewModel.dailyCalorieTarget, format: .number)
                                            .keyboardType(.numberPad)
                                            .multilineTextAlignment(.trailing)
                                            .font(.title3.weight(.bold))
                                            .frame(width: 80)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(.white)
                                            .clipShape(RoundedRectangle(cornerRadius: 8))
                                        Text("kcal/d")
                                            .font(.subheadline.weight(.bold))
                                    }
                                }
                            }
                            
                            Text(viewModel.bmrDescriptionText)
                                .font(.caption)
                                .foregroundStyle(Color.bntInkMuted)
                        }
                        .padding(14)
                        .background(Color.bntGreenCardTint)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.bntGreen, lineWidth: 1)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        
                        // 3 champs Macros
                        HStack(spacing: 10) {
                            GoalMacroInputBox(title: "Protein(g)", value: $viewModel.dailyProteinTargetG)
                            GoalMacroInputBox(title: "Carbs(g)", value: $viewModel.dailyCarbohydrateTargetG)
                            GoalMacroInputBox(title: "Fat(g)", value: $viewModel.dailyFatTargetG)
                        }
                        .disabled(viewModel.calculationMode == .auto)
                        .opacity(viewModel.calculationMode == .auto ? 0.85 : 1.0)
                    }
                    .padding(18)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    
                    // Carte Weekly Activity Goal
                    VStack(alignment: .leading, spacing: 14) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Weekly Activity Goal")
                                .font(.title3.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                            Text("Workout frequency, calories burned & session duration")
                                .font(.caption)
                                .foregroundStyle(Color.bntInkMuted)
                        }
                        
                        GoalActivityRow(
                            title: "Weekly frequency",
                            subtitle: "Workout per week",
                            unit: "/wk",
                            value: $viewModel.weeklySessionsTarget
                        )
                        
                        GoalActivityRow(
                            title: "Burned calories",
                            subtitle: "Daily activity target",
                            unit: "kcal",
                            value: $viewModel.dailyBurnedCaloriesTarget
                        )
                        
                        GoalActivityRow(
                            title: "Session duration",
                            subtitle: "Target per workout",
                            unit: "min",
                            value: $viewModel.sessionDurationMinutesTarget
                        )
                    }
                    .padding(18)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.white)
                            .padding(10)
                            .frame(maxWidth: .infinity)
                            .background(Color.bntOrange)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    
                    Button {
                        Task {
                            if await viewModel.saveGoal() {
                                dismiss()
                            }
                        }
                    } label: {
                        LabelButton(label: viewModel.isSaving ? "Saving..." : "Save Goal")
                    }
                    .disabled(viewModel.isSaving)
                    .padding(.bottom, 24)
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
            }
        }
        .task {
            await viewModel.loadGoal()
        }
    }
}

#Preview {
    GoalsView()
}
