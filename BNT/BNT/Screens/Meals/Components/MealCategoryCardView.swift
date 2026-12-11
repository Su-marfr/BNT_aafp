//
//  MealCategoryCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct MealCategoryCardView: View {
    let category: MealCategory
    let items: [MealItemModel]
    let totalCalories: Int
    let isExpanded: Bool
    let onToggleExpand: () -> Void
    let onAddTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 10) {
                Button(action: onToggleExpand) {
                    HStack(spacing: 8) {
                        Image(systemName: isExpanded ? "chevron.down" : "chevron.right")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                            .frame(width: 14)

                        Text(category.rawValue.capitalized)
                            .font(.title3.weight(.bold))
                            .foregroundStyle(Color.bntInk)

                        if !items.isEmpty {
                            Text("(\(items.count))")
                                .font(.subheadline)
                                .foregroundStyle(Color.bntInkMuted)
                        }
                    }
                }
                .buttonStyle(.plain)

                Spacer()

                if totalCalories > 0 {
                    Text("\(totalCalories) kcal")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color.bntInk)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.bntBackground)
                        .clipShape(Capsule())
                } else {
                    Text("0 kcal")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.bntInkMuted)
                        .padding(.trailing, 4)
                }

                Button(action: onAddTap) {
                    Image(systemName: "plus")
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(Color.bntInk)
                        .frame(width: 34, height: 34)
                        .background(Color.bntGreen)
                        .clipShape(Circle())
                }
            }
            .padding(16)

            if isExpanded && !items.isEmpty {
                Divider()
                    .padding(.horizontal, 16)

                VStack(spacing: 0) {
                    ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                        HStack(alignment: .center) {
                            VStack(alignment: .leading, spacing: 4) {
                                HStack(spacing: 4) {
                                    Text(item.foodName)
                                        .font(.subheadline.weight(.bold))
                                        .foregroundStyle(Color.bntInk)
                                    Text("· \(Int(item.quantityGrams.rounded()))g")
                                        .font(.caption)
                                        .foregroundStyle(Color.bntInkMuted)
                                }

                                Text("P \(item.proteins.formatted(.number.precision(.fractionLength(1))))g · C \(item.carbohydrates.formatted(.number.precision(.fractionLength(1))))g · \(item.fats.formatted(.number.precision(.fractionLength(1))))g")
                                    .font(.caption2)
                                    .foregroundStyle(Color.bntInkMuted)
                            }

                            Spacer()

                            Text("\(Int(item.calories.rounded())) kcal")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)

                        if index < items.count - 1 {
                            Divider()
                                .padding(.horizontal, 16)
                        }
                    }
                }
            }
        }
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 12) {
        MealCategoryCardView(
            category: .breakfast,
            items: [
                MealItemModel(id: UUID(), foodID: UUID(), foodName: "Rolled Oats", quantityGrams: 80, calories: 303, proteins: 10.6, carbohydrates: 54.2, fats: 5.2),
                MealItemModel(id: UUID(), foodID: UUID(), foodName: "0% Greek Yogurt", quantityGrams: 150, calories: 89, proteins: 15.5, carbohydrates: 5.4, fats: 0.6)
            ],
            totalCalories: 392,
            isExpanded: true,
            onToggleExpand: {},
            onAddTap: {}
        )
        MealCategoryCardView(
            category: .dinner,
            items: [],
            totalCalories: 0,
            isExpanded: false,
            onToggleExpand: {},
            onAddTap: {}
        )
    }
    .padding()
    .background(Color.bntBackground)
}
