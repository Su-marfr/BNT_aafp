//
//  HistoryView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct HistoryView: View {
    @State private var viewModel = HistoryViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header : History + Logged meals & workouts + Toggle Week / Month
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("History")
                                .font(.largeTitle.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                            Text("Logged meals & workouts")
                                .font(.subheadline)
                                .foregroundStyle(Color.bntInkMuted)
                        }

                        Spacer()

                        // Week / Month
                        HStack(spacing: 0) {
                            ForEach(HistoryPeriodMode.allCases) { mode in
                                let isSelected = viewModel.periodMode == mode
                                Button {
                                    withAnimation(.snappy(duration: 0.2)) {
                                        viewModel.periodMode = mode
                                    }
                                } label: {
                                    Text(mode.rawValue)
                                        .font(.callout.weight(.bold))
                                        .foregroundStyle(isSelected ? .white : Color.bntInk)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 14)
                                        .background(isSelected ? Color.bntInk : .clear)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                }
                            }
                        }
                        .padding(3)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    // Carte Search by date
                    HistoryDateSelectorCardView(
                        periodMode: viewModel.periodMode,
                        selectedDate: $viewModel.selectedDate,
                        weekDays: viewModel.weekDays,
                        monthDays: viewModel.monthDays,
                        hasEntries: { viewModel.hasEntries(on: $0) }
                    )

                    // Ligne récap
                    HStack {
                        Text("Details for \(viewModel.isoSelectedDate)")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(Color.bntInk)

                        Spacer()

                        Text("\(viewModel.totalCaloriesForSelectedDay) kcal · \(viewModel.totalMinutesForSelectedDay) min")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                    }
                    .padding(.horizontal, 4)

                    // Carte LOGGED MEALS
                    HistoryLoggedMealsCardView(meals: viewModel.selectedDayMeals)

                    // Carte LOGGED WORKOUTS
                    HistoryLoggedWorkoutsCardView(workouts: viewModel.selectedDayActivities)
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 100)
            }
            .background(Color.bntBackground.ignoresSafeArea())
            .refreshable {
                await viewModel.loadHistory()
            }
            .task {
                await viewModel.loadHistory()
            }
        }
    }
}

#Preview {
    HistoryView()
}
