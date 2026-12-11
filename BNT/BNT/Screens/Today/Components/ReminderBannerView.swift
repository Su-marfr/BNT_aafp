//
//  ReminderBannerView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ReminderBannerView: View {
    let message: String

    var body: some View {
        HStack(spacing: 12) {
            Text("REMINDER")
                .font(.caption2.weight(.heavy))
                .foregroundStyle(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.bntOrange)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.white)
                .lineLimit(1)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.white.opacity(0.8))
        }
        .padding(14)
        .background(Color.bntInk)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    ReminderBannerView(message: "Daily workout: 75% of your weekly goal")
        .padding()
        .background(Color.bntBackground)
}
