//
//  ActivityResponseDTO.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Vapor

struct ActivityResponseDTO: Content {
    let id: UUID
    let activityType: String
    let title: String
    let durationMinutes: Int
    let caloriesBurned: Int
    let activityDate: Date
    let notes: String?
}
