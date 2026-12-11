//
//  TodayTopHeaderView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct TodayTopHeaderView: View {
    let dateText: String
    let healthGoal: String
    let unreadCount: Int
    let onGoalsTap: () -> Void
    let onNotificationsTap: () -> Void

    var body: some View {
        HStack {
            Text("\(dateText) · \(healthGoal)")
                .font(.subheadline)
                .foregroundStyle(Color.bntInkMuted)

            Spacer()

            Button(action: onGoalsTap) {
                HStack(spacing: 6) {
                    Image(systemName: "target")
                        .foregroundStyle(Color.bntOrange)
                    Text("Goals")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Color.bntInk)
                    Image(systemName: "chevron.right")
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(Color.bntInkMuted)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.bntInputBackground)
                .clipShape(Capsule())
            }

            Button(action: onNotificationsTap) {
                ZStack(alignment: .topTrailing) {
                    Circle()
                        .fill(Color.bntInputBackground)
                        .frame(width: 40, height: 40)
                        .overlay(
                            Image(systemName: "bell")
                                .font(.body.weight(.medium))
                                .foregroundStyle(Color.bntInk)
                        )

                    if unreadCount > 0 {
                        Text("\(unreadCount)")
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(.white)
                            .frame(width: 18, height: 18)
                            .background(Color.bntOrange)
                            .clipShape(Circle())
                            .offset(x: 2, y: -2)
                    }
                }
            }
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    TodayTopHeaderView(
        dateText: "Mon, Dec 7",
        healthGoal: "Vegetarian",
        unreadCount: 2,
        onGoalsTap: {},
        onNotificationsTap: {}
    )
    .padding()
    .background(Color.bntBackground)
}
