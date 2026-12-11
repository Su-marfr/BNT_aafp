//
//  ActivityHistoryRowCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ActivityHistoryRowCardView: View {
    let activity: ActivityModel

    private var category: WorkoutCategory {
        WorkoutCategory.from(activity.activityType)
    }

    private var isoDateString: String {
        activity.activityDate.formatted(.iso8601.year().month().day().dateSeparator(.dash))
    }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: category.iconName)
                .font(.body.weight(.semibold))
                .foregroundStyle(Color.bntGreen)
                .frame(width: 44, height: 44)
                .background(Color.bntInk)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 8) {
                    Text(activity.title)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(Color.bntInk)
                        .lineLimit(1)

                    Text(category.rawValue)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(Color.bntInkMuted)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.bntBackground)
                        .clipShape(Capsule())
                }

                HStack(spacing: 4) {
                    Text(isoDateString)
                        .foregroundStyle(Color.bntInkMuted)
                    Text("·")
                        .foregroundStyle(Color.bntInkMuted)
                    Text("\(activity.durationMinutes)min")
                        .fontWeight(.bold)
                        .foregroundStyle(Color.bntInk)
                }
                .font(.caption)
            }

            Spacer(minLength: 4)

            if activity.caloriesBurned > 0 {
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(activity.caloriesBurned) kcal")
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(Color.bntOrange)

                    Text("burned")
                        .font(.caption2)
                        .foregroundStyle(Color.bntInkMuted)
                }
            } else {
                Text("Not logged")
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted)
            }
        }
        .padding(14)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 10) {
        ActivityHistoryRowCardView(
            activity: ActivityModel(
                id: UUID(),
                activityType: "Cardio",
                title: "Morning Run",
                durationMinutes: 45,
                caloriesBurned: 380,
                activityDate: .now,
                notes: nil
            )
        )
        ActivityHistoryRowCardView(
            activity: ActivityModel(
                id: UUID(),
                activityType: "Walk",
                title: "Park Walk",
                durationMinutes: 40,
                caloriesBurned: 0,
                activityDate: .now.addingTimeInterval(-86400 * 3),
                notes: nil
            )
        )
    }
    .padding()
    .background(Color.bntBackground)
}
