//
//  CreateActivityRequestDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct CreateActivityRequestDTO: Content {
    let activityType: String
    let title: String
    let durationMinutes: Int
    let caloriesBurned: Int?
    // Si nil, le backend calcule automatiquement une estimation
    let activityDate: Date?
    let notes: String?
}
