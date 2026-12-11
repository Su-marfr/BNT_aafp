//
//  MoveView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct MoveView: View {
    @State private var viewModel = MoveViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header : Move History + Filter & sort logged workouts + Bouton + Session
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Move History")
                                .font(.title.weight(.bold))
                                .foregroundStyle(Color.bntInk)
                            Text("Filter & sort logged workouts")
                                .font(.subheadline)
                                .foregroundStyle(Color.bntInkMuted)
                        }

                        Spacer()

                        Button {
                            viewModel.showLogActivitySheet = true
                        } label: {
                            HStack(spacing: 4) {
                                Text("+")
                                    .foregroundStyle(Color.bntOrange)
                                Text("Session")
                                    .foregroundStyle(.white)
                            }
                            .font(.subheadline.weight(.bold))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(Color.bntInk)
                            .clipShape(Capsule())
                        }
                    }

                    // Pilules de filtre
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(viewModel.categoryFilters, id: \.self) { category in
                                let isSelected = viewModel.selectedCategoryFilter == category
                                Button {
                                    withAnimation(.snappy(duration: 0.2)) {
                                        viewModel.selectedCategoryFilter = category
                                    }
                                } label: {
                                    Text(category)
                                        .font(.caption.weight(.bold))
                                        .foregroundStyle(Color.bntInk)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(isSelected ? Color.bntGreen : .white)
                                        .clipShape(Capsule())
                                }
                            }
                        }
                    }

                    // Carte filtres 
                    MoveFilterBarCardView(
                        durationFilter: $viewModel.durationFilter,
                        filterByDate: $viewModel.filterByDate,
                        selectedDate: $viewModel.selectedDate,
                        sortOption: $viewModel.sortOption
                    )

                    // Liste des activités filtrées & triées
                    if viewModel.displayedActivities.isEmpty && !viewModel.isLoading {
                        Text("No workouts match your filters.")
                            .font(.subheadline)
                            .foregroundStyle(Color.bntInkMuted)
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    } else {
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.displayedActivities) { activity in
                                ActivityHistoryRowCardView(activity: activity)
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 100)
            }
            .background(Color.bntBackground.ignoresSafeArea())
            .refreshable {
                await viewModel.loadActivities()
            }
            .task {
                await viewModel.loadActivities()
            }
            .sheet(isPresented: $viewModel.showLogActivitySheet, onDismiss: {
                Task { await viewModel.loadActivities() }
            }) {
                LogActivityView()
            }
        }
    }
}

#Preview {
    MoveView()
}
