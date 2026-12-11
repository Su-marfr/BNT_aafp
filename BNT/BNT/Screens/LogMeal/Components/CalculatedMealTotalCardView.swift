//
//  CalculatedMealTotalCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct CalculatedMealTotalCardView: View {
    let totalCalories: Int
    let proteinG: Double
    let carbsG: Double
    let fatG: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Calculated meal total")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)

                Spacer()

                Text("\(totalCalories) kcal")
                    .font(.headline.weight(.bold))
                    .foregroundStyle(.white)
            }

            HStack(spacing: 14) {
                macroLabel(title: "Protein:", value: proteinG)
                macroLabel(title: "Carbs:", value: carbsG)
                macroLabel(title: "Fat:", value: fatG)
            }
        }
        .padding(16)
        .background(Color.bntGreen)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func macroLabel(title: String, value: Double) -> some View {
        HStack(spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(Color.bntInk.opacity(0.8))
            Text("\(value.formatted(.number.precision(.fractionLength(1))))g")
                .font(.caption.weight(.bold))
                .foregroundStyle(Color.bntInk)
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    CalculatedMealTotalCardView(totalCalories: 209, proteinG: 16.2, carbsG: 36.2, fatG: 0.7)
        .padding()
        .background(Color.bntBackground)
}
