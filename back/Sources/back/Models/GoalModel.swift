//
//  GoalModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class GoalModel: Model, Content, @unchecked Sendable {
    static let schema = "goals"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "daily_calorie_target")
    var dailyCalorieTarget: Int

    @Field(key: "daily_protein_target_g")
    var dailyProteinTargetG: Int

    @Field(key: "daily_carbohydrate_target_g")
    var dailyCarbohydrateTargetG: Int

    @Field(key: "daily_fat_target_g")
    var dailyFatTargetG: Int

    @Field(key: "calculation_method")
    var calculationMethod: String // "Auto (BMR)" ou "Custom"

    @Field(key: "weekly_sessions_target")
    var weeklySessionsTarget: Int

    @Field(key: "weekly_duration_minutes_target")
    var weeklyDurationMinutesTarget: Int

    @Field(key: "weekly_calories_burned_target")
    var weeklyCaloriesBurnedTarget: Int

    @Parent(key: "user_id")
    var user: UserModel

    init() {}

    init(
        id: UUID? = nil,
        dailyCalorieTarget: Int = 2000,
        dailyProteinTargetG: Int = 150,
        dailyCarbohydrateTargetG: Int = 220,
        dailyFatTargetG: Int = 65,
        calculationMethod: String = "Custom",
        weeklySessionsTarget: Int = 4,
        weeklyDurationMinutesTarget: Int = 180,
        weeklyCaloriesBurnedTarget: Int = 1500,
        userID: UUID
    ) {
        self.id = id
        self.dailyCalorieTarget = dailyCalorieTarget
        self.dailyProteinTargetG = dailyProteinTargetG
        self.dailyCarbohydrateTargetG = dailyCarbohydrateTargetG
        self.dailyFatTargetG = dailyFatTargetG
        self.calculationMethod = calculationMethod
        self.weeklySessionsTarget = weeklySessionsTarget
        self.weeklyDurationMinutesTarget = weeklyDurationMinutesTarget
        self.weeklyCaloriesBurnedTarget = weeklyCaloriesBurnedTarget
        self.$user.id = userID
    }
}

extension GoalModel {
    func convertToResponseDTO() throws -> GoalResponseDTO {
        return GoalResponseDTO(
            id: try requireID(),
            dailyCalorieTarget: dailyCalorieTarget,
            dailyProteinTargetG: dailyProteinTargetG,
            dailyCarbohydrateTargetG: dailyCarbohydrateTargetG,
            dailyFatTargetG: dailyFatTargetG,
            calculationMethod: calculationMethod,
            weeklySessionsTarget: weeklySessionsTarget,
            weeklyDurationMinutesTarget: weeklyDurationMinutesTarget,
            weeklyCaloriesBurnedTarget: weeklyCaloriesBurnedTarget
        )
    }
}
