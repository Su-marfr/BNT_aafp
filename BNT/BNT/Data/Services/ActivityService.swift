//
//  ActivityService.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

final class ActivityService {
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

    func fetchActivities(
        type: String? = nil,
        minDuration: Int? = nil,
        date: String? = nil
    ) async throws -> [ActivityModel] {
        let token = try getToken()
        var query: [String: String] = [:]
        if let type, !type.isEmpty, type != "All" { query["type"] = type }
        if let minDuration { query["minDuration"] = String(minDuration) }
        if let date { query["date"] = date }

        return try await webService.apiCall(
            endpoint: "/activities",
            method: .get,
            queryParams: query.isEmpty ? nil : query,
            responseType: [ActivityModel].self,
            token: token
        )
    }

    func createActivity(dto: CreateActivityDTORequest) async throws -> ActivityModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/activities",
            method: .post,
            responseType: ActivityModel.self,
            body: dto,
            token: token
        )
    }

    func deleteActivity(id: UUID) async throws {
        let token = try getToken()
        try await webService.apiCallVoid(
            endpoint: "/activities/\(id.uuidString)",
            method: .delete,
            token: token
        )
    }
}
