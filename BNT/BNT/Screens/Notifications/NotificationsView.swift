//
//  NotificationsView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct NotificationsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = NotificationsViewModel()

    var body: some View {
        ZStack {
            Color.bntBackground.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 18) {
                // Header : Bouton retour < + Titre Notifications + Mark all read
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.body.weight(.semibold))
                            .foregroundStyle(Color.bntInk)
                            .frame(width: 40, height: 40)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    Spacer()

                    Text("Notifications")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(Color.bntInk)

                    Spacer()

                    Button {
                        Task { await viewModel.markAllAsRead() }
                    } label: {
                        Text("Mark all read")
                            .font(.caption.weight(.bold))
                            .underline()
                            .foregroundStyle(viewModel.hasUnreadNotifications ? Color.bntInk : Color.bntInkMuted)
                    }
                    .disabled(!viewModel.hasUnreadNotifications)
                }

                // Sous-titre
                Text("Progress reminders and motivational nudges tailored to your goals.")
                    .font(.subheadline)
                    .foregroundStyle(Color.bntInkMuted)

                // Liste des notifications
                if viewModel.isLoading && viewModel.notifications.isEmpty {
                    Spacer()
                    ProgressView()
                        .frame(maxWidth: .infinity)
                    Spacer()
                } else if viewModel.notifications.isEmpty {
                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "bell.slash")
                            .font(.largeTitle)
                            .foregroundStyle(Color.bntInkMuted)
                        Text("No notifications yet")
                            .font(.headline)
                            .foregroundStyle(Color.bntInk)
                        Text("Your workout reminders and milestones will appear here.")
                            .font(.caption)
                            .foregroundStyle(Color.bntInkMuted)
                    }
                    .frame(maxWidth: .infinity)
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 14) {
                            ForEach(viewModel.notifications) { notification in
                                NotificationCardView(notification: notification) {
                                    Task { await viewModel.markAsRead(notification) }
                                }
                            }
                        }
                        .padding(.bottom, 24)
                    }
                    .refreshable {
                        await viewModel.loadNotifications()
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
        }
        .task {
            await viewModel.loadNotifications()
        }
    }
}

#Preview {
    NotificationsView()
}
