//
//  ProfileViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

enum HealthGoalOption: String, CaseIterable, Identifiable {
    case maintain = "Maintain & Balance"
    case loseWeight = "Lose Weight"
    case buildMuscle = "Build Muscle"
    case endurance = "Improve Endurance"

    var id: String { rawValue }
}

enum DietTypeOption: String, CaseIterable, Identifiable {
    case omnivore = "Omnivore"
    case vegetarian = "Vegetarian"
    case vegan = "Vegan"
    case pescatarian = "Pescatarian"
    case keto = "Keto"

    var id: String { rawValue }
}

@Observable
final class ProfileViewModel {
    private let profileService = UserProfileService()

    private var originalUser: UserModel?

    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var heightCm: Int = 170
    var weightKg: Int = 64
    var healthGoal: String = HealthGoalOption.maintain.rawValue

    var isLoading = false
    var isSaving = false
    var errorMessage: String?

    var hasUnsavedChanges: Bool {
        guard let original = originalUser else { return false }
        let origHeight = Int((original.heightCm ?? 170).rounded())
        let origWeight = Int((original.currentWeightKg ?? 64).rounded())

        return firstName.trimmingCharacters(in: .whitespacesAndNewlines) != original.firstName
            || lastName.trimmingCharacters(in: .whitespacesAndNewlines) != original.lastName
            || heightCm != origHeight
            || weightKg != origWeight
            || healthGoal != original.healthGoal
    }

    func loadProfile() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let user = try await profileService.fetchProfile()
            applyUser(user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func applyUser(_ user: UserModel) {
        self.originalUser = user
        self.firstName = user.firstName
        self.lastName = user.lastName
        self.email = user.email
        self.heightCm = Int((user.heightCm ?? 170).rounded())
        self.weightKg = Int((user.currentWeightKg ?? 64).rounded())
        self.healthGoal = user.healthGoal.isEmpty ? HealthGoalOption.maintain.rawValue : user.healthGoal
    }

    func discardChanges() {
        guard let original = originalUser else { return }
        applyUser(original)
    }

    func saveChanges() async {
        guard hasUnsavedChanges else { return }
        isSaving = true
        errorMessage = nil
        defer { isSaving = false }

        let dto = UpdateProfileDTORequest(
            firstName: firstName.trimmingCharacters(in: .whitespacesAndNewlines),
            lastName: lastName.trimmingCharacters(in: .whitespacesAndNewlines),
            healthGoal: healthGoal,
            currentWeightKg: Double(weightKg),
            targetWeightKg: originalUser?.targetWeightKg,
            heightCm: Double(heightCm),
            age: originalUser?.age,
            biologicalSex: originalUser?.biologicalSex,
            activityLevel: originalUser?.activityLevel
        )

        do {
            let updatedUser = try await profileService.updateProfile(dto: dto)
            applyUser(updatedUser)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
