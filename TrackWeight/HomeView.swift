//
//  HomeView.swift
//  TrackWeight
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var loc: LocalizationManager
    let onBegin: () -> Void

    var body: some View {
        TechBackground {
            ScrollView {
                VStack(spacing: 24) {
                    HStack {
                        SignalBadge(title: "Force Touch", isActive: true)
                        Spacer()
                        Menu {
                            ForEach(AppLanguage.allCases) { lang in
                                Button {
                                    loc.language = lang
                                } label: {
                                    HStack {
                                        Text(lang.localizedDisplayName(using: loc))
                                        if loc.language == lang {
                                            Spacer()
                                            Image(systemName: "checkmark")
                                        }
                                    }
                                }
                            }
                        } label: {
                            Label(loc.currentDisplayName, systemImage: "globe")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(.thinMaterial, in: Capsule())
                        }
                        .menuStyle(.borderlessButton)
                        .fixedSize()
                    }

                    VStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(TrackWeightTheme.accentGradient)
                                .frame(width: 116, height: 116)
                                .blur(radius: 18)
                                .opacity(0.55)
                            Circle()
                                .fill(.ultraThinMaterial)
                                .frame(width: 94, height: 94)
                                .overlay(Circle().stroke(TrackWeightTheme.cyan.opacity(0.55), lineWidth: 1))
                            Image(systemName: "scalemass.fill")
                                .font(.system(size: 42, weight: .light))
                                .foregroundStyle(TrackWeightTheme.accentGradient)
                        }

                        Text("TrackWeight")
                            .font(.system(size: 42, weight: .bold, design: .rounded))
                            .foregroundStyle(TrackWeightTheme.accentGradient)

                        Text(loc.t("home.tagline"))
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: 560)
                    }

                    GlassPanel(padding: 18) {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Label(loc.t("home.importantLimitations"), systemImage: "waveform.path.ecg")
                                    .font(.system(size: 13, weight: .bold, design: .rounded))
                                    .foregroundStyle(TrackWeightTheme.warning)
                                Spacer()
                                Text("3.5 kg")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .foregroundStyle(TrackWeightTheme.warning)
                            }

                            VStack(spacing: 8) {
                                LimitationRow(icon: "hand.point.up.left", text: loc.t("home.limit1"))
                                LimitationRow(icon: "chart.line.downtrend.xyaxis", text: loc.t("home.limit2"))
                                LimitationRow(icon: "cube.fill", text: loc.t("home.limit3"))
                            }
                        }
                    }
                    .frame(maxWidth: 560)

                    WarningBanner(text: loc.t("warning.maxWeight"))

                    Button(action: onBegin) {
                        HStack(spacing: 10) {
                            Text(loc.t("common.begin"))
                            Image(systemName: "arrow.up.right")
                        }
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(width: 190, height: 52)
                        .background(TrackWeightTheme.accentGradient, in: Capsule())
                        .overlay(Capsule().stroke(.white.opacity(0.25), lineWidth: 1))
                        .shadow(color: TrackWeightTheme.blue.opacity(0.38), radius: 18, y: 8)
                    }
                    .buttonStyle(.plain)
                    .keyboardShortcut(.defaultAction)
                    .padding(.bottom, 12)
                }
                .frame(maxWidth: 680)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 32)
                .padding(.top, 12)
                .padding(.bottom, 24)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct LimitationRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 11) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(TrackWeightTheme.warning)
                .frame(width: 20)
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.leading)
            Spacer(minLength: 0)
        }
    }
}
