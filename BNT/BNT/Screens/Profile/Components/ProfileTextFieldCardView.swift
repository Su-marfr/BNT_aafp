//
//  ProfileTextFieldCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ProfileTextFieldCardView: View {
    let label: String
    @Binding var text: String
    var isEditable: Bool = true

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.callout.weight(.semibold))
                .foregroundStyle(Color.bntInkMuted)

            if isEditable {
                TextField(label, text: $text)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(Color.bntInk)
            } else {
                Text(text)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(Color.bntInk.opacity(0.75))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 10) {
        ProfileTextFieldCardView(label: "First Name", text: .constant("Fernando"))
        ProfileTextFieldCardView(label: "Email", text: .constant("fernando@example.com"), isEditable: false)
    }
    .padding()
    .background(Color.bntBackground)
}
