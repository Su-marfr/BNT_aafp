//
//  NotificationResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct NotificationResponseDTO: Content {
    let id: UUID
    let title: String
    let message: String
    let category: String
    let isRead: Bool
    let createdAt: Date
}
