//
//  ActivityCategoryTileView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ActivityCategoryTileView: View {
    let category: WorkoutCategory
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: category.iconName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(isSelected ? Color.bntGreen : Color.bntOrange)

                Text(category.rawValue)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(isSelected ? .white : Color.bntInk)

                Text(category.subtitle)
                    .font(.caption)
                    .foregroundStyle(isSelected ? .white.opacity(0.75) : Color.bntInkMuted)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(isSelected ? Color.bntInk : .white)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? Color.bntInk : Color.bntInk.opacity(0.1), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
        ActivityCategoryTileView(category: .cardio, isSelected: true, onTap: {})
        ActivityCategoryTileView(category: .strength, isSelected: false, onTap: {})
        ActivityCategoryTileView(category: .yoga, isSelected: false, onTap: {})
        ActivityCategoryTileView(category: .walk, isSelected: false, onTap: {})
    }
    .padding()
    .background(Color.bntBackground)
}
