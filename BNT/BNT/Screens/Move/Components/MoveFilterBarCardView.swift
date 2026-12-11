//
//  MoveFilterBarCardView.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct MoveFilterBarCardView: View {
    @Binding var durationFilter: ActivityDurationFilter
    @Binding var filterByDate: Bool
    @Binding var selectedDate: Date
    @Binding var sortOption: ActivitySortOption

    var body: some View {
        HStack(spacing: 10) {
            // MIN DURATION
            VStack(alignment: .leading, spacing: 6) {
                Text("MIN DURATION")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color.bntInkMuted)

                Menu {
                    ForEach(ActivityDurationFilter.allCases) { option in
                        Button(option.rawValue) {
                            durationFilter = option
                        }
                    }
                } label: {
                    HStack {
                        Text(durationFilter.rawValue)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                            .lineLimit(1)
                        Spacer(minLength: 2)
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(Color.bntInkMuted)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color.bntBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // DATE
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 4) {
                    Text("DATE")
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(Color.bntInkMuted)

                    if filterByDate {
                        Button {
                            filterByDate = false
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.caption2)
                                .foregroundStyle(Color.bntOrange)
                        }
                    }
                }

                ZStack {
                    HStack {
                        Text(filterByDate ? selectedDate.formatted(.dateTime.day(.twoDigits).month(.twoDigits).year()) : "All dates")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color.bntBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    DatePicker("", selection: $selectedDate, displayedComponents: .date)
                        .labelsHidden()
                        .blendMode(.destinationOver)
                        .onChange(of: selectedDate) { _, _ in
                            filterByDate = true
                        }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // SORT BY
            VStack(alignment: .leading, spacing: 6) {
                Text("SORT BY")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color.bntInkMuted)

                Menu {
                    ForEach(ActivitySortOption.allCases) { option in
                        Button(option.rawValue) {
                            sortOption = option
                        }
                    }
                } label: {
                    HStack {
                        Text(sortOption.rawValue)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(Color.bntInk)
                            .lineLimit(1)
                        Spacer(minLength: 2)
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(Color.bntInkMuted)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color.bntBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(14)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    MoveFilterBarCardView(
        durationFilter: .constant(.any),
        filterByDate: .constant(true),
        selectedDate: .constant(.now),
        sortOption: .constant(.dateDesc)
    )
    .padding()
    .background(Color.bntBackground)
}
