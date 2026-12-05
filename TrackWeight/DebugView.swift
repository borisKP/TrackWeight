//
//  DebugView.swift
//  TrackWeight
//
//  Created by Takuto Nakamura on 2024/03/02.
//

import OpenMultitouchSupport
import SwiftUI

struct DebugView: View {
    @EnvironmentObject private var loc: LocalizationManager
    @StateObject var viewModel = ContentViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        // 整体用 GeometryReader 让画布随窗口尺寸弹性变化，避免小窗口下内容溢出
        GeometryReader { geo in
            VStack(spacing: 12) {
                // Header with close button
                HStack {
                    Text(loc.t("debug.title"))
                        .font(.title2)
                        .fontWeight(.semibold)

                    Spacer()

                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.secondary)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .help(loc.t("debug.close"))
                }

                // Device Selector
                if !viewModel.availableDevices.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(loc.t("debug.trackpadDevice"))
                            .font(.headline)
                        Picker(loc.t("debug.selectDevice"), selection: Binding(
                            get: { viewModel.selectedDevice },
                            set: { device in
                                if let device = device {
                                    viewModel.selectDevice(device)
                                }
                            }
                        )) {
                            ForEach(viewModel.availableDevices, id: \.self) { device in
                                Text("\(device.deviceName) (ID: \(device.deviceID))")
                                    .tag(device as OMSDeviceInfo?)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                // Start / Stop
                HStack {
                    if viewModel.isListening {
                        Button { viewModel.stop() } label: { Text(loc.t("common.stop")) }
                    } else {
                        Button { viewModel.start() } label: { Text(loc.t("common.start")) }
                    }
                    Spacer()
                }

                // 画布：占满剩余空间，最小尺寸保底，随窗口弹性伸缩
                Canvas { context, size in
                    viewModel.touchData.forEach { touch in
                        let path = makeEllipse(touch: touch, size: size)
                        context.fill(path, with: .color(.primary.opacity(Double(touch.total))))
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .frame(minHeight: 200)
                .border(Color.primary)
            }
            .padding()
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .frame(minWidth: 420, minHeight: 360)
        .onAppear {
            viewModel.onAppear()
        }
        .onDisappear {
            viewModel.onDisappear()
        }
    }

    private func makeEllipse(touch: OMSTouchData, size: CGSize) -> Path {
        let x = Double(touch.position.x) * size.width
        let y = Double(1.0 - touch.position.y) * size.height
        let u = size.width / 100.0
        let w = Double(touch.axis.major) * u
        let h = Double(touch.axis.minor) * u
        return Path(ellipseIn: CGRect(x: -0.5 * w, y: -0.5 * h, width: w, height: h))
            .rotation(.radians(Double(-touch.angle)), anchor: .topLeading)
            .offset(x: x, y: y)
            .path(in: CGRect(origin: .zero, size: size))
    }
}
