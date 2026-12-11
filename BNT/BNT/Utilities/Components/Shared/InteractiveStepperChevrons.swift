//
//  InteractiveStepperChevrons.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct InteractiveStepperChevrons: View {
    @Binding var value: Int
    let step: Int
    let range: ClosedRange<Int>

    @State private var isPressingUp = false
    @State private var isPressingDown = false
    @State private var repeatTimer: Timer?

    var body: some View {
        VStack(spacing: 2) {
            chevronButton(systemName: "chevron.up", isPressed: $isPressingUp, delta: step)
            chevronButton(systemName: "chevron.down", isPressed: $isPressingDown, delta: -step)
        }
        .frame(width: 24, height: 28)
        .onDisappear {
            stopTimer()
        }
    }

    private func chevronButton(systemName: String, isPressed: Binding<Bool>, delta: Int) -> some View {
        Image(systemName: systemName)
            .font(.system(size: 9, weight: .bold))
            .foregroundStyle(isPressed.wrappedValue ? Color.bntInk : Color.bntInkMuted)
            .scaleEffect(isPressed.wrappedValue ? 1.3 : 1.0)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in
                        if !isPressed.wrappedValue {
                            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                                isPressed.wrappedValue = true
                            }
                            applyStep(delta)
                            startRepeatTimer(delta: delta)
                        }
                    }
                    .onEnded { _ in
                        withAnimation(.easeOut(duration: 0.15)) {
                            isPressed.wrappedValue = false
                        }
                        stopTimer()
                    }
            )
    }

    private func applyStep(_ delta: Int) {
        let newValue = min(max(value + delta, range.lowerBound), range.upperBound)
        guard newValue != value else { return }

        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        withAnimation(.snappy(duration: 0.2)) {
            value = newValue
        }
    }

    private func startRepeatTimer(delta: Int) {
        stopTimer()
        repeatTimer = Timer.scheduledTimer(withTimeInterval: 0.35, repeats: false) { _ in
            repeatTimer = Timer.scheduledTimer(withTimeInterval: 0.09, repeats: true) { _ in
                Task { @MainActor in
                    applyStep(delta)
                }
            }
        }
    }

    private func stopTimer() {
        repeatTimer?.invalidate()
        repeatTimer = nil
    }
}
