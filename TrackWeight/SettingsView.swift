//
//  SettingsView.swift
//  TrackWeight
//

import OpenMultitouchSupport
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var loc: LocalizationManager
    @EnvironmentObject private var units: WeightUnitManager
    @Environment(\.openWindow) private var openWindow
    @StateObject private var viewModel = ContentViewModel()
    @State private var showDebugView = false
    @AppStorage("TrackWeight.scaleAnimationStyle") private var animationStyleRaw = ScaleAnimationStyle.digital.rawValue
    @AppStorage("TrackWeight.soundEnabled") private var soundEnabled = true

    var body: some View {
        TechBackground {
            ScrollView {
                VStack(spacing: 18) {
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(loc.t("common.settings"))
                                .font(.system(size: 30, weight: .bold, design: .rounded))
                                .foregroundStyle(TrackWeightTheme.accentGradient)
                            Text(loc.t("settings.controlCenter"))
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .tracking(1.2)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        SignalBadge(title: loc.t("common.system"), isActive: true)
                    }
                    .padding(.bottom, 4)

                    SettingsCard {
                        VStack(alignment: .leading, spacing: 12) {
                            SettingsCardHeader(icon: "globe", title: loc.t("common.language"))
                            Picker(loc.t("common.language"), selection: $loc.language) {
                                ForEach(AppLanguage.allCases) { lang in
                                    Text(lang.localizedDisplayName(using: loc)).tag(lang)
                                }
                            }
                            .pickerStyle(.menu)
                            .labelsHidden()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            Text(loc.t("settings.languageHint"))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }

                    SettingsCard {
                        VStack(alignment: .leading, spacing: 12) {
                            SettingsCardHeader(icon: "scalemass", title: loc.t("unit.settings"))
                            Picker(loc.t("unit.title"), selection: $units.unit) {
                                ForEach(WeightUnit.allCases) { unit in
                                    Text(loc.t(unit.detailKey)).tag(unit)
                                }
                            }
                            .pickerStyle(.menu)
                            .labelsHidden()
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }

                    SettingsCard {
                        VStack(alignment: .leading, spacing: 12) {
                            SettingsCardHeader(icon: "sparkles", title: loc.t("settings.animation"))
                            LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                                ForEach(ScaleAnimationStyle.allCases) { style in
                                    AnimationStyleButton(
                                        style: style,
                                        title: style.localizedDisplayName(using: loc),
                                        isSelected: animationStyleRaw == style.rawValue
                                    ) {
                                        animationStyleRaw = style.rawValue
                                    }
                                }
                            }
                            Text(loc.t("settings.animationHint"))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }

                    SettingsCard {
                        VStack(alignment: .leading, spacing: 12) {
                            SettingsCardHeader(icon: "speaker.wave.2", title: loc.t("settings.sound"))
                            HStack(alignment: .center, spacing: 12) {
                                Text(loc.t("settings.soundEnabled"))
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .foregroundStyle(.primary)
                                Spacer(minLength: 16)
                                Toggle("", isOn: $soundEnabled)
                                    .labelsHidden()
                                    .toggleStyle(.switch)
                            }
                            Text(loc.t("settings.soundHint"))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    SettingsCard {
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                SettingsCardHeader(icon: "rectangle.connected.to.line.below", title: loc.t("settings.trackpad"))
                                Spacer()
                                if !viewModel.availableDevices.isEmpty {
                                    Text(loc.t("settings.devices", viewModel.availableDevices.count))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            if !viewModel.availableDevices.isEmpty {
                                Picker("", selection: Binding(
                                    get: { viewModel.selectedDevice },
                                    set: { device in
                                        if let device { viewModel.selectDevice(device) }
                                    }
                                )) {
                                    ForEach(viewModel.availableDevices, id: \.self) { device in
                                        Text(device.deviceName).tag(device as OMSDeviceInfo?)
                                    }
                                }
                                .pickerStyle(.menu)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            } else {
                                Label(loc.t("settings.noDevices"), systemImage: "exclamationmark.circle")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }

                    SettingsRowButton(
                        icon: "terminal",
                        title: loc.t("settings.debugConsole"),
                        subtitle: loc.t("settings.debugDesc"),
                        action: { showDebugView = true }
                    )

                    SettingsRowButton(
                        icon: "info.circle",
                        title: loc.t("settings.about"),
                        subtitle: loc.t("settings.aboutDesc"),
                        action: { openWindow(id: "about") }
                    )

                    WarningBanner(text: loc.t("warning.maxWeight"), compact: true)
                }
                .frame(maxWidth: 520)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 28)
                .padding(.vertical, 24)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .sheet(isPresented: $showDebugView) {
            DebugView()
                .frame(minWidth: 420, minHeight: 360)
                .environmentObject(loc)
        }
        .onAppear { viewModel.loadDevices() }
    }
}

private struct SettingsCardHeader: View {
    let icon: String
    let title: String

    var body: some View {
        Label(title, systemImage: icon)
            .font(.system(size: 14, weight: .bold, design: .rounded))
            .foregroundStyle(.primary)
    }
}

private struct AnimationStyleButton: View {
    let style: ScaleAnimationStyle
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 9) {
                Image(systemName: style.icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(isSelected ? TrackWeightTheme.cyan : .secondary)
                    .frame(width: 22)
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                Spacer(minLength: 0)
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(TrackWeightTheme.cyan)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 10)
            .background(isSelected ? TrackWeightTheme.cyan.opacity(0.14) : .white.opacity(0.045), in: RoundedRectangle(cornerRadius: 11, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 11, style: .continuous).stroke(isSelected ? TrackWeightTheme.cyan.opacity(0.5) : .white.opacity(0.1), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

private struct SettingsRowButton: View {
    let icon: String
    let title: String
    let subtitle: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(TrackWeightTheme.cyan)
                    .frame(width: 28, height: 28)
                    .background(TrackWeightTheme.cyan.opacity(0.12), in: RoundedRectangle(cornerRadius: 8))
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(CardButtonStyle())
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(.white.opacity(0.15), lineWidth: 1))
    }
}

struct SettingsCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        GlassPanel(padding: 20) {
            content
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(maxWidth: .infinity)
    }
}

struct CardButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(configuration.isPressed ? 0.82 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}
