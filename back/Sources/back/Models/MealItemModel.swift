//
//  MealItemModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class MealItemModel: Model, Content, @unchecked Sendable {
    static let schema = "meal_items"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "quantity_grams")
    var quantityGrams: Double

    @Field(key: "calories")
    var calories: Double

    @Field(key: "proteins")
    var proteins: Double

    @Field(key: "carbohydrates")
    var carbohydrates: Double

    @Field(key: "fats")
    var fats: Double

    @Parent(key: "meal_id")
    var meal: MealModel

    @Parent(key: "food_id")
    var food: FoodModel

    init() {}

    init(
        id: UUID? = nil,
        quantityGrams: Double,
        calories: Double,
        proteins: Double,
        carbohydrates: Double,
        fats: Double,
        mealID: UUID,
        foodID: UUID
    ) {
        self.id = id
        self.quantityGrams = quantityGrams
        self.calories = calories
        self.proteins = proteins
        self.carbohydrates = carbohydrates
        self.fats = fats
        self.$meal.id = mealID
        self.$food.id = foodID
    }
}
