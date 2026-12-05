//
//  SettingsView.swift
//  TrackWeight
//

import OpenMultitouchSupport
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var loc: LocalizationManager
    @StateObject private var viewModel = ContentViewModel()
    @State private var showDebugView = false

    var body: some View {
        VStack(spacing: 0) {
            // Minimal Header
            Text(loc.t("common.settings"))
                .font(.title)
                .fontWeight(.medium)
                .padding(.top, 32)
                .padding(.bottom, 32)

            // Settings Cards
            VStack(spacing: 20) {
                // Language Card —— 多语言切换入口
                SettingsCard {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 10) {
                            Image(systemName: "globe")
                                .font(.headline)
                                .foregroundColor(.accentColor)
                            Text(loc.t("common.language"))
                                .font(.headline)
                                .fontWeight(.medium)
                            Spacer()
                        }

                        Picker("", selection: $loc.language) {
                            ForEach(AppLanguage.allCases) { lang in
                                Text(lang.displayName).tag(lang)
                            }
                        }
                        .pickerStyle(.segmented)
                        .labelsHidden()

                        Text(loc.t("settings.languageHint"))
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                // Device Card
                SettingsCard {
                    VStack(spacing: 20) {
                        // Status Row
                        HStack {
                            HStack(spacing: 12) {
                                Text(loc.t("settings.trackpad"))
                                    .font(.headline)
                                    .fontWeight(.medium)
                            }

                            Spacer()

                            if !viewModel.availableDevices.isEmpty {
                                Text(loc.t("settings.devices", viewModel.availableDevices.count))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        // Device Selector
                        if !viewModel.availableDevices.isEmpty {
                            HStack {
                                Picker("", selection: Binding(
                                    get: { viewModel.selectedDevice },
                                    set: { device in
                                        if let device = device {
                                            viewModel.selectDevice(device)
                                        }
                                    }
                                )) {
                                    ForEach(viewModel.availableDevices, id: \.self) { device in
                                        Text(device.deviceName)
                                            .tag(device as OMSDeviceInfo?)
                                    }
                                }
                                .pickerStyle(MenuPickerStyle())

                                Spacer()
                            }
                        } else {
                            HStack {
                                Text(loc.t("settings.noDevices"))
                                    .foregroundColor(.secondary)
                                Spacer()
                            }
                        }
                    }
                }

                // Debug Card
                SettingsCard {
                    Button(action: { showDebugView = true }) {
                        HStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(loc.t("settings.debugConsole"))
                                    .font(.headline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.primary)

                                Text(loc.t("settings.debugDesc"))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.secondary.opacity(0.6))
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(CardButtonStyle())
                }
            }
            .frame(maxWidth: 480)
            .padding(.horizontal, 40)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(NSColor.windowBackgroundColor))
        .sheet(isPresented: $showDebugView) {
            DebugView()
                .frame(minWidth: 700, minHeight: 500)
                .environmentObject(loc)
        }
        .onAppear {
            viewModel.loadDevices()
        }
    }
}

struct SettingsCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack {
            content
        }
        .padding(24)
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.03), radius: 1, x: 0, y: 1)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

struct CardButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}
