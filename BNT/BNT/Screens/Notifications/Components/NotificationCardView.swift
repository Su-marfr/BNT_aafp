//
//  NotificationCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct NotificationCardView: View {
    let notification: NotificationModel
    let onTap: () -> Void

    private var isRead: Bool {
        notification.isRead
    }

    private var isMotivational: Bool {
        let lowerTitle = notification.title.lowercased()
        let lowerCategory = notification.category.lowercased()
        return lowerCategory.contains("motivational")
            || lowerCategory.contains("achievement")
            || lowerTitle.contains("consistency")
            || lowerTitle.contains("step")
    }

    private var formattedTimestamp: String {
        let calendar = Calendar.current
        let timePart = notification.createdAt.formatted(date: .omitted, time: .shortened)

        if calendar.isDateInToday(notification.createdAt) {
            return "Today, \(timePart)"
        } else if calendar.isDateInYesterday(notification.createdAt) {
            return "Yesterday, \(timePart)"
        } else {
            let datePart = notification.createdAt.formatted(.dateTime.month(.abbreviated).day())
            return "\(datePart), \(timePart)"
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 10) {
                    Image(systemName: isMotivational ? "medal" : "bell.and.waves.left.and.right")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(isMotivational ? Color.bntGreen : Color.bntOrange)
                        .opacity(isRead ? 0.55 : 1.0)

                    Text(notification.title)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(isRead ? Color.bntInkMuted : Color.bntInk)
                        .lineLimit(1)

                    Spacer()

                    if !isRead {
                        Circle()
                            .fill(Color.bntOrange)
                            .frame(width: 9, height: 9)
                            .transition(.scale.combined(with: .opacity))
                    }
                }

                Text(notification.message)
                    .font(.subheadline)
                    .foregroundStyle(isRead ? Color.bntInkMuted.opacity(0.85) : Color.bntInk.opacity(0.8))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Text(formattedTimestamp)
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted.opacity(isRead ? 0.7 : 1.0))
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(isRead ? Color.bntInk.opacity(0.04) : Color.bntInputBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.bntInk.opacity(isRead ? 0.14 : 0.28), lineWidth: 1)
            )
            .animation(.easeInOut(duration: 0.2), value: isRead)
        }
        .buttonStyle(.plain)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 12) {
        NotificationCardView(
            notification: NotificationModel(
                id: UUID(),
                title: "Workout Reminder",
                message: "Don't forget your cardio session today! You're at 75% of your weekly goal (3 or 4 workouts).",
                category: "reminder",
                isRead: false,
                createdAt: .now
            ),
            onTap: {}
        )
        NotificationCardView(
            notification: NotificationModel(
                id: UUID(),
                title: "Great Consistency !",
                message: "You've reached 57% of your daily calorie target with clean protein balance.",
                category: "motivational",
                isRead: true,
                createdAt: .now.addingTimeInterval(-86400)
            ),
            onTap: {}
        )
    }
    .padding()
    .background(Color.bntBackground)
}
