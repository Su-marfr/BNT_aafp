//
//  MascotViews.swift
//  BNT
//
//  Created by Apprenant 89 on 11/12/2026.
//

import SwiftUI

struct ChameleonMascotView: View {
    let progress: Double
    
    private var clampedProgress: Double {
        min(max(progress, 0.0), 1.0)
    }

    var body: some View {
        GeometryReader { geo in
            let fillHeight = geo.size.height * clampedProgress

            ZStack(alignment: .bottom) {
                // 1. Silhouette vide (coquille gris beige)
                Image("chameleon_full")
                    .resizable()
                    .scaledToFit()
                    .saturation(0)
                    .opacity(0.28)
                    .frame(width: geo.size.width, height: geo.size.height)

                // 2. Partie remplie en couleur (de bas en haut)
                Image("chameleon_full")
                    .resizable()
                    .scaledToFit()
                    .frame(width: geo.size.width, height: geo.size.height)
                    .mask(
                        VStack(spacing: 0) {
                            Spacer(minLength: 0)
                            Rectangle()
                                .frame(height: fillHeight)
                        }
                    )

                // 3. Ligne pointillée horizontale au niveau du remplissage (entre 5% et 95%)
                if clampedProgress > 0.05 && clampedProgress < 0.95 {
                    LineShape()
                        .stroke(
                            Color.bntInk.opacity(0.35),
                            style: StrokeStyle(lineWidth: 2, dash: [4, 4])
                        )
                        .frame(height: 2)
                        .offset(y: -fillHeight)
                }
            }
            .animation(.spring(response: 0.6, dampingFraction: 0.8), value: clampedProgress)
        }
    }
}
#Preview {
    ChameleonMascotView(progress: 0.5)
}

struct LineShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.width, y: rect.midY))
        return path
    }
}

struct FlameMascotView: View {
    var body: some View {
        Image("flame_mascot")
            .resizable()
            .scaledToFit()
    }
}
