//
//  GachaAnimationView.swift
//  boki
//

import SwiftUI
import UIKit

struct GachaAnimationView: View {
    let rarity: GachaManager.Rarity?
    let onFinished: () -> Void

    @State private var scale: CGFloat = 0.3
    @State private var rotation: Double = 0
    @State private var opacity: Double = 0
    @State private var showRays = false
    @State private var particleOpacity: Double = 0
    @State private var pulseScale: CGFloat = 1.0
    @State private var ringScale: CGFloat = 0.3
    @State private var hexagonRotation: Double = 0
    @State private var starBurst = false
    @State private var energyWave: CGFloat = 0
    @State private var didFinish = false

    private var rarityColors: [Color] {
        rarity?.gradientColors ?? [.gray, .gray]
    }

    var body: some View {
        ZStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: rarityColors),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                RadialGradient(
                    colors: [
                        rarityColors[0].opacity(0.6),
                        .clear
                    ],
                    center: .center,
                    startRadius: 0,
                    endRadius: 400
                )
                .scaleEffect(pulseScale)
                .opacity(opacity * 0.5)
            }

            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .stroke(Color.white.opacity(0.3), lineWidth: 2)
                    .scaleEffect(energyWave + CGFloat(index) * 0.3)
                    .opacity(1 - energyWave)
            }

            ForEach(0..<6, id: \.self) { index in
                HexagonShape()
                    .stroke(
                        LinearGradient(
                            colors: [
                                .white.opacity(0.6),
                                rarityColors[0].opacity(0.8),
                                .white.opacity(0.3)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 3
                    )
                    .frame(width: CGFloat(180 + index * 40), height: CGFloat(180 + index * 40))
                    .rotationEffect(.degrees(hexagonRotation + Double(index * 20)))
                    .scaleEffect(ringScale)
                    .opacity(opacity * (0.8 - Double(index) * 0.1))
            }

            if starBurst {
                ForEach(0..<16, id: \.self) { index in
                    DiamondShape()
                        .fill(
                            LinearGradient(
                                colors: [.white, rarityColors[1].opacity(0.6), .clear],
                                startPoint: .center,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 200, height: 8)
                        .offset(x: 100)
                        .rotationEffect(.degrees(Double(index) * 22.5 + rotation * 2))
                        .opacity(opacity * 0.9)
                        .blur(radius: 0.5)
                }
            }

            if showRays {
                ForEach(0..<12, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.9),
                                    rarityColors[0].opacity(0.7),
                                    .clear
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 600, height: 16)
                        .offset(x: 300)
                        .rotationEffect(.degrees(Double(index) * 30 + rotation))
                        .opacity(opacity * 0.85)
                        .blur(radius: 1)
                }

                ForEach(0..<24, id: \.self) { index in
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [.white.opacity(0.6), .clear],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 400, height: 4)
                        .offset(x: 200)
                        .rotationEffect(.degrees(Double(index) * 15 - rotation * 1.8))
                        .opacity(opacity * 0.6)
                }
            }

            ForEach(0..<80, id: \.self) { index in
                let angle = Double(index) * (360.0 / 80.0)
                let radius = CGFloat.random(in: 120...300)
                let size = CGFloat.random(in: 2...6)

                Circle()
                    .fill(
                        RadialGradient(
                            colors: [.white, rarityColors[1].opacity(0.8), .clear],
                            center: .center,
                            startRadius: 0,
                            endRadius: size / 2
                        )
                    )
                    .frame(width: size, height: size)
                    .position(
                        x: UIScreen.main.bounds.width / 2 + cos(angle * .pi / 180) * radius,
                        y: UIScreen.main.bounds.height / 2 + sin(angle * .pi / 180) * radius
                    )
                    .opacity(particleOpacity * Double.random(in: 0.5...1.0))
                    .blur(radius: 0.5)
            }

            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                .white.opacity(0.95),
                                rarityColors[0].opacity(0.7),
                                rarityColors[1].opacity(0.4),
                                .clear
                            ],
                            center: .center,
                            startRadius: 20,
                            endRadius: 220
                        )
                    )
                    .frame(width: 440, height: 440)
                    .scaleEffect(pulseScale)
                    .opacity(opacity * 0.9)
                    .blur(radius: 8)

                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                .white.opacity(1.0),
                                rarityColors[1].opacity(0.8),
                                rarityColors[0].opacity(0.4)
                            ],
                            center: .center,
                            startRadius: 30,
                            endRadius: 140
                        )
                    )
                    .frame(width: 280, height: 280)
                    .scaleEffect(scale)
                    .opacity(opacity)
                    .blur(radius: 3)

                ZStack {
                    Circle()
                        .stroke(
                            LinearGradient(
                                colors: [.white, rarityColors[0].opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 6
                        )
                        .frame(width: 200, height: 200)
                        .shadow(color: .white.opacity(0.8), radius: 15)

                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    .white.opacity(0.9),
                                    rarityColors[1].opacity(0.6),
                                    rarityColors[0].opacity(0.3)
                                ],
                                center: .center,
                                startRadius: 0,
                                endRadius: 90
                            )
                        )
                        .frame(width: 180, height: 180)
                }
                .scaleEffect(scale)
                .opacity(opacity)
                .shadow(color: rarityColors[0].opacity(0.9), radius: 30)
            }
        }
        .onAppear {
            startAnimation()
        }
    }

    private func startAnimation() {
        withAnimation(.easeOut(duration: 0.5)) {
            opacity = 1.0
            scale = 1.1
            ringScale = 1.0
        }

        withAnimation(.easeOut(duration: 1.2)) {
            energyWave = 2.0
        }

        withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
            pulseScale = 1.15
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            starBurst = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            showRays = true

            withAnimation(.linear(duration: 4.0).repeatForever(autoreverses: false)) {
                rotation = 360
            }

            withAnimation(.linear(duration: 6.0).repeatForever(autoreverses: false)) {
                hexagonRotation = -360
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            withAnimation(.easeOut(duration: 0.5)) {
                particleOpacity = 1.0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                scale = 1.0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.5).repeatCount(3, autoreverses: true)) {
                scale = 1.12
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
            withAnimation(.easeOut(duration: 0.5)) {
                opacity = 0
                scale = 1.4
                particleOpacity = 0
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                guard !didFinish else { return }
                didFinish = true
                onFinished()
            }
        }
    }
}

private struct HexagonShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2

        for i in 0..<6 {
            let angle = CGFloat(i) * .pi / 3
            let point = CGPoint(
                x: center.x + radius * cos(angle),
                y: center.y + radius * sin(angle)
            )

            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }

        path.closeSubpath()
        return path
    }
}

private struct DiamondShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
