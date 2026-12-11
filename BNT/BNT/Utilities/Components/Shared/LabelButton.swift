//
//  LabelButton.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import SwiftUI

struct LabelButton: View {
    let label: String
    var labelColor: Color = .bntInk
    var background: Color = .bntGreen

    var body: some View {
        Text(label)
            .font(.headline)
            .foregroundStyle(labelColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(background)
            .clipShape(Capsule())
    }
}
