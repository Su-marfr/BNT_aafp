//
//  NutritionService.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

final class NutritionService {
    private let webService: WebService

    init(webService: WebService = WebService()) {
        self.webService = webService
    }

    private func getToken() throws -> String {
        guard let token = try KeychainManager.read() else {
            throw APIError.unauthorized
        }
        return token
    }

    func fetchDailySummary(date: String? = nil) async throws -> DailySummaryModel {
        let token = try getToken()
        var query: [String: String]? = nil
        if let date { query = ["date": date] }

        return try await webService.apiCall(
            endpoint: "/summary/daily",
            method: .get,
            queryParams: query,
            responseType: DailySummaryModel.self,
            token: token
        )
    }

    func fetchFoods(search: String? = nil) async throws -> [FoodModel] {
        let token = try getToken()
        var query: [String: String]? = nil
        if let search, !search.isEmpty { query = ["search": search] }

        return try await webService.apiCall(
            endpoint: "/foods",
            method: .get,
            queryParams: query,
            responseType: [FoodModel].self,
            token: token
        )
    }

    func createCustomFood(dto: CreateFoodDTORequest) async throws -> FoodModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/foods",
            method: .post,
            responseType: FoodModel.self,
            body: dto,
            token: token
        )
    }

    func fetchMeals(date: String? = nil) async throws -> [MealModel] {
        let token = try getToken()
        var query: [String: String]? = nil
        if let date { query = ["date": date] }

        return try await webService.apiCall(
            endpoint: "/meals",
            method: .get,
            queryParams: query,
            responseType: [MealModel].self,
            token: token
        )
    }

    func createMeal(dto: CreateMealDTORequest) async throws -> MealModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/meals",
            method: .post,
            responseType: MealModel.self,
            body: dto,
            token: token
        )
    }

    func deleteMeal(id: UUID) async throws {
        let token = try getToken()
        try await webService.apiCallVoid(
            endpoint: "/meals/\(id.uuidString)",
            method: .delete,
            token: token
        )
    }
}
