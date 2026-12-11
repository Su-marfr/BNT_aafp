//
//  ActivityTypeStyle.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

enum WorkoutCategory: String, CaseIterable, Identifiable {
    case cardio = "Cardio"
    case strength = "Strength"
    case yoga = "Yoga"
    case walk = "Walk"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .cardio: return "waveform.path.ecg"
        case .strength: return "figure.strengthtraining.traditional"
        case .yoga: return "camera.macro"
        case .walk: return "shoeprints.fill"
        }
    }

    var subtitle: String {
        switch self {
        case .cardio: return "Running, cycling, swim"
        case .strength: return "Weights, resistance"
        case .yoga: return "Mobility, flow"
        case .walk: return "Brisk walk, steps"
        }
    }

    static func from(_ rawString: String) -> WorkoutCategory {
        WorkoutCategory.allCases.first {
            $0.rawValue.caseInsensitiveCompare(rawString) == .orderedSame
        } ?? .cardio
    }
}
