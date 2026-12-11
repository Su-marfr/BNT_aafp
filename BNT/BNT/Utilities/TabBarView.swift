//
//  TabBarView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

enum BNTTab: String, CaseIterable {
    case today = "Today"
    case meals = "Meals"
    case move = "Move"
    case history = "History"
    case profile = "Profile"

    var systemImage: String {
        switch self {
        case .today: return "house"
        case .meals: return "fork.knife"
        case .move: return "flame"
        case .history: return "calendar"
        case .profile: return "person"
        }
    }
}

struct TabBarView: View {
    @State private var selectedTab: BNTTab = .today

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .today:
                    TodayView(selectedTab: $selectedTab)
                case .meals:
                    NavigationStack {
                        MealsView()
                    }
                case .move:
                    NavigationStack {
                        MoveView()
                    }
                case .history:
                    NavigationStack {
                        HistoryView()
                    }
                case .profile:
                    NavigationStack {
                        ProfileView()
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Barre de navigation flottante en forme de pilule
            HStack(spacing: 4) {
                ForEach(BNTTab.allCases, id: \.self) { tab in
                    let isSelected = (selectedTab == tab)

                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            selectedTab = tab
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: tab.systemImage)
                                .font(.system(size: 19, weight: isSelected ? .semibold : .regular))
                            Text(tab.rawValue)
                                .font(.system(size: 11, weight: isSelected ? .semibold : .medium))
                        }
                        .foregroundStyle(isSelected ? Color.bntInk : Color.bntInkMuted)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            Capsule()
                                .fill(isSelected ? Color.bntGreenTabSelected : Color.clear)
                        )
                    }
                }
            }
            .padding(6)
            .background(Color.bntInputBackground)
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(Color.bntInk.opacity(0.12), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
        .background(Color.bntBackground.ignoresSafeArea())
    }
}
