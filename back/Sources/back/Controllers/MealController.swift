//
//  MealController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct MealController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let meals = routes.grouped("meals")
        let protected = meals.grouped(JWTMiddleware())
        
        protected.get(use: index)
        protected.post(use: create)
        protected.delete(":id", use: delete)
        
        // Route Dashboard : GET /summary/daily
        routes.grouped(JWTMiddleware()).get("summary", "daily", use: dailySummary)
    }
    
    // GET /meals?date=2026-12-09 (ou sans paramètre pour tout l'historique)
    func index(req: Request) async throws -> [MealResponseDTO] {
        let payload = try req.auth.require(UserPayload.self)
        
        var query = MealModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .with(\.$items) { item in
                item.with(\.$food)
            }
        
        if let dateString = req.query[String.self, at: "date"] {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            formatter.timeZone = TimeZone(secondsFromGMT: 0)
            
            if let startOfDay = formatter.date(from: dateString),
               let endOfDay = Calendar(identifier: .gregorian).date(byAdding: .day, value: 1, to: startOfDay) {
                query = query
                    .filter(\.$mealDate >= startOfDay)
                    .filter(\.$mealDate < endOfDay)
            }
        }
        
        let meals = try await query.sort(\.$mealDate, .descending).all()
        
        return try meals.map { meal in
            let itemDTOs: [MealItemResponseDTO] = try meal.items.map { item in
                MealItemResponseDTO(
                    id: try item.requireID(),
                    foodID: item.$food.id,
                    foodName: item.food.name,
                    quantityGrams: item.quantityGrams,
                    calories: item.calories,
                    proteins: item.proteins,
                    carbohydrates: item.carbohydrates,
                    fats: item.fats
                )
            }
            
            return MealResponseDTO(
                id: try meal.requireID(),
                mealType: meal.mealType,
                mealDate: meal.mealDate,
                notes: meal.notes,
                totalCalories: itemDTOs.reduce(0) { $0 + $1.calories },
                totalProteins: itemDTOs.reduce(0) { $0 + $1.proteins },
                totalCarbohydrates: itemDTOs.reduce(0) { $0 + $1.carbohydrates },
                totalFats: itemDTOs.reduce(0) { $0 + $1.fats },
                items: itemDTOs
            )
        }
    }
    
    // POST /meals (calcul automatique des calories & macros par aliment)
    func create(req: Request) async throws -> MealResponseDTO {
        let payload = try req.auth.require(UserPayload.self)
        let dto = try req.content.decode(CreateMealRequestDTO.self)
        
        guard !dto.items.isEmpty else {
            throw Abort(.badRequest, reason: "A meal must contain at least one food item.")
        }
        
        let meal = MealModel(
            mealType: dto.mealType,
            mealDate: dto.mealDate ?? Date(),
            notes: dto.notes,
            userID: payload.id
        )
        try await meal.create(on: req.db)
        let mealID = try meal.requireID()
        
        var itemDTOs: [MealItemResponseDTO] = []
        
        for itemInput in dto.items {
            guard itemInput.quantityGrams > 0 else {
                throw Abort(.badRequest, reason: "Quantity must be greater than 0g.")
            }
            guard let food = try await FoodModel.find(itemInput.foodID, on: req.db) else {
                throw Abort(.notFound, reason: "Food item not found.")
            }
            
            let ratio = itemInput.quantityGrams / 100.0
            let cal = (food.caloriesPer100g * ratio * 10).rounded() / 10
            let prot = (food.proteinsPer100g * ratio * 10).rounded() / 10
            let carbs = (food.carbohydratesPer100g * ratio * 10).rounded() / 10
            let fats = (food.fatsPer100g * ratio * 10).rounded() / 10
            
            let mealItem = MealItemModel(
                quantityGrams: itemInput.quantityGrams,
                calories: cal,
                proteins: prot,
                carbohydrates: carbs,
                fats: fats,
                mealID: mealID,
                foodID: try food.requireID()
            )
            try await mealItem.create(on: req.db)
            
            itemDTOs.append(MealItemResponseDTO(
                id: try mealItem.requireID(),
                foodID: try food.requireID(),
                foodName: food.name,
                quantityGrams: itemInput.quantityGrams,
                calories: cal,
                proteins: prot,
                carbohydrates: carbs,
                fats: fats
            ))
        }
        
        return MealResponseDTO(
            id: mealID,
            mealType: meal.mealType,
            mealDate: meal.mealDate,
            notes: meal.notes,
            totalCalories: itemDTOs.reduce(0) { $0 + $1.calories },
            totalProteins: itemDTOs.reduce(0) { $0 + $1.proteins },
            totalCarbohydrates: itemDTOs.reduce(0) { $0 + $1.carbohydrates },
            totalFats: itemDTOs.reduce(0) { $0 + $1.fats },
            items: itemDTOs
        )
    }
    
    // DELETE /meals/:id
    func delete(req: Request) async throws -> HTTPStatus {
        let payload = try req.auth.require(UserPayload.self)
        
        guard let id = req.parameters.get("id", as: UUID.self) else {
            throw Abort(.badRequest, reason: "Invalid meal ID.")
        }
        
        guard let meal = try await MealModel.query(on: req.db)
            .filter(\.$id == id)
            .filter(\.$user.$id == payload.id)
            .first()
                else {
            throw Abort(.notFound, reason: "Meal not found.")
        }
        
        try await meal.delete(on: req.db)
        return .noContent
    }
    
    // GET /summary/daily?date=2026-12-09
    func dailySummary(req: Request) async throws -> DailySummaryResponseDTO {
        let payload = try req.auth.require(UserPayload.self)
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        
        let dateString = req.query[String.self, at: "date"] ?? formatter.string(from: Date())
        let startOfDay = formatter.date(from: dateString) ?? Calendar(identifier: .gregorian).startOfDay(for: Date())
        let endOfDay = Calendar(identifier: .gregorian).date(byAdding: .day, value: 1, to: startOfDay) ?? startOfDay.addingTimeInterval(86400)
        
        // 1. Objectifs de l'utilisateur
        let goal = try await GoalModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .first()
        
        // 2. Repas du jour
        let meals = try await MealModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .filter(\.$mealDate >= startOfDay)
            .filter(\.$mealDate < endOfDay)
            .with(\.$items)
            .all()
        
        let allItems = meals.flatMap { $0.items }
        let calConsumed = allItems.reduce(0) { $0 + $1.calories }
        let protConsumed = allItems.reduce(0) { $0 + $1.proteins }
        let carbsConsumed = allItems.reduce(0) { $0 + $1.carbohydrates }
        let fatsConsumed = allItems.reduce(0) { $0 + $1.fats }
        
        // 3. Activités du jour
        let activities = try await ActivityModel.query(on: req.db)
            .filter(\.$user.$id == payload.id)
            .filter(\.$activityDate >= startOfDay)
            .filter(\.$activityDate < endOfDay)
            .all()
        
        let minutesToday = activities.reduce(0) { $0 + $1.durationMinutes }
        let burnedToday = activities.reduce(0) { $0 + $1.caloriesBurned }
        
        return DailySummaryResponseDTO(
            date: dateString,
            caloriesConsumed: calConsumed,
            caloriesTarget: goal?.dailyCalorieTarget ?? 2000,
            proteinsConsumed: protConsumed,
            proteinsTarget: goal?.dailyProteinTargetG ?? 150,
            carbohydratesConsumed: carbsConsumed,
            carbohydratesTarget: goal?.dailyCarbohydrateTargetG ?? 220,
            fatsConsumed: fatsConsumed,
            fatsTarget: goal?.dailyFatTargetG ?? 65,
            activeMinutesToday: minutesToday,
            caloriesBurnedToday: burnedToday,
            weeklyDurationTarget: goal?.weeklyDurationMinutesTarget ?? 180
        )
    }
    
}
