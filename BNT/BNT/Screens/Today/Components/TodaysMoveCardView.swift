//
//  TodaysMoveCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct TodaysMoveCardView: View {
    let activeMinutes: Int
    let caloriesBurned: Int
    let targetLabel: String
    let activityPercentageInt: Int
    let sessionsCount: Int
    let onEditGoalsTap: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            FlameMascotView()
                .frame(width: 56, height: 56)
                .padding(8)
                .background(Color.bntBackground.opacity(0.65))
                .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 5) {
                //Today's Move + Edit goals >
                HStack(spacing: 6) {
                    Text("Today’s Move")
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(Color.bntInk)
                        .lineLimit(1)

                    Button(action: onEditGoalsTap) {
                        Text("Edit goals >")
                            .font(.caption.weight(.medium))
                            .foregroundStyle(Color.bntInkMuted)
                            .lineLimit(1)
                    }

                    Spacer(minLength: 0)
                }

                Text("\(activeMinutes) min · \(caloriesBurned) kcal burned")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color.bntInk)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                // Target + badge
                HStack(spacing: 6) {
                    Text("Target: \(targetLabel) (\(activityPercentageInt)%)")
                        .font(.caption)
                        .foregroundStyle(Color.bntInkMuted)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)

                    Spacer(minLength: 4)

                    Text("\(sessionsCount) \(sessionsCount > 1 ? "sessions" : "session")")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Color.bntOrange)
                        .lineLimit(1)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.bntOrange.opacity(0.12))
                        .clipShape(Capsule())
                }
            }
        }
        .padding(14)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    TodaysMoveCardView(
        activeMinutes: 45,
        caloriesBurned: 380,
        targetLabel: "450 kcal/day",
        activityPercentageInt: 84,
        sessionsCount: 1,
        onEditGoalsTap: {}
    )
    .padding()
    .background(Color.bntBackground)
}
