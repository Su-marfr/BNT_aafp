//
//  MealsView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct MealsView: View {
    @State private var viewModel = MealsViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header : Meals + Date + Bouton + Log Meal
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Meals")
                                .font(.largeTitle.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                            Text(viewModel.formattedDate)
                                .font(.subheadline)
                                .foregroundStyle(Color.bntInkMuted)
                        }

                        Spacer()

                        Button {
                            viewModel.selectedCategoryForLogging = .breakfast
                        } label: {
                            Text("+ Log Meal")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                                .padding(.horizontal, 18)
                                .padding(.vertical, 12)
                                .background(Color.bntGreen)
                                .clipShape(Capsule())
                        }
                    }

                    // TOTAL INTAKE
                    MealsTotalIntakeBannerView(
                        consumedCalories: Int((viewModel.summary?.caloriesConsumed ?? 0).rounded()),
                        targetCalories: viewModel.summary?.caloriesTarget ?? 2100,
                        proteinG: Int((viewModel.summary?.proteinsConsumed ?? 0).rounded()),
                        carbsG: Int((viewModel.summary?.carbohydratesConsumed ?? 0).rounded()),
                        fatG: Int((viewModel.summary?.fatsConsumed ?? 0).rounded())
                    )

                    // Cartes par catégorie (Breakfast, Lunch, Dinner, Snack)
                    ForEach(MealCategory.allCases, id: \.self) { category in
                        MealCategoryCardView(
                            category: category,
                            items: viewModel.items(for: category),
                            totalCalories: viewModel.totalCalories(for: category),
                            isExpanded: viewModel.expandedCategories.contains(category),
                            onToggleExpand: {
                                withAnimation(.snappy(duration: 0.25)) {
                                    viewModel.toggleCategory(category)
                                }
                            },
                            onAddTap: {
                                viewModel.selectedCategoryForLogging = category
                            }
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 100)
            }
            .background(Color.bntBackground.ignoresSafeArea())
            .refreshable {
                await viewModel.loadMeals()
            }
            .task {
                await viewModel.loadMeals()
            }
            .sheet(item: $viewModel.selectedCategoryForLogging, onDismiss: {
                Task { await viewModel.loadMeals() }
            }) { category in
                LogMealView(initialCategory: category)
            }
        }
    }
}

#Preview {
    MealsView()
}
