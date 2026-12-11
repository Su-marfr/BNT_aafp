//
//  HistoryLoggedWorkoutsCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct HistoryLoggedWorkoutsCardView: View {
    let workouts: [ActivityModel]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("LOGGED WORKOUTS (\(workouts.count))")
                .font(.callout.weight(.bold))
                .foregroundStyle(Color.bntOrange)

            if workouts.isEmpty {
                Text("No workouts logged on this date.")
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted)
                    .padding(.vertical, 6)
            } else {
                ForEach(workouts) { workout in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text("\(workout.title) (\(workout.activityType))")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                                .lineLimit(1)

                            Spacer()

                            if workout.caloriesBurned > 0 {
                                Text("\(workout.caloriesBurned) kcal")
                                    .font(.subheadline.weight(.bold))
                                    .foregroundStyle(Color.bntOrange)
                            } else {
                                Text("Not logged")
                                    .font(.caption)
                                    .foregroundStyle(Color.bntInkMuted)
                            }
                        }

                        Text("Duration \(workout.durationMinutes) min")
                            .font(.caption)
                            .foregroundStyle(Color.bntInkMuted)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.bntBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    HistoryLoggedWorkoutsCardView(
        workouts: [
            ActivityModel(
                id: UUID(),
                activityType: "Cardio",
                title: "Morning Run",
                durationMinutes: 45,
                caloriesBurned: 380,
                activityDate: .now,
                notes: nil
            )
        ]
    )
    .padding()
    .background(Color.bntBackground)
}
