//
//  HomeView.swift
//  TrackWeight
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var loc: LocalizationManager
    let onBegin: () -> Void

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // Title section
            VStack(spacing: 15) {
                Image(systemName: "scalemass")
                    .font(.system(size: 80, weight: .ultraLight))
                    .foregroundStyle(Color.blue)

                Text("TrackWeight")
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .teal, .cyan],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            }

            // Description section
            VStack(spacing: 20) {
                // 拆分为主句 + 说明句，并强制多行布局，避免长文本被截断
                Text(loc.t("home.tagline"))
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.primary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: 560)

                // Limitations section
                VStack(spacing: 12) {
                    Text(loc.t("home.importantLimitations"))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.orange)

                    VStack(spacing: 8) {
                        LimitationRow(
                            icon: "hand.point.up.left",
                            text: loc.t("home.limit1")
                        )
                        LimitationRow(
                            icon: "chart.line.downtrend.xyaxis",
                            text: loc.t("home.limit2")
                        )
                        LimitationRow(
                            icon: "cube.fill",
                            text: loc.t("home.limit3")
                        )
                    }
                }
                .padding(.horizontal, 30)
                .padding(.vertical, 20)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .foregroundColor(Color.orange.opacity(0.05))
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.orange.opacity(0.2), lineWidth: 1)
                        )
                )
                .frame(maxWidth: 500)
            }

            Spacer()

            // Begin button
            Button(action: onBegin) {
                HStack(spacing: 10) {
                    Text(loc.t("common.begin"))
                        .font(.system(size: 18, weight: .semibold))
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(Color.white)
                .frame(width: 140, height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(
                            LinearGradient(
                                colors: [.blue, .teal],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                )
            }
            .buttonStyle(.plain)
            .padding(.vertical, 10)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, 40)
    }
}

struct LimitationRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Color.orange)
                .frame(width: 20)

            Text(text)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Color.secondary)
                .multilineTextAlignment(.leading)

            Spacer()
        }
    }
}
