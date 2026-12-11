//
//  ProfileBodyGoalCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ProfileBodyGoalCardView: View {
    @Binding var heightCm: Int
    @Binding var weightKg: Int
    @Binding var healthGoal: String

    var body: some View {
        VStack(spacing: 14) {
         //Height + Weight
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Height (cm)")
                        .font(.callout.weight(.semibold))
                        .foregroundStyle(Color.bntInkMuted)

                    HStack {
                        Text("\(heightCm)")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                            .contentTransition(.numericText())

                        Spacer()

                        InteractiveStepperChevrons(
                            value: $heightCm,
                            step: 1,
                            range: 120...230
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Weight (kg)")
                        .font(.callout.weight(.semibold))
                        .foregroundStyle(Color.bntInkMuted)

                    HStack {
                        Text("\(weightKg)")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                            .contentTransition(.numericText())

                        Spacer()

                        InteractiveStepperChevrons(
                            value: $weightKg,
                            step: 1,
                            range: 35...250
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            Divider()

            // Health Goal
            HStack {
                Text("Health Goal")
                    .font(.callout.weight(.semibold))
                    .foregroundStyle(Color.bntInkMuted)

                Spacer()

                Menu {
                    ForEach(HealthGoalOption.allCases) { option in
                        Button(option.rawValue) {
                            healthGoal = option.rawValue
                        }
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text(healthGoal)
                            .font(.headline.weight(.bold))
                            .foregroundStyle(Color.bntInk)

                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(Color.bntInkMuted)
                    }
                }
            }
        }
        .padding(16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    ProfileBodyGoalCardView(
        heightCm: .constant(170),
        weightKg: .constant(64),
        healthGoal: .constant("Maintain & Balance")
    )
    .padding()
    .background(Color.bntBackground)
}
