//
//  UserModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class UserModel: Model, Content, @unchecked Sendable {
    static let schema = "users"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "first_name")
    var firstName: String

    @Field(key: "last_name")
    var lastName: String

    @Field(key: "email")
    var email: String

    @Field(key: "password_hash")
    var passwordHash: String

    @OptionalField(key: "height_cm")
    var heightCm: Double?

    @OptionalField(key: "current_weight_kg")
    var currentWeightKg: Double?

    @OptionalField(key: "health_goal")
    var healthGoal: String?
    // "Lose Weight", "Build Muscle", "Maintain"

    @OptionalField(key: "dietary_preferences")
    var dietaryPreferences: String?
    // Ex: "Vegetarian, Lactose-Free"

    init() {}

    init(
        id: UUID? = nil,
        firstName: String,
        lastName: String,
        email: String,
        passwordHash: String,
        heightCm: Double? = nil,
        currentWeightKg: Double? = nil,
        healthGoal: String? = "Maintain",
        dietaryPreferences: String? = nil
    ) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.passwordHash = passwordHash
        self.heightCm = heightCm
        self.currentWeightKg = currentWeightKg
        self.healthGoal = healthGoal
        self.dietaryPreferences = dietaryPreferences
    }
}

extension UserModel {
    func convertToResponseDTO() throws -> UserResponseDTO {
        return UserResponseDTO(
            id: try requireID(),
            firstName: firstName,
            lastName: lastName,
            email: email,
            heightCm: heightCm,
            currentWeightKg: currentWeightKg,
            healthGoal: healthGoal,
            dietaryPreferences: dietaryPreferences
        )
    }
}
