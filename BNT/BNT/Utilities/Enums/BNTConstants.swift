//
//  BNTConstants.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import SwiftUI

extension Color {
    // Main Background: RGB 227, 225, 214 (100%)
    static let bntBackground = Color(red: 227/255, green: 225/255, blue: 214/255)
    
    // Paper White - Input Field: RGB 247, 247, 247 (100%)
    static let bntInputBackground = Color(red: 247/255, green: 247/255, blue: 247/255)
    
    // Ink Black: RGB 24, 24, 24 (100%) & 66%
    static let bntInk = Color(red: 24/255, green: 24/255, blue: 24/255)
    static let bntInkMuted = Color(red: 24/255, green: 24/255, blue: 24/255).opacity(0.66)
    
    // Primary Action Green (Sage/Olive): RGB 156, 178, 85
    static let bntGreen = Color(red: 156/255, green: 178/255, blue: 85/255)
    static let bntGreenTabSelected = Color(red: 156/255, green: 178/255, blue: 85/255).opacity(0.70)
    static let bntGreenCardTint = Color(red: 156/255, green: 178/255, blue: 85/255).opacity(0.15)
    
    // Urgency / Activity Orange: RGB 249, 104, 0 (100%)
    static let bntOrange = Color(red: 249/255, green: 104/255, blue: 0/255)
}

enum HealthGoalType: String, CaseIterable, Identifiable {
    case loseWeight = "Lose Weight"
    case maintain = "Maintain"
    case buildMuscle = "Build Muscle"

    var id: String { rawValue }
    
    var displayTitle: String {
        switch self {
        case .loseWeight: return "Lose Weight"
        case .maintain: return "Maintain & Balance"
        case .buildMuscle: return "Build Muscle"
        }
    }
}

enum MealCategory: String, CaseIterable, Identifiable {
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    case snack = "Snack"

    var id: String { rawValue }
}

enum ActivityCategory: String, CaseIterable, Identifiable {
    case cardio = "Cardio"
    case strength = "Strength"
    case yoga = "Yoga"
    case walk = "Walk"

    var id: String { rawValue }
}
