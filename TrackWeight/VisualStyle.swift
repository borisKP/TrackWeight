//
//  VisualStyle.swift
//  TrackWeight
//
//  Shared visual language for the app. Keeping the visual primitives in one
//  place makes new screens feel native to TrackWeight instead of collecting
//  one-off gradients and shadows.
//

import SwiftUI
import AppKit

/// User-selectable motion profiles for the live scale HUD.
enum ScaleAnimationStyle: String, CaseIterable, Identifiable {
    case digital
    case compression
    case bars
    case radar
    case minimal
    case original

    var id: String { rawValue }

    @MainActor func localizedDisplayName(using loc: LocalizationManager) -> String {
        loc.t("animation.\(rawValue)")
    }

    var displayName: String {
        switch self {
        case .digital: return "Digital"
        case .compression: return "Compression"
        case .bars: return "Signal Bars"
        case .radar: return "Radar Sweep"
        case .minimal: return "Minimal"
        case .original: return "Original"
        }
    }

    var icon: String {
        switch self {
        case .digital: return "number.circle"
        case .compression: return "arrow.down.to.line"
        case .bars: return "chart.bar.fill"
        case .radar: return "dot.radiowaves.left.and.right"
        case .minimal: return "circle"
        case .original: return "scalemass"
        }
    }
}

enum TrackWeightSoundCue {
    case touchStart
    case touchEnd
    case zero

    var systemName: String {
        switch self {
        case .touchStart: return "Pop"
        case .touchEnd: return "Tink"
        case .zero: return "Glass"
        }
    }
}

enum TrackWeightSound {
    static let enabledKey = "TrackWeight.soundEnabled"

    static func play(_ cue: TrackWeightSoundCue) {
        guard UserDefaults.standard.object(forKey: enabledKey) as? Bool ?? true else { return }
        if let sound = NSSound(named: cue.systemName) {
            sound.volume = 0.42
            sound.play()
        } else {
            NSSound.beep()
        }
    }
}

enum TrackWeightTheme {
    static let cyan = Color(red: 0.18, green: 0.88, blue: 0.96)
    static let blue = Color(red: 0.24, green: 0.42, blue: 1.00)
    static let violet = Color(red: 0.52, green: 0.32, blue: 1.00)
    static let warning = Color.orange

    static var accentGradient: LinearGradient {
        LinearGradient(
            colors: [blue, cyan],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static var accentAngularGradient: AngularGradient {
        AngularGradient(
            colors: [cyan, blue, violet, cyan],
            center: .center
        )
    }
}

struct TechBackground<Content: View>: View {
    @Environment(\.colorScheme) private var colorScheme
    private let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            Color(nsColor: .windowBackgroundColor)
                .ignoresSafeArea()

            RadialGradient(
                colors: [TrackWeightTheme.blue.opacity(colorScheme == .dark ? 0.18 : 0.08), .clear],
                center: .topLeading,
                startRadius: 10,
                endRadius: 520
            )
            .ignoresSafeArea()

            RadialGradient(
                colors: [TrackWeightTheme.cyan.opacity(colorScheme == .dark ? 0.10 : 0.04), .clear],
                center: .bottomTrailing,
                startRadius: 10,
                endRadius: 460
            )
            .ignoresSafeArea()

            Canvas { context, size in
                let spacing: CGFloat = 32
                var path = Path()
                stride(from: 0, through: size.width, by: spacing).forEach { x in
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: size.height))
                }
                stride(from: 0, through: size.height, by: spacing).forEach { y in
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: size.width, y: y))
                }
                context.stroke(path, with: .color(.primary.opacity(colorScheme == .dark ? 0.035 : 0.018)), lineWidth: 0.5)
            }
            .ignoresSafeArea()

            content
        }
    }
}

struct GlassPanel<Content: View>: View {
    let padding: CGFloat
    private let content: Content

    init(padding: CGFloat = 20, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [.white.opacity(0.28), TrackWeightTheme.cyan.opacity(0.14), .white.opacity(0.06)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            }
            .shadow(color: TrackWeightTheme.blue.opacity(0.10), radius: 22, y: 10)
    }
}

struct SignalBadge: View {
    let title: String
    let isActive: Bool

    var body: some View {
        HStack(spacing: 7) {
            Circle()
                .fill(isActive ? TrackWeightTheme.cyan : .secondary)
                .frame(width: 7, height: 7)
                .shadow(color: isActive ? TrackWeightTheme.cyan : .clear, radius: 6)
            Text(title)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
        }
        .foregroundStyle(isActive ? TrackWeightTheme.cyan : .secondary)
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .frame(height: 34)
        .background(.thinMaterial, in: Capsule())
        .overlay(Capsule().stroke(isActive ? TrackWeightTheme.cyan.opacity(0.35) : .secondary.opacity(0.2), lineWidth: 1))
    }
}

struct FeatureChip: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(TrackWeightTheme.cyan)
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 13, style: .continuous))
    }
}
