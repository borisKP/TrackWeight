//
//  ScaleViewModel.swift
//  TrackWeight
//

import OpenMultitouchSupport
import SwiftUI
import Combine

@MainActor
final class ScaleViewModel: ObservableObject {
    @Published var currentWeight: Float = 0.0
    @Published private(set) var zeroOffset: Float = 0.0
    @Published private(set) var isListening = false
    @Published var hasTouch = false

    private let manager = OMSManager.shared
    private var task: Task<Void, Never>?
    private var rawWeight: Float = 0.0
    private var smoothedWeight: Float = 0.0
    private let smoothingAlpha: Float = 0.22

    func startListening() {
        guard task == nil else { return }
        zeroOffset = 0.0
        smoothedWeight = 0.0

        guard manager.startListening() else { return }
        isListening = true

        task = Task { [weak self, manager] in
            for await touchData in manager.touchDataStream {
                guard !Task.isCancelled else { break }
                await MainActor.run {
                    self?.processTouchData(touchData)
                }
            }
        }
    }

    func stopListening() {
        task?.cancel()
        task = nil
        if manager.stopListening() {
            isListening = false
        }
        hasTouch = false
        currentWeight = 0.0
        smoothedWeight = 0.0
    }

    func zeroScale() {
        guard hasTouch else { return }
        zeroOffset = rawWeight
        currentWeight = 0.0
        smoothedWeight = rawWeight
    }

    private func processTouchData(_ touchData: [OMSTouchData]) {
        guard let touch = touchData.first else {
            hasTouch = false
            currentWeight = 0.0
            // Keep the tare offset for the current session. Resetting it on
            // every lift made the zero button feel unreliable.
            return
        }

        hasTouch = true
        rawWeight = touch.pressure
        if smoothedWeight == 0 {
            smoothedWeight = rawWeight
        } else {
            smoothedWeight += smoothingAlpha * (rawWeight - smoothedWeight)
        }
        currentWeight = max(0, smoothedWeight - zeroOffset)
    }

    deinit {
        task?.cancel()
        manager.stopListening()
    }
}
