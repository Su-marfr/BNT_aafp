//
//  TodayView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct TodayView: View {
    @Binding var selectedTab: BNTTab
    @Environment(AuthService.self) private var authService
    @State private var viewModel = TodayViewModel()

    private var formattedHeaderDate: String {
        Date.now.formatted(.dateTime.weekday(.abbreviated).month(.abbreviated).day())
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    TodayTopHeaderView(
                        dateText: formattedHeaderDate,
                        healthGoal: viewModel.user?.healthGoal ?? "Balance",
                        unreadCount: viewModel.unreadNotificationsCount,
                        onGoalsTap: { viewModel.activeSheet = .goals },
                        onNotificationsTap: { viewModel.activeSheet = .notifications }
                    )

                    Text("Today, \(viewModel.user?.firstName ?? authService.currentUser?.firstName ?? "Friend")")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(Color.bntInk)

                    if let reminder = viewModel.latestReminderTitle {
                        Button {
                            viewModel.activeSheet = .notifications
                        } label: {
                            ReminderBannerView(message: reminder)
                        }
                    }

                    DailyIntakeCardView(
                        summary: viewModel.summary,
                        caloriePercentage: viewModel.caloriePercentage,
                        caloriePercentageInt: viewModel.caloriePercentageInt,
                        remainingCalories: viewModel.remainingCalories,
                        onEditGoalsTap: { viewModel.activeSheet = .goals }
                    )

                    TodaysMoveCardView(
                        activeMinutes: viewModel.summary?.activeMinutesToday ?? 0,
                        caloriesBurned: viewModel.summary?.caloriesBurnedToday ?? 0,
                        targetLabel: "\(viewModel.summary?.weeklyDurationTarget ?? 150) min/wk",
                        activityPercentageInt: viewModel.activityPercentageInt,
                        sessionsCount: viewModel.todaySessionsCount,
                        onEditGoalsTap: { viewModel.activeSheet = .goals }
                    )

                    TodayQuickActionsView(
                        onLogMealTap: { viewModel.activeSheet = .logMeal },
                        onLogActivityTap: { viewModel.activeSheet = .logActivity }
                    )
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 100)
            }
            .background(Color.bntBackground.ignoresSafeArea())
            .refreshable {
                await viewModel.loadDashboard(authService: authService)
            }
            .task {
                await viewModel.loadDashboard(authService: authService)
            }
            .sheet(item: $viewModel.activeSheet, onDismiss: {
                Task { await viewModel.loadDashboard(authService: authService) }
            }) { sheet in
                switch sheet {
                case .goals:
                    GoalsView()
                case .notifications:
                    NotificationsView()
                case .logMeal:
                    LogMealView()
                case .logActivity:
                    LogActivityView()
                }
            }
        }
    }
}

#Preview {
    TodayView(selectedTab: .constant(.today))
        .environment(AuthService())
}
