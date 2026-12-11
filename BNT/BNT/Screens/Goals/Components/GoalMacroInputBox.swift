//
//  GoalMacroInputBox.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct GoalMacroInputBox: View {
    let title: String
    @Binding var value: Int
    var step: Int = 5
    var range: ClosedRange<Int> = 0...1000

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(Color.bntInkMuted)

            HStack(spacing: 4) {
                TextField("0", value: $value, format: .number)
                    .keyboardType(.numberPad)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)
                    .contentTransition(.numericText())

                InteractiveStepperChevrons(value: $value, step: step, range: range)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .background(Color.bntBackground)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 12) {
        HStack(spacing: 10) {
            GoalMacroInputBox(title: "Protein(g)", value: .constant(120))
            GoalMacroInputBox(title: "Carbs(g)", value: .constant(240))
            GoalMacroInputBox(title: "Fat(g)", value: .constant(65))
        }
    }
    .padding()
    .background(.white)
}
