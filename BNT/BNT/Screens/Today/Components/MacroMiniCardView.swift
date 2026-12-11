//
//  MacroMiniCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct MacroMiniCardView: View {
    let title: String
    let consumed: Double
    let target: Int
    let barColor: Color

    private var ratio: Double {
        guard target > 0 else { return 0 }
        return min(max(consumed / Double(target), 0), 1)
    }

    private var percentage: Int {
        guard target > 0 else { return 0 }
        return Int(((consumed / Double(target)) * 100).rounded())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.system(size: 14).weight(.bold))
                    .foregroundStyle(Color.bntInk)
//                    .lineLimit(1)
                Spacer()
                Text("\(percentage) %")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(Color.bntInk)
            }

            HStack(spacing: 0) {
                Text("\(Int(consumed.rounded()))g")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)
                Text("/\(target)g")
                    .font(.caption)
                    .foregroundStyle(Color.bntInkMuted)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.bntBackground)
                        .frame(height: 6)
                    Capsule()
                        .fill(barColor)
                        .frame(width: geo.size.width * ratio, height: 6)
                }
            }
            .frame(height: 6)
        }
        .padding(12)
        .background(Color.bntInputBackground)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    HStack(spacing: 10) {
        MacroMiniCardView(title: "Protein", consumed: 66, target: 120, barColor: .bntGreen)
        MacroMiniCardView(title: "Carbs", consumed: 141, target: 240, barColor: .bntInk)
        MacroMiniCardView(title: "Fat", consumed: 46, target: 65, barColor: .bntOrange)
    }
    .padding()
    .background(.white)
}
