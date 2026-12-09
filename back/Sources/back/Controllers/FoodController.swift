//
//  FoodController.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

struct FoodController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let foods = routes.grouped("foods")
        let protected = foods.grouped(JWTMiddleware())

        protected.get(use: index)
        protected.post(use: create)
    }

    // GET /foods?search=chicken
    func index(req: Request) async throws -> [FoodResponseDTO] {
        let payload = try req.auth.require(UserPayload.self)

        var query = FoodModel.query(on: req.db)
            .group(.or) { or in
                or.filter(\.$user.$id == nil)
                or.filter(\.$user.$id == payload.id)
            }

        if let search = req.query[String.self, at: "search"], !search.trimmingCharacters(in: .whitespaces).isEmpty {
            query = query.filter(\.$name, .custom("LIKE"), "%\(search)%")
        }

        let foods = try await query.sort(\.$name, .ascending).all()
        return try foods.map { try $0.convertToResponseDTO() }
    }

    // POST /foods (créer un aliment personnalisé)
    func create(req: Request) async throws -> FoodResponseDTO {
        let payload = try req.auth.require(UserPayload.self)
        let dto = try req.content.decode(CreateFoodRequestDTO.self)

        guard !dto.name.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw Abort(.badRequest, reason: "Food name is required.")
        }

        guard dto.caloriesPer100g >= 0,
              dto.proteinsPer100g >= 0,
              dto.carbohydratesPer100g >= 0,
              dto.fatsPer100g >= 0 else {
            throw Abort(.badRequest, reason: "Nutritional values must be positive.")
        }

        let food = FoodModel(
            name: dto.name.trimmingCharacters(in: .whitespaces),
            caloriesPer100g: dto.caloriesPer100g,
            proteinsPer100g: dto.proteinsPer100g,
            carbohydratesPer100g: dto.carbohydratesPer100g,
            fatsPer100g: dto.fatsPer100g,
            dataSource: "Custom",
            userID: payload.id
        )

        try await food.create(on: req.db)
        return try food.convertToResponseDTO()
    }
}
