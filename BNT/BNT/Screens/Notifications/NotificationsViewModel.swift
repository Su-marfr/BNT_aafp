//
//  NotificationsViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

@Observable
final class NotificationsViewModel {
    private let profileService = UserProfileService()

    var notifications: [NotificationModel] = []
    var isLoading = false
    var errorMessage: String?

    var hasUnreadNotifications: Bool {
        notifications.contains { !$0.isRead }
    }

    func loadNotifications() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            notifications = try await profileService.fetchNotifications()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func markAsRead(_ notification: NotificationModel) async {
        guard !notification.isRead else { return }

        // Remplacement de l'instance immuable dans le tableau pour mise à jour immédiate de l'UI
        if let index = notifications.firstIndex(where: { $0.id == notification.id }) {
            notifications[index] = NotificationModel(
                id: notification.id,
                title: notification.title,
                message: notification.message,
                category: notification.category,
                isRead: true,
                createdAt: notification.createdAt
            )
        }

        do {
            let updated = try await profileService.markNotificationAsRead(id: notification.id)
            if let index = notifications.firstIndex(where: { $0.id == updated.id }) {
                notifications[index] = updated
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func markAllAsRead() async {
        let unreadIds = notifications.filter { !$0.isRead }.map(\.id)
        guard !unreadIds.isEmpty else { return }

        notifications = notifications.map { item in
            guard !item.isRead else { return item }
            return NotificationModel(
                id: item.id,
                title: item.title,
                message: item.message,
                category: item.category,
                isRead: true,
                createdAt: item.createdAt
            )
        }

        do {
            try await profileService.markAllNotificationsAsRead(ids: unreadIds)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
