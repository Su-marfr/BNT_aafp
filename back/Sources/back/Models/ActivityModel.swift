//
//  ActivityModel.swift
//  back
//
//  Created by Apprenant 89 on 09/12/2026.
//

import Fluent
import Vapor

final class ActivityModel: Model, Content, @unchecked Sendable {
    static let schema = "activities"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "activity_type")
    var activityType: String
    // "Cardio", "Strength", "Yoga", "Walk"

    @Field(key: "title")
    var title: String

    @Field(key: "duration_minutes")
    var durationMinutes: Int

    @Field(key: "calories_burned")
    var caloriesBurned: Int

    @Field(key: "activity_date")
    var activityDate: Date

    @OptionalField(key: "notes")
    var notes: String?

    @Parent(key: "user_id")
    var user: UserModel

    init() {}

    init(
        id: UUID? = nil,
        activityType: String,
        title: String,
        durationMinutes: Int,
        caloriesBurned: Int,
        activityDate: Date,
        notes: String? = nil,
        userID: UUID
    ) {
        self.id = id
        self.activityType = activityType
        self.title = title
        self.durationMinutes = durationMinutes
        self.caloriesBurned = caloriesBurned
        self.activityDate = activityDate
        self.notes = notes
        self.$user.id = userID
    }
}

extension ActivityModel {
    func convertToResponseDTO() throws -> ActivityResponseDTO {
        return ActivityResponseDTO(
            id: try requireID(),
            activityType: activityType,
            title: title,
            durationMinutes: durationMinutes,
            caloriesBurned: caloriesBurned,
            activityDate: activityDate,
            notes: notes
        )
    }
}
