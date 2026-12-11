//
//  HistoryDateSelectorCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct HistoryDateSelectorCardView: View {
    let periodMode: HistoryPeriodMode
    @Binding var selectedDate: Date
    let weekDays: [Date]
    let monthDays: [Date]
    let hasEntries: (Date) -> Bool

    private let monthColumns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 7)

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            //  Search by date + pilule date
            HStack {
                Text("Search by date")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color.bntInk)

                Spacer()

                ZStack {
                    Text(selectedDate.formatted(.dateTime.day(.twoDigits).month(.twoDigits).year()))
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color.bntInk)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(Color.bntBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    DatePicker("", selection: $selectedDate, displayedComponents: .date)
                        .labelsHidden()
                        .blendMode(.destinationOver)
                }
            }

            // Tuiles des jours selon Week ou Month
            if periodMode == .week {
                HStack(spacing: 8) {
                    ForEach(weekDays, id: \.self) { date in
                        dayTile(for: date, showWeekday: true)
                    }
                }
            } else {
                LazyVGrid(columns: monthColumns, spacing: 8) {
                    ForEach(monthDays, id: \.self) { date in
                        dayTile(for: date, showWeekday: false)
                    }
                }
            }
        }
        .padding(16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private func dayTile(for date: Date, showWeekday: Bool) -> some View {
        let isSelected = Calendar.current.isDate(date, inSameDayAs: selectedDate)
        let active = hasEntries(date)

        return Button {
            withAnimation(.snappy(duration: 0.2)) {
                selectedDate = date
            }
        } label: {
            VStack(spacing: 4) {
                if showWeekday {
                    Text(date.formatted(.dateTime.weekday(.abbreviated)))
                        .font(.caption.weight(.bold))
                        .foregroundStyle(isSelected ? Color.bntInk : Color.bntInkMuted)
                }

                Text(date.formatted(.dateTime.day(.twoDigits)))
                    .font(.headline.weight(.bold))
                    .foregroundStyle(Color.bntInk)

                Circle()
                    .fill(active ? (isSelected ? Color.bntInk : Color.bntGreen) : .clear)
                    .frame(width: 4, height: 4)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, showWeekday ? 10 : 8)
            .background(isSelected ? Color.bntGreen : Color.bntBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.bntInk : .clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    let calendar = Calendar.current
    let today = Date.now
    let week = (-5...0).compactMap { calendar.date(byAdding: .day, value: $0, to: today) }

    HistoryDateSelectorCardView(
        periodMode: .week,
        selectedDate: .constant(today),
        weekDays: week,
        monthDays: week,
        hasEntries: { _ in true }
    )
    .padding()
    .background(Color.bntBackground)
}
