//
//  HomeView.swift
//  TrackWeight
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var loc: LocalizationManager
    let onBegin: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            // 顶部语言切换——首页即可见，无需进入设置
            HStack {
                Spacer()
                Menu {
                    Picker("", selection: $loc.language) {
                        ForEach(AppLanguage.allCases) { lang in
                            Text(lang.displayName).tag(lang)
                        }
                    }
                    .pickerStyle(.inline)
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "globe")
                        Text(loc.currentDisplayName)
                    }
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule().fill(Color.secondary.opacity(0.1))
                    )
                }
                .menuStyle(.borderlessButton)
                .fixedSize()
            }
            .padding(.horizontal, 24)
            .padding(.top, 14)

            // 主体内容用 ScrollView 包裹，保证任何窗口高度下「开始」按钮都可见
            ScrollView {
                VStack(spacing: 26) {
                    // Title section
                    VStack(spacing: 12) {
                        Image(systemName: "scalemass")
                            .font(.system(size: 66, weight: .ultraLight))
                            .foregroundStyle(Color.blue)

                        Text("TrackWeight")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .teal, .cyan],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    }
                    .padding(.top, 8)

                    // Description section
                    VStack(spacing: 16) {
                        Text(loc.t("home.tagline"))
                            .font(.system(size: 17, weight: .semibold, design: .rounded))
                            .foregroundStyle(Color.primary)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: 560)

                        // Limitations section
                        VStack(spacing: 12) {
                            Text(loc.t("home.importantLimitations"))
                                .font(.system(size: 15, weight: .semibold))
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
                        .padding(.horizontal, 24)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .foregroundColor(Color.orange.opacity(0.05))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(Color.orange.opacity(0.2), lineWidth: 1)
                                )
                        )
                        .frame(maxWidth: 500)

                        // 最大重量警告
                        WarningBanner(text: loc.t("warning.maxWeight"))
                            .frame(maxWidth: 500)
                    }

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
                    .padding(.bottom, 10)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 40)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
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
