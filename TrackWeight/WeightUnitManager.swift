//
//  WeightUnitManager.swift
//  TrackWeight
//
//  重量单位换算：底层读数统一为克（g），显示时按所选单位换算。
//

import SwiftUI
import Combine

/// 支持的重量单位
enum WeightUnit: String, CaseIterable, Identifiable {
    case gram = "g"
    case kilogram = "kg"
    case ounce = "oz"
    case pound = "lb"
    case jin = "jin"   // 市斤 = 500 g

    var id: String { rawValue }

    /// 本地化键（在各语言表中）
    var localizationKey: String {
        switch self {
        case .gram: return "unit.gram"
        case .kilogram: return "unit.kilogram"
        case .ounce: return "unit.ounce"
        case .pound: return "unit.pound"
        case .jin: return "unit.jin"
        }
    }

    /// 带专业括号说明的本地化键（如「斤（中国市斤，1 斤 = 500 克 = 0.5 千克）」）
    var detailKey: String {
        switch self {
        case .gram: return "unit.gram.detail"
        case .kilogram: return "unit.kilogram.detail"
        case .ounce: return "unit.ounce.detail"
        case .pound: return "unit.pound.detail"
        case .jin: return "unit.jin.detail"
        }
    }

    /// 克 → 该单位的换算系数（显示值 = 克值 / factor）
    var gramsPerUnit: Double {
        switch self {
        case .gram: return 1
        case .kilogram: return 1000
        case .ounce: return 28.349523125
        case .pound: return 453.59237
        case .jin: return 500
        }
    }

    /// 显示小数位
    var fractionDigits: Int {
        switch self {
        case .gram, .jin: return 1
        case .kilogram: return 3
        case .ounce, .pound: return 2
        }
    }

    /// 克值 → 当前单位的显示字符串
    @MainActor func format(grams: Float, loc: LocalizationManager) -> String {
        let value = Double(grams) / gramsPerUnit
        return String(format: "%.\(fractionDigits)f %@", value, loc.t(localizationKey))
    }
}

@MainActor
final class WeightUnitManager: ObservableObject {
    static let shared = WeightUnitManager()

    private enum StorageKey { static let unit = "TrackWeight.weightUnit" }

    @Published var unit: WeightUnit {
        didSet { UserDefaults.standard.set(unit.rawValue, forKey: StorageKey.unit) }
    }

    private init() {
        let saved = UserDefaults.standard.string(forKey: StorageKey.unit) ?? ""
        self.unit = WeightUnit(rawValue: saved) ?? .gram
    }
}
