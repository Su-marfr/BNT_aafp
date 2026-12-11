//
//  SelectedMealItemsCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct SelectedMealItemsCardView: View {
    let items: [DraftMealItem]
    let onDelete: (DraftMealItem) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Selected items (\(items.count))")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(Color.bntInk)

            if items.isEmpty {
                Text("Tap + Add below to build your meal.")
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted)
                    .padding(.vertical, 6)
            } else {
                ForEach(items) { item in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("\(item.food.name) (\(Int(item.quantityGrams.rounded()))g)")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)

                            Text("\(Int(item.calories.rounded())) kcal · P: \(item.proteins.formatted(.number.precision(.fractionLength(1))))g C: \(item.carbohydrates.formatted(.number.precision(.fractionLength(1))))g F: \(item.fats.formatted(.number.precision(.fractionLength(1))))g")
                                .font(.caption2)
                                .foregroundStyle(Color.bntInkMuted)
                        }

                        Spacer()

                        Button {
                            withAnimation(.snappy(duration: 0.2)) {
                                onDelete(item)
                            }
                        } label: {
                            Image(systemName: "trash")
                                .font(.body.weight(.semibold))
                                .foregroundStyle(Color.bntOrange)
                                .frame(width: 36, height: 36)
                        }
                    }
                    .padding(12)
                    .background(Color.bntBackground.opacity(0.65))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    SelectedMealItemsCardView(
        items: [
            DraftMealItem(
                food: FoodModel(
                    id: UUID(),
                    name: "Cooked Green Lentils",
                    caloriesPer100g: 116,
                    proteinsPer100g: 9.0,
                    carbohydratesPer100g: 20.1,
                    fatsPer100g: 0.4,
                    isCustom: false
                ),
                quantityGrams: 180
            )
        ],
        onDelete: { _ in }
    )
    .padding()
    .background(Color.bntBackground)
}
