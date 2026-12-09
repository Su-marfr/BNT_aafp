//
//  FoodModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class FoodModel: Model, Content, @unchecked Sendable {
    static let schema = "foods"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String

    @Field(key: "calories_per_100g")
    var caloriesPer100g: Double

    @Field(key: "proteins_per_100g")
    var proteinsPer100g: Double

    @Field(key: "carbohydrates_per_100g")
    var carbohydratesPer100g: Double

    @Field(key: "fats_per_100g")
    var fatsPer100g: Double

    @Field(key: "data_source")
        var dataSource: String
    // "USDA", "Open Food Facts", or "Custom"
    
    @OptionalParent(key: "user_id")
    var user: UserModel?
    // nil = aliment global du catalogue, non-nil = aliment personnalisé de l'utilisateur

    init() {}

    init(
        id: UUID? = nil,
        name: String,
        caloriesPer100g: Double,
        proteinsPer100g: Double,
        carbohydratesPer100g: Double,
        fatsPer100g: Double,
        dataSource: String = "USDA",
        userID: UUID? = nil
    ) {
        self.id = id
        self.name = name
        self.caloriesPer100g = caloriesPer100g
        self.proteinsPer100g = proteinsPer100g
        self.carbohydratesPer100g = carbohydratesPer100g
        self.fatsPer100g = fatsPer100g
        self.dataSource = dataSource
        self.$user.id = userID
    }
}

extension FoodModel {
    func convertToResponseDTO() throws -> FoodResponseDTO {
        return FoodResponseDTO(
            id: try requireID(),
            name: name,
            caloriesPer100g: caloriesPer100g,
            proteinsPer100g: proteinsPer100g,
            carbohydratesPer100g: carbohydratesPer100g,
            fatsPer100g: fatsPer100g,
            dataSource: dataSource,
            isCustom: $user.id != nil
        )
    }
}
