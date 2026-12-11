//
//  HistoryViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

enum HistoryPeriodMode: String, CaseIterable, Identifiable {
    case week = "Week"
    case month = "Month"

    var id: String { rawValue }
}

@Observable
final class HistoryViewModel {
    private let nutritionService = NutritionService()
    private let activityService = ActivityService()

    var meals: [MealModel] = []
    var activities: [ActivityModel] = []

    var periodMode: HistoryPeriodMode = .week
    var selectedDate: Date = .now

    var isLoading = false
    var errorMessage: String?

    var selectedDayMeals: [MealModel] {
        let calendar = Calendar.current
        return meals.filter { calendar.isDate($0.mealDate, inSameDayAs: selectedDate) }
    }

    var selectedDayActivities: [ActivityModel] {
        let calendar = Calendar.current
        return activities.filter { calendar.isDate($0.activityDate, inSameDayAs: selectedDate) }
    }

    var totalCaloriesForSelectedDay: Int {
        let total = selectedDayMeals.reduce(0.0) { $0 + $1.totalCalories }
        return Int(total.rounded())
    }

    var totalMinutesForSelectedDay: Int {
        selectedDayActivities.reduce(0) { $0 + $1.durationMinutes }
    }

    var isoSelectedDate: String {
        selectedDate.formatted(.iso8601.year().month().day().dateSeparator(.dash))
    }

    var weekDays: [Date] {
        let calendar = Calendar.current
        return (-5...0).compactMap { offset in
            calendar.date(byAdding: .day, value: offset, to: selectedDate)
        }
    }

    var monthDays: [Date] {
        let calendar = Calendar.current
        guard let monthInterval = calendar.dateInterval(of: .month, for: selectedDate),
              let daysRange = calendar.range(of: .day, in: .month, for: selectedDate) else {
            return []
        }

        return daysRange.compactMap { day -> Date? in
            calendar.date(byAdding: .day, value: day - 1, to: monthInterval.start)
        }
    }

    func hasEntries(on date: Date) -> Bool {
        let calendar = Calendar.current
        let hasMeal = meals.contains { calendar.isDate($0.mealDate, inSameDayAs: date) }
        let hasWorkout = activities.contains { calendar.isDate($0.activityDate, inSameDayAs: date) }
        return hasMeal || hasWorkout
    }

    func loadHistory() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            async let fetchedMeals = nutritionService.fetchMeals()
            async let fetchedActivities = activityService.fetchActivities()
            let (mealsResult, activitiesResult) = try await (fetchedMeals, fetchedActivities)

            self.meals = mealsResult
            self.activities = activitiesResult
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
