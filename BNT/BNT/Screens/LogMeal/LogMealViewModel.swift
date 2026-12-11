//
//  LogMealViewModel.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import Foundation

struct DraftMealItem: Identifiable {
    let id = UUID()
    let food: FoodModel
    var quantityGrams: Double
    
    var calories: Double { (food.caloriesPer100g * quantityGrams) / 100.0 }
    var proteins: Double { (food.proteinsPer100g * quantityGrams) / 100.0 }
    var carbohydrates: Double { (food.carbohydratesPer100g * quantityGrams) / 100.0 }
    var fats: Double { (food.fatsPer100g * quantityGrams) / 100.0 }
}

@Observable
final class LogMealViewModel {
    private let nutritionService = NutritionService()
    
    var selectedCategory: MealCategory
    var searchQuery: String = ""
    var foods: [FoodModel] = []
    var selectedItems: [DraftMealItem] = []
    
    var showCustomFoodSheet = false
    var isLoadingFoods = false
    var isSaving = false
    var errorMessage: String?
    
    init(initialCategory: MealCategory = .breakfast) {
        self.selectedCategory = initialCategory
    }
    
    var filteredFoods: [FoodModel] {
        let trimmed = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return foods }
        return foods.filter { $0.name.localizedCaseInsensitiveContains(trimmed) }
    }
    
    var totalCalories: Int {
        Int(selectedItems.reduce(0.0) { $0 + $1.calories }.rounded())
    }
    
    var totalProteins: Double {
        selectedItems.reduce(0.0) { $0 + $1.proteins }
    }
    
    var totalCarbs: Double {
        selectedItems.reduce(0.0) { $0 + $1.carbohydrates }
    }
    
    var totalFats: Double {
        selectedItems.reduce(0.0) { $0 + $1.fats }
    }
    
    func loadFoods() async {
        isLoadingFoods = true
        errorMessage = nil
        defer { isLoadingFoods = false }
        
        do {
            foods = try await nutritionService.fetchFoods()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func addFood(_ food: FoodModel) {
        let defaultPortion = 100.0
        if let index = selectedItems.firstIndex(where: { $0.food.id == food.id }) {
            selectedItems[index].quantityGrams += defaultPortion
        } else {
            selectedItems.append(DraftMealItem(food: food, quantityGrams: defaultPortion))
        }
    }
    
    func removeItem(_ item: DraftMealItem) {
        selectedItems.removeAll { $0.id == item.id }
    }
    
    func saveMeal() async -> Bool {
        guard !selectedItems.isEmpty else { return false }
        isSaving = true
        errorMessage = nil
        defer { isSaving = false }
        
        let itemDTOs = selectedItems.map {
            MealItemInputDTO(foodID: $0.food.id, quantityGrams: $0.quantityGrams)
        }
        let dto = CreateMealDTORequest(
            mealType: selectedCategory.rawValue.capitalized,
            mealDate: .now,
            notes: nil,
            items: itemDTOs
        )
        
        do {
            _ = try await nutritionService.createMeal(dto: dto)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
