//
//  TodayQuickActionsView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct TodayQuickActionsView: View {
    let onLogMealTap: () -> Void
    let onLogActivityTap: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onLogMealTap) {
                LabelButton(
                    label: "+ Log a Meal",
                    labelColor: .bntInk,
                    background: .bntGreen
                )
            }

            Button(action: onLogActivityTap) {
                HStack(spacing: 4) {
                    Text("+")
                        .foregroundStyle(Color.bntOrange)
                    Text("Log Activity")
                        .foregroundStyle(.white)
                }
                .font(.headline.weight(.bold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.bntInk)
                .clipShape(Capsule())
            }
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    TodayQuickActionsView(onLogMealTap: {}, onLogActivityTap: {})
        .padding()
        .background(Color.bntBackground)
}
