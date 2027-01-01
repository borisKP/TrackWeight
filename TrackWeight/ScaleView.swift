//
//  ScaleView.swift
//  TrackWeight
//

import SwiftUI

struct ScaleView: View {
    @EnvironmentObject private var loc: LocalizationManager
    @EnvironmentObject private var units: WeightUnitManager
    @StateObject private var viewModel = ScaleViewModel()
    @AppStorage("TrackWeight.scaleAnimationStyle") private var animationStyleRaw = ScaleAnimationStyle.digital.rawValue
    @State private var scaleCompression: CGFloat = 0
    @State private var keyMonitor: Any?

    private var animationStyle: ScaleAnimationStyle {
        ScaleAnimationStyle(rawValue: animationStyleRaw) ?? .digital
    }

    var body: some View {
        GeometryReader { geometry in
            let scaleFactor = min(
                1.15,
                max(0.62, geometry.size.width / 720),
                max(0.62, (geometry.size.height - 300) / 330)
            )

            TechBackground {
                VStack(spacing: 14) {
                    HStack(alignment: .top, spacing: 12) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text(loc.t("scale.title"))
                                .font(.system(size: min(max(geometry.size.width * 0.05, 24), 38), weight: .bold, design: .rounded))
                                .foregroundStyle(TrackWeightTheme.accentGradient)
                                .minimumScaleFactor(0.7)
                                .lineLimit(1)
                            Text(loc.t("scale.placeFinger"))
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                                .opacity(viewModel.hasTouch ? 0 : 1)
                                .animation(.easeInOut(duration: 0.25), value: viewModel.hasTouch)
                        }
                        Spacer(minLength: 8)
                        HStack(spacing: 8) {
                            animationPager
                            SignalBadge(title: viewModel.hasTouch ? loc.t("scale.statusLive") : loc.t("scale.statusReady"), isActive: viewModel.hasTouch)
                        }
                    }
                    .frame(maxWidth: .infinity)

                    WarningBanner(text: loc.t("warning.maxWeight"))
                        .frame(maxWidth: .infinity, alignment: .center)

                    Spacer(minLength: 4)

                    CartoonScaleView(
                        weight: viewModel.currentWeight,
                        unit: units.unit,
                        hasTouch: viewModel.hasTouch,
                        compression: $scaleCompression,
                        animationStyle: animationStyle,
                        scaleFactor: scaleFactor
                    )

                    Spacer(minLength: 4)

                    VStack(spacing: 9) {
                        if viewModel.hasTouch {
                            HStack(spacing: 7) {
                                Image(systemName: "command")
                                Text(loc.t("scale.pressSpace"))
                            }
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 7)
                            .background(.thinMaterial, in: Capsule())
                            .lineLimit(1)
                        }

                        Button {
                            TrackWeightSound.play(.zero)
                            viewModel.zeroScale()
                        } label: {
                            Label(loc.t("scale.zero"), systemImage: "scope")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(width: 164, height: 44)
                                .background(TrackWeightTheme.accentGradient, in: Capsule())
                                .overlay(Capsule().stroke(.white.opacity(0.24), lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                        .opacity(viewModel.hasTouch ? 1 : 0.36)
                        .disabled(!viewModel.hasTouch)
                    }
                    .padding(.bottom, 2)
                }
                .padding(.horizontal, max(geometry.size.width * 0.055, 22))
                .padding(.vertical, 18)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .focusable()
        .modifier(FocusEffectModifier())
        .onChange(of: viewModel.currentWeight) { newWeight in
            withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                scaleCompression = CGFloat(min(newWeight / 100.0, 0.2))
            }
        }
        .onChange(of: viewModel.hasTouch) { isTouching in
            TrackWeightSound.play(isTouching ? .touchStart : .touchEnd)
        }
        .onAppear {
            viewModel.startListening()
            setupKeyMonitoring()
        }
        .onDisappear {
            viewModel.stopListening()
            removeKeyMonitoring()
        }
    }

    private var animationPager: some View {
        HStack(spacing: 3) {
            Button { moveAnimation(by: -1) } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 10, weight: .bold))
                    .frame(width: 24, height: 26)
            }
            .buttonStyle(.plain)

            VStack(spacing: 1) {
                Image(systemName: animationStyle.icon)
                    .font(.system(size: 11, weight: .semibold))
                Text(animationStyle.localizedDisplayName(using: loc))
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
            }
            .foregroundStyle(TrackWeightTheme.cyan)
            .frame(minWidth: 78, maxWidth: 96)
            .frame(height: 28)
            .contentShape(Rectangle())

            Button { moveAnimation(by: 1) } label: {
                Image(systemName: "chevron.right")
                    .font(.system(size: 10, weight: .bold))
                    .frame(width: 24, height: 26)
            }
            .buttonStyle(.plain)
        }
        .foregroundStyle(TrackWeightTheme.cyan)
        .padding(.horizontal, 5)
        .frame(height: 34)
        .background(.thinMaterial, in: Capsule())
        .overlay(Capsule().stroke(TrackWeightTheme.cyan.opacity(0.35), lineWidth: 1))
        .fixedSize(horizontal: true, vertical: true)
        .contentShape(Capsule())
        .gesture(
            DragGesture(minimumDistance: 18)
                .onEnded { value in
                    if value.translation.width < -24 { moveAnimation(by: 1) }
                    if value.translation.width > 24 { moveAnimation(by: -1) }
                }
        )
        .help(loc.t("settings.animation"))
        .animation(.easeInOut(duration: 0.2), value: animationStyleRaw)
    }

    private func moveAnimation(by delta: Int) {
        let styles = ScaleAnimationStyle.allCases
        guard let index = styles.firstIndex(of: animationStyle) else { return }
        let next = (index + delta + styles.count) % styles.count
        animationStyleRaw = styles[next].rawValue
    }

    private func setupKeyMonitoring() {
        keyMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { event in
            if event.keyCode == 49 && viewModel.hasTouch {
                TrackWeightSound.play(.zero)
                viewModel.zeroScale()
            }
            return event
        }
    }

    private func removeKeyMonitoring() {
        if let monitor = keyMonitor {
            NSEvent.removeMonitor(monitor)
            keyMonitor = nil
        }
    }
}

/// Six selectable motion profiles, including a refined version of the original scale.
struct CartoonScaleView: View {
    @EnvironmentObject private var loc: LocalizationManager
    let weight: Float
    let unit: WeightUnit
    let hasTouch: Bool
    @Binding var compression: CGFloat
    let animationStyle: ScaleAnimationStyle
    let scaleFactor: CGFloat
    @State private var phase: CGFloat = 0
    @State private var touchProgress: CGFloat = 0
    @State private var pressPulse: CGFloat = 0

    private var valueText: String { unit.format(grams: weight, loc: loc) }
    private var normalizedWeight: CGFloat { min(max(CGFloat(weight) / 3500, 0), 1) }

    var body: some View {
        animationContent
            .frame(width: 330 * scaleFactor, height: 330 * scaleFactor)
            .scaleEffect(1 - compression * 0.035)
            .animation(.spring(response: 0.4, dampingFraction: 0.8), value: compression)
            .onAppear {
                touchProgress = hasTouch ? 1 : 0
                withAnimation(.linear(duration: 6).repeatForever(autoreverses: false)) {
                    phase = .pi * 2
                }
            }
            .onChange(of: hasTouch) { touching in
                withAnimation(.spring(response: 0.46, dampingFraction: 0.74)) {
                    touchProgress = touching ? 1 : 0
                }
                if touching {
                    withAnimation(.easeOut(duration: 0.13)) { pressPulse = 1 }
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.68).delay(0.08)) { pressPulse = 0 }
                }
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("TrackWeight reading")
            .accessibilityValue(valueText)
    }

    @ViewBuilder
    private var animationContent: some View {
        switch animationStyle {
        case .digital: digitalStyle
        case .compression: compressionStyle
        case .bars: barsStyle
        case .radar: radarStyle
        case .minimal: minimalStyle
        case .original: originalStyle
        }
    }

    private var statusLine: some View {
        HStack(spacing: 7) {
            Circle()
                .fill(hasTouch ? TrackWeightTheme.cyan : .secondary)
                .frame(width: 7, height: 7)
                .shadow(color: hasTouch ? TrackWeightTheme.cyan : .clear, radius: 7)
            Text(loc.t(hasTouch ? "scale.statusLive" : "scale.statusReady"))
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundStyle(hasTouch ? TrackWeightTheme.cyan : .secondary)
        }
    }

    private var digitalStyle: some View {
        ZStack {
            hudBase
            Circle()
                .stroke(.white.opacity(0.10), style: StrokeStyle(lineWidth: 1, dash: [2, 7]))
                .padding(29)
            Circle()
                .stroke(TrackWeightTheme.accentAngularGradient, lineWidth: 3)
                .padding(10)
            Circle()
                .trim(from: 0.02, to: 0.12 + 0.15 * touchProgress)
                .stroke(TrackWeightTheme.cyan, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                .rotationEffect(.degrees(-90 + Double(phase * 57.2958 * touchProgress)))
                .shadow(color: TrackWeightTheme.cyan.opacity(0.75), radius: 8)
                .padding(10)
                .opacity(0.65 + 0.35 * touchProgress)
                .scaleEffect(1 + pressPulse * 0.025)
            tickMarks
            VStack(spacing: 14) {
                statusLine
                stableValue(fontSize: 39 * scaleFactor)
            }
        }
    }

    /// A compact, line-art interaction symbol for pressing the trackpad.
    private var compressionStyle: some View {
        let pressure = min(max(compression / 0.2, 0), 1)

        return VStack(spacing: 12) {
            Image("FingerPress")
                .resizable()
                .scaledToFit()
                .frame(width: 292 * scaleFactor, height: 194 * scaleFactor)
                .scaleEffect(x: 1 - pressure * 0.012, y: 1 + pressure * 0.008)
                .offset(y: pressure * 8 * scaleFactor)
                .shadow(color: TrackWeightTheme.cyan.opacity(0.18), radius: 12)
                .frame(height: 204 * scaleFactor)

            VStack(spacing: 9) {
                statusLine
                stableValue(fontSize: 34 * scaleFactor)
                Capsule()
                    .fill(TrackWeightTheme.cyan.opacity(0.5))
                    .frame(width: 76 * scaleFactor, height: 2 * scaleFactor)
            }
        }
        .padding(.vertical, 6 * scaleFactor)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(hudPanel)
        .scaleEffect(1 + pressPulse * 0.012)
        .animation(.spring(response: 0.55, dampingFraction: 0.72), value: compression)
    }

    private var barsStyle: some View {
        VStack(spacing: 16) {
            statusLine
            stableValue(fontSize: 34 * scaleFactor)
            HStack(alignment: .bottom, spacing: 8) {
                ForEach(0..<12, id: \.self) { index in
                    let pressure = 0.16 + normalizedWeight * 0.68
                    let movement = (0.08 + normalizedWeight * 0.30) * abs(sin(Double(index) * 0.62 + Double(phase)))
                    let level = min(1, pressure + movement)
                    Capsule()
                        .fill(LinearGradient(colors: [TrackWeightTheme.cyan, TrackWeightTheme.violet], startPoint: .bottom, endPoint: .top))
                        .frame(width: 9 * scaleFactor, height: max(16, 105 * CGFloat(level) * scaleFactor))
                        .opacity(hasTouch ? 1 : 0.32)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(hudPanel)
    }

    private var radarStyle: some View {
        ZStack {
            hudBase
            ForEach(1..<4, id: \.self) { ring in
                Circle().stroke(TrackWeightTheme.cyan.opacity(0.18), lineWidth: 1).padding(CGFloat(ring) * 32)
            }
            Rectangle()
                .fill(LinearGradient(colors: [TrackWeightTheme.cyan.opacity(0.85), .clear], startPoint: .top, endPoint: .bottom))
                .frame(width: 2, height: 138)
                .offset(y: -69)
                .rotationEffect(.degrees(Double(phase * 57.2958)))
                .opacity(touchProgress)
                .scaleEffect(y: 0.75 + 0.25 * touchProgress)
            Circle()
                .stroke(TrackWeightTheme.cyan.opacity(0.45 * touchProgress), lineWidth: 2)
                .padding(58)
                .scaleEffect(0.92 + pressPulse * 0.08)
            VStack(spacing: 14) { statusLine; stableValue(fontSize: 34 * scaleFactor) }
        }
    }

    /// The original TrackWeight scale, rebuilt with the current HUD palette.
    private var originalStyle: some View {
        VStack(spacing: 7) {
            Capsule()
                .fill(LinearGradient(colors: [.white.opacity(0.28), TrackWeightTheme.cyan.opacity(0.55)], startPoint: .top, endPoint: .bottom))
                .frame(width: 210 * scaleFactor, height: 16 * scaleFactor)
                .overlay(Capsule().stroke(TrackWeightTheme.cyan.opacity(0.55), lineWidth: 1))
                .offset(y: compression * 22)
                .shadow(color: TrackWeightTheme.cyan.opacity(0.4), radius: 12)

            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(LinearGradient(colors: [Color(red: 0.13, green: 0.18, blue: 0.29), Color(red: 0.04, green: 0.07, blue: 0.14)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 250 * scaleFactor, height: 170 * scaleFactor)
                    .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(TrackWeightTheme.cyan.opacity(0.58), lineWidth: 1.4))
                    .shadow(color: TrackWeightTheme.blue.opacity(0.28), radius: 18, y: 10)

                VStack(spacing: 10) {
                    statusLine
                    Text(valueText)
                        .font(.system(size: min(max(31 * scaleFactor, 24), 42), weight: .bold, design: .monospaced))
                        .foregroundStyle(.white)
                        .shadow(color: TrackWeightTheme.cyan.opacity(hasTouch ? 0.8 : 0), radius: 8)
                    HStack(spacing: 24 * scaleFactor) {
                        Circle().fill(.white.opacity(0.82)).frame(width: 8 * scaleFactor, height: 8 * scaleFactor)
                        Circle().fill(.white.opacity(0.82)).frame(width: 8 * scaleFactor, height: 8 * scaleFactor)
                    }
                    RoundedRectangle(cornerRadius: 2)
                        .fill(.white.opacity(0.85))
                        .frame(width: 22 * scaleFactor, height: 2 * scaleFactor)
                }
                .offset(y: 16 * scaleFactor)
            }

            HStack(spacing: 128 * scaleFactor) {
                RoundedRectangle(cornerRadius: 4).fill(.white.opacity(0.4)).frame(width: 13 * scaleFactor, height: 25 * scaleFactor)
                RoundedRectangle(cornerRadius: 4).fill(.white.opacity(0.4)).frame(width: 13 * scaleFactor, height: 25 * scaleFactor)
            }
            .offset(y: -4 * scaleFactor)
        }
        .scaleEffect(1 + pressPulse * 0.02)
        .animation(.spring(response: 0.55, dampingFraction: 0.72), value: compression)
    }

    private var minimalStyle: some View {
        VStack(spacing: 16) {
            statusLine
            stableValue(fontSize: 43 * scaleFactor)
            Rectangle().fill(TrackWeightTheme.cyan.opacity(0.45)).frame(width: 92, height: 2)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(hudPanel)
    }

    private var hudBase: some View {
        Circle()
            .fill(.black.opacity(0.18))
            .overlay(Circle().stroke(.white.opacity(0.08), lineWidth: 1))
            .shadow(color: TrackWeightTheme.blue.opacity(0.24), radius: 30)
    }

    private var hudPanel: some View {
        RoundedRectangle(cornerRadius: 24, style: .continuous)
            .fill(.black.opacity(0.22))
            .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(.white.opacity(0.12), lineWidth: 1))
    }

    private func stableValue(fontSize: CGFloat) -> some View {
        Text(valueText)
            .font(.system(size: min(max(fontSize, 24), 46), weight: .bold, design: .monospaced))
            .foregroundStyle(.primary)
            .minimumScaleFactor(0.58)
            .lineLimit(1)
            .transaction { transaction in transaction.animation = nil }
    }

    private var tickMarks: some View {
        ForEach(0..<24, id: \.self) { index in
            Rectangle()
                .fill(index.isMultiple(of: 3) ? TrackWeightTheme.cyan.opacity(0.9) : .white.opacity(0.25))
                .frame(width: index.isMultiple(of: 3) ? 2 : 1, height: index.isMultiple(of: 3) ? 12 : 6)
                .offset(y: -145)
                .rotationEffect(.degrees(Double(index) * 15))
        }
    }
}

struct FocusEffectModifier: ViewModifier {
    func body(content: Content) -> some View {
        if #available(macOS 14.0, *) {
            content.focusEffectDisabled()
        } else {
            content
        }
    }
}

#Preview {
    ScaleView()
        .environmentObject(LocalizationManager.shared)
        .environmentObject(WeightUnitManager.shared)
}
