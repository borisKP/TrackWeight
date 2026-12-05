//
//  WarningBanner.swift
//  TrackWeight
//
//  可复用的 ⚠️ 警告横幅，用于显示最大重量等提示。
//

import SwiftUI

struct WarningBanner: View {
    @EnvironmentObject private var loc: LocalizationManager
    let text: String
    /// 设置页等窄容器中使用略紧凑的内边距；字体大小与三处保持一致。
    var compact: Bool = false

    var body: some View {
        // 宽度贴合文字、整体左右居中，避免铺满窗口的宽黄框。
        // 三处（首页 / 称重 / 引导 / 设置）统一加大字号。
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text("⚠️")
                .font(.system(size: 16))
            Text(text)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color.orange)
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, compact ? 12 : 14)
        .padding(.vertical, compact ? 8 : 10)
        .frame(maxWidth: 560)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.orange.opacity(0.10))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.orange.opacity(0.25), lineWidth: 1)
        )
    }
}
