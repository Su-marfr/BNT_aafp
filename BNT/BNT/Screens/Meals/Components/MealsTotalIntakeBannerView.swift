//
//  MealsTotalIntakeBannerView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct MealsTotalIntakeBannerView: View {
    let consumedCalories: Int
    let targetCalories: Int
    let proteinG: Int
    let carbsG: Int
    let fatG: Int

    var body: some View {
        HStack(spacing: 8) {
            VStack(alignment: .leading, spacing: 2) {
                Text("TOTAL INTAKE")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.white.opacity(0.75))

                Text("\(consumedCalories) / \(targetCalories) kcal")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }

            Spacer(minLength: 4)

            HStack(spacing: 6) {
                macroPill(text: "P \(proteinG)g", background: .bntGreen, foreground: .bntInk)
                macroPill(text: "C\(carbsG)g", background: .white.opacity(0.22), foreground: .white)
                macroPill(text: "F \(fatG)g", background: .bntOrange, foreground: .white)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.bntInk)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func macroPill(text: String, background: Color, foreground: Color) -> some View {
        Text(text)
            .font(.caption.weight(.bold))
            .foregroundStyle(foreground)
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    MealsTotalIntakeBannerView(
        consumedCalories: 1188,
        targetCalories: 2100,
        proteinG: 66,
        carbsG: 141,
        fatG: 46
    )
    .padding()
    .background(Color.bntBackground)
}
