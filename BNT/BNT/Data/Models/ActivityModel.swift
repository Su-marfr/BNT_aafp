//
//  ActivityModel.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct ActivityModel: Decodable, Identifiable, Hashable {
    let id: UUID
    let activityType: String // "Cardio", "Strength", "Yoga", "Walk"
    let title: String
    let durationMinutes: Int
    let caloriesBurned: Int
    let activityDate: Date
    let notes: String?
}
