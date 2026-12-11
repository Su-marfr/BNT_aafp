//
//  LogMealView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct LogMealView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: LogMealViewModel
    
    init(initialCategory: MealCategory = .breakfast) {
        _viewModel = State(initialValue: LogMealViewModel(initialCategory: initialCategory))
    }
    
    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    
    var body: some View {
        ZStack {
            Color.bntBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header : < + Log a Meal + Save
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.body.weight(.semibold))
                                .foregroundStyle(Color.bntInk)
                                .frame(width: 40, height: 40)
                                .background(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        
                        Spacer()
                        
                        Text("Log a Meal")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                        
                        Spacer()
                        
                        Button {
                            Task {
                                if await viewModel.saveMeal() {
                                    dismiss()
                                }
                            }
                        } label: {
                            Text(viewModel.isSaving ? "..." : "Save")
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(viewModel.selectedItems.isEmpty ? Color.bntGreen.opacity(0.45) : Color.bntGreen)
                                .clipShape(Capsule())
                        }
                        .disabled(viewModel.selectedItems.isEmpty || viewModel.isSaving)
                    }
                    
                    // Meal category
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Meal category")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                        
                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(MealCategory.allCases, id: \.self) { category in
                                let isSelected = viewModel.selectedCategory == category
                                Button {
                                    withAnimation(.easeInOut(duration: 0.15)) {
                                        viewModel.selectedCategory = category
                                    }
                                } label: {
                                    Text(category.rawValue.capitalized)
                                        .font(.subheadline.weight(.bold))
                                        .foregroundStyle(isSelected ? .white : Color.bntInk)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(isSelected ? Color.bntInk : .white)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                            }
                        }
                    }
                    
                    // Carte verte Calculated meal total
                    CalculatedMealTotalCardView(
                        totalCalories: viewModel.totalCalories,
                        proteinG: viewModel.totalProteins,
                        carbsG: viewModel.totalCarbs,
                        fatG: viewModel.totalFats
                    )
                    
                    // Carte Selected items
                    SelectedMealItemsCardView(
                        items: viewModel.selectedItems,
                        onDelete: { viewModel.removeItem($0) }
                    )
                    
                    // Carte Foood database
                    FoodDatabaseCardView(
                        searchQuery: $viewModel.searchQuery,
                        foods: viewModel.filteredFoods,
                        onAddFood: { food in
                            viewModel.addFood(food)
                        },
                        onCustomFoodTap: {
                            viewModel.showCustomFoodSheet = true
                        }
                    )
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 30)
            }
        }
        .task {
            await viewModel.loadFoods()
        }
    }
}

#Preview {
    LogMealView(initialCategory: .dinner)
}
