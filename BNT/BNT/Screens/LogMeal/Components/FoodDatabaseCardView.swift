//
//  FoodDatabaseCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//
import SwiftUI

struct FoodDatabaseCardView: View {
    @Binding var searchQuery: String
    let foods: [FoodModel]
    let onAddFood: (FoodModel) -> Void
    let onCustomFoodTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Food database")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)

                Spacer()

                Button(action: onCustomFoodTap) {
                    Text("+ Custom food")
                        .font(.caption.weight(.bold))
                        .underline()
                        .foregroundStyle(Color.bntOrange)
                }
            }

            // Barre de recherche fixe
            HStack(spacing: 8) {
                TextField("Search food(e.g., Quinoa, Egg, Tofu..)", text: $searchQuery)
                    .font(.subheadline)
                    .foregroundStyle(Color.bntInk)

                if !searchQuery.isEmpty {
                    Button {
                        searchQuery = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(Color.bntInkMuted)
                    }
                } else {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(Color.bntInkMuted)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color.bntBackground.opacity(0.75))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            // Liste scrollable interne
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(foods) { food in
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(food.name)
                                    .font(.subheadline.weight(.bold))
                                    .foregroundStyle(Color.bntInk)
                                Text("100g · \(Int(food.caloriesPer100g.rounded())) kcal")
                                    .font(.caption)
                                    .foregroundStyle(Color.bntInkMuted)
                            }

                            Spacer()

                            Button {
                                withAnimation(.snappy(duration: 0.2)) {
                                    onAddFood(food)
                                }
                            } label: {
                                Text("+ Add")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(Color.bntInk)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 7)
                                    .background(Color.bntGreen)
                                    .clipShape(Capsule())
                            }
                        }
                        .padding(.vertical, 8)

                        if food.id != foods.last?.id {
                            Divider()
                        }
                    }
                }
                .padding(.trailing, 6)
            }
            .frame(height: 220)
            .scrollIndicators(.visible)
        }
        .padding(16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    FoodDatabaseCardView(
        searchQuery: .constant(""),
        foods: [
            FoodModel(id: UUID(), name: "Rolled Oats", caloriesPer100g: 379, proteinsPer100g: 13.2, carbohydratesPer100g: 67.7, fatsPer100g: 6.5, isCustom: false),
            FoodModel(id: UUID(), name: "0% Greek Yogurt", caloriesPer100g: 59, proteinsPer100g: 10.3, carbohydratesPer100g: 3.6, fatsPer100g: 0.4, isCustom: false),
            FoodModel(id: UUID(), name: "Fresh Banana", caloriesPer100g: 89, proteinsPer100g: 1.1, carbohydratesPer100g: 22.8, fatsPer100g: 0.3, isCustom: false)
        ],
        onAddFood: { _ in },
        onCustomFoodTap: {}
    )
    .padding()
    .background(Color.bntBackground)
}
