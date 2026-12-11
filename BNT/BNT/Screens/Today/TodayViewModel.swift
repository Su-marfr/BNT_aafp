//
//  TodayViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

enum TodaySheet: Identifiable {
    case goals
    case notifications
    case logMeal
    case logActivity

    var id: Self { self }
}

@Observable
final class TodayViewModel {
    private let nutritionService = NutritionService()
    private let activityService = ActivityService()
    private let profileService = UserProfileService()

    var summary: DailySummaryModel?
    var user: UserModel?
    var unreadNotificationsCount: Int = 0
    var latestReminderTitle: String?
    var todaySessionsCount: Int = 0
    var activeSheet: TodaySheet?

    var isLoading = false
    var errorMessage: String?

    var caloriePercentage: Double {
        guard let summary, summary.caloriesTarget > 0 else { return 0 }
        return summary.caloriesConsumed / Double(summary.caloriesTarget)
    }

    var caloriePercentageInt: Int {
        Int((caloriePercentage * 100).rounded())
    }

    var remainingCalories: Int {
        guard let summary else { return 0 }
        return max(0, summary.caloriesTarget - Int(summary.caloriesConsumed.rounded()))
    }

    var activityPercentageInt: Int {
        guard let summary, summary.weeklyDurationTarget > 0 else { return 0 }
        return Int(((Double(summary.activeMinutesToday) / Double(summary.weeklyDurationTarget)) * 100).rounded())
    }

    func loadDashboard(authService: AuthService) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            async let fetchedSummary = nutritionService.fetchDailySummary()
            async let fetchedUser = profileService.fetchProfile()
            async let fetchedNotifications = profileService.fetchNotifications()
            async let fetchedActivities = activityService.fetchActivities()

            let (summaryResult, userResult, notificationsResult, activitiesResult) = try await (
                fetchedSummary,
                fetchedUser,
                fetchedNotifications,
                fetchedActivities
            )

            self.summary = summaryResult
            self.user = userResult
            authService.currentUser = userResult

            let unread = notificationsResult.filter { !$0.isRead }
            self.unreadNotificationsCount = unread.count
            self.latestReminderTitle = unread.first?.message

            let calendar = Calendar.current
            self.todaySessionsCount = activitiesResult.filter {
                calendar.isDateInToday($0.activityDate)
            }.count
        } catch {
            authService.handleError(error)
            errorMessage = error.localizedDescription
        }
    }
}
