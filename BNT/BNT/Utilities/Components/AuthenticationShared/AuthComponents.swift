//
//  AuthComponents.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import SwiftUI

struct AuthHeaderView: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("BNT")
                .font(.system(size: 88, weight: .heavy))
                .tracking(-1.5)
                .foregroundStyle(Color.bntInk)

            Text("Build your habits and Track every steps.")
                .font(.subheadline)
                .foregroundStyle(Color.bntInk)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}

struct AuthFieldLabel: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.subheadline.weight(.bold))
            .foregroundStyle(Color.bntInk)
    }
}

struct AuthTextField: View {
    let placeholder: String
    @Binding var text: String

    var body: some View {
        TextField(placeholder, text: $text)
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Color.bntInputBackground)
            .foregroundStyle(Color.bntInk)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct AuthSecureField: View {
    let placeholder: String
    @Binding var text: String

    var body: some View {
        SecureField(placeholder, text: $text)
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Color.bntInputBackground)
            .foregroundStyle(Color.bntInk)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
