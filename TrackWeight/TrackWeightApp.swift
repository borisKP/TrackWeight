//
//  TrackWeightApp.swift
//  TrackWeight
//
//  Created by Takuto Nakamura on 2024/03/02.
//

import SwiftUI

@main
struct TrackWeightApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(LocalizationManager.shared)
                .environmentObject(WeightUnitManager.shared)
                // RTL 语言（如阿拉伯语）自动镜像布局
                .environment(\.layoutDirection, LocalizationManager.shared.isRTL ? .rightToLeft : .leftToRight)
        }
        .defaultSize(width: 820, height: 700)
        .windowResizability(.contentSize)
        // 关于窗口——支持本地化，署名翻译者
        Window(LocalizationManager.shared.t("common.about"), id: "about") {
            AboutView()
                .environmentObject(LocalizationManager.shared)
                .environment(\.layoutDirection, LocalizationManager.shared.isRTL ? .rightToLeft : .leftToRight)
        }
        .windowResizability(.contentSize)
        .commands {
            AboutCommands()
        }
    }
}

struct AboutCommands: Commands {
    @Environment(\.openWindow) private var openWindow
    var body: some Commands {
        CommandGroup(replacing: .appInfo) {
            Button {
                openWindow(id: "about")
            } label: {
                Text(LocalizationManager.shared.t("common.about"))
            }
        }
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}

// MARK: - About（科技感）
struct AboutView: View {
    @EnvironmentObject private var loc: LocalizationManager

    private var version: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    var body: some View {
        VStack(spacing: 0) {
            // 渐变横幅
            ZStack {
                LinearGradient(
                    colors: [TrackWeightTheme.blue, TrackWeightTheme.cyan, TrackWeightTheme.violet],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                VStack(spacing: 10) {
                    Image(systemName: "scalemass")
                        .font(.system(size: 56, weight: .ultraLight))
                        .foregroundStyle(.white)
                    Text("TrackWeight")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text(loc.t("about.subtitle"))
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .padding(.vertical, 36)
            }

            VStack(alignment: .leading, spacing: 14) {
                AboutRow(title: loc.t("common.version"), value: version)
                Divider()

                // 翻译者：署名 aibanana，标注 AI 翻译
                VStack(alignment: .leading, spacing: 4) {
                    AboutRow(title: loc.t("common.translator"), value: "aibanana")
                    Text(loc.t("common.translatorNote"))
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
                Divider()

                // 原项目
                Link(destination: URL(string: "https://github.com/KrishKrosh/TrackWeight")!) {
                    HStack {
                        Text(loc.t("common.originalProject"))
                        Spacer()
                        Image(systemName: "arrow.up.right.square")
                    }
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.accentColor)
                }

                // 本地化 Fork
                Link(destination: URL(string: "https://github.com/borisKP/TrackWeight")!) {
                    HStack {
                        Text(loc.t("common.forkProject"))
                        Spacer()
                        Image(systemName: "arrow.up.right.square")
                    }
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.accentColor)
                }

                Text(loc.t("about.disclaimer"))
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 4)
            }
            .padding(24)
            .frame(width: 380)
        }
    }
}

private struct AboutRow: View {
    let title: String
    let value: String
    var body: some View {
        HStack {
            Text(title).foregroundColor(.secondary)
            Spacer()
            Text(value).fontWeight(.medium)
        }
        .font(.system(size: 13))
    }
}
