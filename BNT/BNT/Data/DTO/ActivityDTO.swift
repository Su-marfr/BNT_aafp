//
//  ActivityDTO.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct CreateActivityDTORequest: Encodable {
    let activityType: String
    let title: String
    let durationMinutes: Int
    let caloriesBurned: Int?
    let activityDate: Date?
    let notes: String?
}
