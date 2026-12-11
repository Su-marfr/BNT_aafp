//
//  MoveViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

enum ActivityDurationFilter: String, CaseIterable, Identifiable {
    case any = "Any"
    case min15 = "15+ min"
    case min30 = "30+ min"
    case min45 = "45+ min"
    case min60 = "60+ min"

    var id: String { rawValue }

    var minMinutes: Int? {
        switch self {
        case .any: return nil
        case .min15: return 15
        case .min30: return 30
        case .min45: return 45
        case .min60: return 60
        }
    }
}

enum ActivitySortOption: String, CaseIterable, Identifiable {
    case dateDesc = "Date ↓"
    case dateAsc = "Date ↑"
    case durationDesc = "Duration ↓"
    case caloriesDesc = "Calories ↓"

    var id: String { rawValue }
}

@Observable
final class MoveViewModel {
    private let activityService = ActivityService()

    var activities: [ActivityModel] = []
    var selectedCategoryFilter: String = "All"
    var durationFilter: ActivityDurationFilter = .any
    var filterByDate: Bool = false
    var selectedDate: Date = .now
    var sortOption: ActivitySortOption = .dateDesc

    var showLogActivitySheet = false
    var isLoading = false
    var errorMessage: String?

    let categoryFilters = ["All", "Cardio", "Strength", "Yoga", "Walk"]

    var displayedActivities: [ActivityModel] {
        var result = activities

        if selectedCategoryFilter != "All" {
            result = result.filter {
                $0.activityType.caseInsensitiveCompare(selectedCategoryFilter) == .orderedSame
            }
        }

        if let minMinutes = durationFilter.minMinutes {
            result = result.filter { $0.durationMinutes >= minMinutes }
        }

        if filterByDate {
            let calendar = Calendar.current
            result = result.filter { calendar.isDate($0.activityDate, inSameDayAs: selectedDate) }
        }

        switch sortOption {
        case .dateDesc:
            return result.sorted { $0.activityDate > $1.activityDate }
        case .dateAsc:
            return result.sorted { $0.activityDate < $1.activityDate }
        case .durationDesc:
            return result.sorted { $0.durationMinutes > $1.durationMinutes }
        case .caloriesDesc:
            return result.sorted { $0.caloriesBurned > $1.caloriesBurned }
        }
    }

    func loadActivities() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            activities = try await activityService.fetchActivities()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
