//
//  HistoryLoggedMealsCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct HistoryLoggedMealsCardView: View {
    let meals: [MealModel]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("LOGGED MEALS (\(meals.count))")
                .font(.callout.weight(.bold))
                .foregroundStyle(Color.bntInk)

            if meals.isEmpty {
                Text("No meals logged on this date.")
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted)
                    .padding(.vertical, 6)
            } else {
                ForEach(meals) { meal in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(meal.mealType.capitalized)
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            Spacer()

                            Text("\(Int(meal.totalCalories.rounded())) kcal")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                        }

                        let summaryText = meal.items
                            .map { "\($0.foodName) (\(Int($0.quantityGrams.rounded()))g)" }
                            .joined(separator: ", ")

                        if !summaryText.isEmpty {
                            Text(summaryText)
                                .font(.caption)
                                .foregroundStyle(Color.bntInkMuted)
                                .fixedSize(horizontal: false, vertical: true)
                        }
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
    HistoryLoggedMealsCardView(
        meals: [
            MealModel(
                id: UUID(),
                mealType: "Breakfast",
                mealDate: .now,
                notes: nil,
                totalCalories: 499,
                totalProteins: 25,
                totalCarbohydrates: 65,
                totalFats: 10,
                items: [
                    MealItemModel(id: UUID(), foodID: UUID(), foodName: "Rolled Oats", quantityGrams: 80, calories: 303, proteins: 10.6, carbohydrates: 54.2, fats: 5.2),
                    MealItemModel(id: UUID(), foodID: UUID(), foodName: "0% Greek Yogurt", quantityGrams: 150, calories: 89, proteins: 15.5, carbohydrates: 5.4, fats: 0.6)
                ]
            )
        ]
    )
    .padding()
    .background(Color.bntBackground)
}
