//
//  MealModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class MealModel: Model, Content, @unchecked Sendable {
    static let schema = "meals"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "meal_type")
    var mealType: String
    // "Breakfast", "Lunch", "Dinner", "Snacks"

    @Field(key: "meal_date")
    var mealDate: Date

    @OptionalField(key: "notes")
    var notes: String?

    @Parent(key: "user_id")
    var user: UserModel

    @Children(for: \.$meal)
    var items: [MealItemModel]

    init() {}

    init(
        id: UUID? = nil,
        mealType: String,
        mealDate: Date,
        notes: String? = nil,
        userID: UUID
    ) {
        self.id = id
        self.mealType = mealType
        self.mealDate = mealDate
        self.notes = notes
        self.$user.id = userID
    }
}
