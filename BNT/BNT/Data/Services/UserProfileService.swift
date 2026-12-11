//
//  UserProfileService.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

final class UserProfileService {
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

    func fetchProfile() async throws -> UserModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/users/me",
            method: .get,
            responseType: UserModel.self,
            token: token
        )
    }

    func updateProfile(dto: UpdateProfileDTORequest) async throws -> UserModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/users/me",
            method: .put,
            responseType: UserModel.self,
            body: dto,
            token: token
        )
    }

    func fetchGoal() async throws -> GoalModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/goals/me",
            method: .get,
            responseType: GoalModel.self,
            token: token
        )
    }

    func updateGoal(dto: UpdateGoalDTORequest) async throws -> GoalModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/goals/me",
            method: .put,
            responseType: GoalModel.self,
            body: dto,
            token: token
        )
    }

    func fetchNotifications() async throws -> [NotificationModel] {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/notifications",
            method: .get,
            responseType: [NotificationModel].self,
            token: token
        )
    }

    func markNotificationAsRead(id: UUID) async throws -> NotificationModel {
        let token = try getToken()
        return try await webService.apiCall(
            endpoint: "/notifications/\(id.uuidString)/read",
            method: .patch,
            responseType: NotificationModel.self,
            token: token
        )
    }
    
    func markAllNotificationsAsRead(ids: [UUID]) async throws {
            for id in ids {
                _ = try await markNotificationAsRead(id: id)
            }
        }
}
