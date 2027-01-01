//
//  WarningBanner.swift
//  TrackWeight
//

import SwiftUI

struct WarningBanner: View {
    let text: String
    var compact: Bool = false

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: compact ? 12 : 14, weight: .semibold))
                .foregroundStyle(TrackWeightTheme.warning)
            Text(text)
                .font(.system(size: compact ? 12 : 13, weight: .semibold))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.leading)
        }
        .padding(.horizontal, compact ? 12 : 16)
        .padding(.vertical, compact ? 9 : 11)
        .frame(maxWidth: 560, alignment: .leading)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(TrackWeightTheme.warning.opacity(0.35), lineWidth: 1)
        }
    }
}
