//
//  GoalController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct GoalController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let goals = routes.grouped("goals")
        let protected = goals.grouped(JWTMiddleware())

        protected.get("me", use: getMyGoals)
        protected.put("me", use: upsertMyGoals)
    }

    // GET /goals/me
    func getMyGoals(req: Request) async throws -> GoalResponseDTO {
        let payload = try req.auth.require(UserPayload.self)

        if let existingGoal = try await GoalModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .first() {
            return try existingGoal.convertToResponseDTO()
        }

        // Si l'utilisateur n'a pas encore configuré ses objectifs, on lui crée des valeurs par défaut
        let defaultGoal = GoalModel(userID: payload.id)
        try await defaultGoal.create(on: req.db)
        return try defaultGoal.convertToResponseDTO()
    }

    // PUT /goals/me
    func upsertMyGoals(req: Request) async throws -> GoalResponseDTO {
        let payload = try req.auth.require(UserPayload.self)
        let dto = try req.content.decode(UpsertGoalRequestDTO.self)

        guard let user = try await UserModel.find(payload.id, on: req.db) else {
            throw Abort(.notFound, reason: "User not found.")
        }

        guard dto.weeklySessionsTarget > 0,
              dto.weeklyDurationMinutesTarget > 0,
              dto.weeklyCaloriesBurnedTarget > 0 else {
            throw Abort(.badRequest, reason: "Weekly activity targets must be greater than 0.")
        }

        // Calcul des calories & macros (Auto BMR ou Custom)
        let finalCalories: Int
        let finalProtein: Int
        let finalCarbs: Int
        let finalFat: Int

        if dto.calculationMethod == "Auto (BMR)" {
            let weight = user.currentWeightKg ?? 70.0
            let height = user.heightCm ?? 170.0
            // Estimation simple BMR + facteur d'activité modéré
            var estimated = Int((10.0 * weight + 6.25 * height - 120.0) * 1.4)

            if user.healthGoal == "Lose Weight" {
                estimated -= 400
            } else if user.healthGoal == "Build Muscle" {
                estimated += 300
            }

            finalCalories = max(1200, estimated)
            // Répartition équilibrée 30% Protéines / 45% Glucides / 25% Lipides
            finalProtein = Int(Double(finalCalories) * 0.30 / 4.0)
            finalCarbs = Int(Double(finalCalories) * 0.45 / 4.0)
            finalFat = Int(Double(finalCalories) * 0.25 / 9.0)
        } else {
            guard let calories = dto.dailyCalorieTarget, calories >= 1000 else {
                throw Abort(.badRequest, reason: "Daily calorie target must be at least 1000 kcal.")
            }
            finalCalories = calories
            finalProtein = dto.dailyProteinTargetG ?? Int(Double(calories) * 0.30 / 4.0)
            finalCarbs = dto.dailyCarbohydrateTargetG ?? Int(Double(calories) * 0.45 / 4.0)
            finalFat = dto.dailyFatTargetG ?? Int(Double(calories) * 0.25 / 9.0)
        }

        if let existingGoal = try await GoalModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .first() {
            existingGoal.calculationMethod = dto.calculationMethod
            existingGoal.dailyCalorieTarget = finalCalories
            existingGoal.dailyProteinTargetG = finalProtein
            existingGoal.dailyCarbohydrateTargetG = finalCarbs
            existingGoal.dailyFatTargetG = finalFat
            existingGoal.weeklySessionsTarget = dto.weeklySessionsTarget
            existingGoal.weeklyDurationMinutesTarget = dto.weeklyDurationMinutesTarget
            existingGoal.weeklyCaloriesBurnedTarget = dto.weeklyCaloriesBurnedTarget

            try await existingGoal.update(on: req.db)
            return try existingGoal.convertToResponseDTO()
        } else {
            let newGoal = GoalModel(
                dailyCalorieTarget: finalCalories,
                dailyProteinTargetG: finalProtein,
                dailyCarbohydrateTargetG: finalCarbs,
                dailyFatTargetG: finalFat,
                calculationMethod: dto.calculationMethod,
                weeklySessionsTarget: dto.weeklySessionsTarget,
                weeklyDurationMinutesTarget: dto.weeklyDurationMinutesTarget,
                weeklyCaloriesBurnedTarget: dto.weeklyCaloriesBurnedTarget,
                userID: payload.id
            )
            try await newGoal.create(on: req.db)
            return try newGoal.convertToResponseDTO()
        }
    }
}
