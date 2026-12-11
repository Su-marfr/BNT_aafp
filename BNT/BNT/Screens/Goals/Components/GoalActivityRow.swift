//
//  GoalActivityRow.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct GoalActivityRow: View {
    let title: String
    let subtitle: String
    let unit: String
    @Binding var value: Int
    var step: Int = 1
    var range: ClosedRange<Int> = 1...2000

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted)
            }

            Spacer()

            HStack(spacing: 6) {
                TextField("0", value: $value, format: .number)
                    .keyboardType(.numberPad)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)
                    .contentTransition(.numericText())
                    .frame(width: 38)

                InteractiveStepperChevrons(value: $value, step: step, range: range)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(unit)
                .font(.subheadline)
                .foregroundStyle(Color.bntInkMuted)
                .frame(width: 34, alignment: .leading)
        }
        .padding(14)
        .background(Color.bntBackground)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 12) {
        GoalActivityRow(
            title: "Weekly frequency",
            subtitle: "Workout per week",
            unit: "/wk",
            value: .constant(4)
        )
    }
    .padding()
    .background(.white)
}
