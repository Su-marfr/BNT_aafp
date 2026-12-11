//
//  LogActivityViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

@Observable
final class LogActivityViewModel {
    private let activityService = ActivityService()

    var selectedCategory: WorkoutCategory = .cardio
    var title: String = ""
    var durationMinutes: Int = 40
    var caloriesBurned: Int? = nil

    var isSaving = false
    var errorMessage: String?

    var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && durationMinutes > 0 && !isSaving
    }

    func saveActivity() async -> Bool {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty, durationMinutes > 0 else { return false }

        isSaving = true
        errorMessage = nil
        defer { isSaving = false }

        let dto = CreateActivityDTORequest(
            activityType: selectedCategory.rawValue,
            title: trimmedTitle,
            durationMinutes: durationMinutes,
            caloriesBurned: caloriesBurned,
            activityDate: .now,
            notes: nil
        )

        do {
            _ = try await activityService.createActivity(dto: dto)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
