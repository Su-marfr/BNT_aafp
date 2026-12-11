//
//  DailyIntakeCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//
import SwiftUI

struct DailyIntakeCardView: View {
    let summary: DailySummaryModel?
    let caloriePercentage: Double
    let caloriePercentageInt: Int
    let remainingCalories: Int
    let onEditGoalsTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Daily Intake")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(Color.bntInk)

                Spacer()

                Text("\(caloriePercentageInt)% filled")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(Color.bntInk)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 5)
                    .background(Color.bntGreen)
                    .clipShape(Capsule())

                Button(action: onEditGoalsTap) {
                    Text("Edit goals >")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(Color.bntInkMuted)
                }
            }

            HStack(spacing: 16) {
                ChameleonMascotView(progress: caloriePercentage)
                    .frame(width: 118, height: 118)
                    .padding(10)
                    .background(Color.bntBackground.opacity(0.65))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                VStack(alignment: .leading, spacing: 8) {
                    Text("Consumed today")
                        .font(.subheadline)
                        .foregroundStyle(Color.bntInkMuted)

                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("\(Int((summary?.caloriesConsumed ?? 0).rounded()))")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(Color.bntInk)
                        Text("/ \(summary?.caloriesTarget ?? 2000) kcal")
                            .font(.subheadline)
                            .foregroundStyle(Color.bntInkMuted)
                    }

                    Text("Remaining: \(remainingCalories) kcal")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.bntInk)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.bntBackground)
                        .clipShape(Capsule())
                }
            }

            HStack(spacing: 5) {
                MacroMiniCardView(
                    title: "Protein",
                    consumed: summary?.proteinsConsumed ?? 0,
                    target: summary?.proteinsTarget ?? 120,
                    barColor: .bntGreen
                )
                .lineLimit(1)
                MacroMiniCardView(
                    title: "Carbs",
                    consumed: summary?.carbohydratesConsumed ?? 0,
                    target: summary?.carbohydratesTarget ?? 240,
                    barColor: .bntInk
                )
                MacroMiniCardView(
                    title: "Fat",
                    consumed: summary?.fatsConsumed ?? 0,
                    target: summary?.fatsTarget ?? 65,
                    barColor: .bntOrange
                )
            }
        }
        .padding(18)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    DailyIntakeCardView(
        summary: DailySummaryModel(
            date: "2026-12-07",
            caloriesConsumed: 1188,
            caloriesTarget: 2100,
            proteinsConsumed: 66,
            proteinsTarget: 120,
            carbohydratesConsumed: 141,
            carbohydratesTarget: 240,
            fatsConsumed: 46,
            fatsTarget: 65,
            activeMinutesToday: 45,
            caloriesBurnedToday: 380,
            weeklyDurationTarget: 150
        ),
        caloriePercentage: 0.57,
        caloriePercentageInt: 57,
        remainingCalories: 912,
        onEditGoalsTap: {}
    )
    .padding()
    .background(Color.bntBackground)
}
