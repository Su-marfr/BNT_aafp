//
//  NotificationModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct NotificationModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let title: String
    let message: String
    let category: String
    let isRead: Bool
    let createdAt: Date
}
