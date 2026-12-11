//
//  GoalsViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

enum CalorieCalculationMode: String, CaseIterable {
    case auto = "Auto (BMR)"
    case custom = "Custom"
}

@Observable
final class GoalsViewModel {
    private let profileService = UserProfileService()

    var goalType: HealthGoalType = .maintain
    var calculationMode: CalorieCalculationMode = .auto

    var dailyCalorieTarget: Int = 2172
    var dailyProteinTargetG: Int = 120
    var dailyCarbohydrateTargetG: Int = 240
    var dailyFatTargetG: Int = 65

    var weeklySessionsTarget: Int = 4
    var dailyBurnedCaloriesTarget: Int = 450
    var sessionDurationMinutesTarget: Int = 45

    var weightKg: Int?
    var heightCm: Int?
    var ageYears: Int?

    var isLoading = false
    var isSaving = false
    var errorMessage: String?

    var bmrMetricsLabel: String {
        if let weight = weightKg, let height = heightCm {
            return "(\(weight)kg, \(height)cm)"
        }
        return "(Profile metrics)"
    }

    var bmrDescriptionText: String {
        if let age = ageYears {
            return "Calculated from your age (\(age) yrs), height, weight, and activity level."
        }
        return "Calculated from your age, height, weight, and activity level."
    }

    func loadGoal() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            async let fetchedGoal = profileService.fetchGoal()
            async let fetchedUser = profileService.fetchProfile()
            let (goal, user) = try await (fetchedGoal, fetchedUser)

            if let matchedType = HealthGoalType(rawValue: goal.goalType) {
                self.goalType = matchedType
            }
            self.dailyCalorieTarget = goal.dailyCalorieTarget
            self.dailyProteinTargetG = goal.dailyProteinTargetG
            self.dailyCarbohydrateTargetG = goal.dailyCarbohydrateTargetG
            self.dailyFatTargetG = goal.dailyFatTargetG
            self.weeklySessionsTarget = goal.weeklySessionsTarget

            if goal.weeklySessionsTarget > 0, goal.weeklyDurationMinutesTarget > 0 {
                self.sessionDurationMinutesTarget = goal.weeklyDurationMinutesTarget / goal.weeklySessionsTarget
            }

            if let weight = user.currentWeightKg { self.weightKg = Int(weight.rounded()) }
            if let height = user.heightCm { self.heightCm = Int(height.rounded()) }
            self.ageYears = user.age
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func saveGoal() async -> Bool {
        isSaving = true
        errorMessage = nil
        defer { isSaving = false }

        let totalWeeklyDuration = weeklySessionsTarget * sessionDurationMinutesTarget

        let dto = UpdateGoalDTORequest(
            goalType: goalType.rawValue,
            dailyCalorieTarget: calculationMode == .custom ? dailyCalorieTarget : nil,
            dailyProteinTargetG: calculationMode == .custom ? dailyProteinTargetG : nil,
            dailyCarbohydrateTargetG: calculationMode == .custom ? dailyCarbohydrateTargetG : nil,
            dailyFatTargetG: calculationMode == .custom ? dailyFatTargetG : nil,
            weeklyDurationMinutesTarget: totalWeeklyDuration,
            weeklySessionsTarget: weeklySessionsTarget
        )

        do {
            _ = try await profileService.updateGoal(dto: dto)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
