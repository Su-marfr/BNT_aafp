//
//  MealsViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

@Observable
final class MealsViewModel {
    private let nutritionService = NutritionService()

    var meals: [MealModel] = []
    var summary: DailySummaryModel?
    var expandedCategories: Set<MealCategory> = [.breakfast, .lunch, .dinner]
    var selectedCategoryForLogging: MealCategory?

    var isLoading = false
    var errorMessage: String?

    var formattedDate: String {
        Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day())
    }

    func meals(for category: MealCategory) -> [MealModel] {
        meals.filter { $0.mealType.lowercased() == category.rawValue.lowercased() }
    }

    func items(for category: MealCategory) -> [MealItemModel] {
        meals(for: category).flatMap(\.items)
    }

    func totalCalories(for category: MealCategory) -> Int {
        let total = items(for: category).reduce(0.0) { $0 + $1.calories }
        return Int(total.rounded())
    }

    func toggleCategory(_ category: MealCategory) {
        if expandedCategories.contains(category) {
            expandedCategories.remove(category)
        } else {
            expandedCategories.insert(category)
        }
    }

    func loadMeals() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            async let fetchedMeals = nutritionService.fetchMeals()
            async let fetchedSummary = nutritionService.fetchDailySummary()
            let (mealsResult, summaryResult) = try await (fetchedMeals, fetchedSummary)

            let calendar = Calendar.current
            self.meals = mealsResult.filter { calendar.isDateInToday($0.mealDate) }
            self.summary = summaryResult
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
