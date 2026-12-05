//
//  LocalizationManager.swift
//  TrackWeight
//
//  多语言化核心：所有 UI 文案通过本地化键（key）读取，支持应用内即时切换。
//  ---------------------------------------------------------------------------
//  如何新增一门语言（为后续扩展留出空间）：
//    1. 在 AppLanguage 枚举中加一个 case，rawValue 使用标准语言标签（如 "ja"）。
//    2. 在 strings 字典中新增同名语言子字典，把 keys 对应的文案翻译进去即可。
//    3. 在 displayName / localizedName 中补充该语言的显示名。
//  无需改动任何视图代码。
//

import SwiftUI
import Combine

/// 支持的语言。rawValue 为标准语言标签；`system` 表示跟随系统语言。
enum AppLanguage: String, CaseIterable, Identifiable {
    case system
    case english = "en"
    case chinese = "zh-Hans"

    var id: String { rawValue }

    /// 语言中立的显示名（不随当前语言变化，便于在切换列表中辨认）
    var displayName: String {
        switch self {
        case .system: return "System"
        case .english: return "English"
        case .chinese: return "简体中文"
        }
    }
}

/// 语言切换管理器。通过 @EnvironmentObject 注入，改变 language 后所有界面即时刷新。
@MainActor
final class LocalizationManager: ObservableObject {
    static let shared = LocalizationManager()

    private enum StorageKey {
        static let language = "TrackWeight.appLanguage"
    }

    @Published var language: AppLanguage {
        didSet {
            UserDefaults.standard.set(language.rawValue, forKey: StorageKey.language)
        }
    }

    private init() {
        let saved = UserDefaults.standard.string(forKey: StorageKey.language) ?? ""
        self.language = AppLanguage(rawValue: saved) ?? .system
    }

    /// 解析实际生效的语言（system 时跟随系统首选语言）
    private var effectiveLanguage: String {
        switch language {
        case .system:
            let preferred = Locale.current.language.languageCode?.identifier ?? "en"
            return preferred.hasPrefix("zh") ? "zh-Hans" : "en"
        case .english:
            return "en"
        case .chinese:
            return "zh-Hans"
        }
    }

    /// 取本地化文案。缺失时回退英文，再缺失则回退键名本身。
    func t(_ key: String) -> String {
        let table = Self.strings[effectiveLanguage] ?? [:]
        return table[key] ?? Self.strings["en"]?[key] ?? key
    }

    /// 带格式的本地化文案（如 %d 占位）
    func t(_ key: String, _ args: CVarArg...) -> String {
        String(format: t(key), arguments: args)
    }

    /// 当前生效语言的显示名（用于设置页状态展示）
    var currentDisplayName: String {
        switch effectiveLanguage {
        case "zh-Hans": return AppLanguage.chinese.displayName
        default: return AppLanguage.english.displayName
        }
    }

    // MARK: - 文案表
    //
    // 结构：语言标签 -> [本地化键: 文案]
    // 键使用稳定的语义名称；英文（en）作为基准语言，任何语言缺项都会回退到它。
    private static let strings: [String: [String: String]] = [
        "en": [
            // Common
            "common.begin": "Begin",
            "common.start": "Start",
            "common.stop": "Stop",
            "common.grams": "grams",
            "common.settings": "Settings",
            "common.scale": "Scale",
            "common.language": "Language",
            "common.followSystem": "Follow System",
            "common.about": "About TrackWeight",
            "common.version": "Version",
            "common.translator": "Translator",
            "common.originalProject": "Original Project",

            // Language picker
            "lang.system": "Follow System",

            // Home
            "home.tagline": "Transform your MacBook trackpad into a precision scale using Apple's private MultitouchSupport framework to read pressure values with gram-level accuracy.",
            "home.importantLimitations": "Important Limitations",
            "home.limit1": "Requires finger contact for capacitive detection",
            "home.limit2": "May experience pressure drift when placing objects",
            "home.limit3": "Metal/magnetic objects may not work",

            // Tabs
            "tab.guided": "Guided (Experimental)",
            "tab.scale": "Scale",
            "tab.settings": "Settings",

            // Settings
            "settings.trackpad": "Trackpad",
            "settings.devices": "%d device(s)",
            "settings.noDevices": "No devices available",
            "settings.debugConsole": "Debug Console",
            "settings.debugDesc": "Raw touch data & diagnostics",
            "settings.languageDesc": "Choose the display language",
            "settings.languageHint": "Changes apply instantly across the app",

            // Debug
            "debug.title": "Debug Console",
            "debug.close": "Close Debug Console",
            "debug.trackpadDevice": "Trackpad Device:",
            "debug.selectDevice": "Select Device",

            // Guided flow
            "guided.welcomeTitle": "TrackWeight",
            "guided.welcomeDesc": "Turn your trackpad into a precision scale. Place objects and get their weight in grams.",
            "guided.placeItem": "Place your item",
            "guided.placeItemSub": "While maintaining contact with the trackpad, gently place your item. Use as little pressure as possible with your reference finger.",
            "guided.minPressure": "Keep your finger still and apply minimal pressure",
            "guided.holdSteady": "Hold your finger steady",
            "guided.keepThreeSeconds": "Keep your finger on the trackpad for 3 seconds",
            "guided.baseline": "This establishes your baseline pressure",
            "guided.weighing": "Weighing...",
            "guided.releasePressure": "Release pressure while maintaining contact",
            "guided.keepMinPressure": "Keep your finger on the trackpad but apply as little pressure as possible",
            "guided.stabilizing": "Stabilizing...",
            "guided.secondsRemaining": "%ds remaining",
            "guided.result": "Your object weighs",

            // Scale
            "scale.title": "Track Weight",
            "scale.placeFinger": "Place your finger on the trackpad to begin",
            "scale.pressSpace": "Press spacebar or click to zero",
            "scale.zero": "Zero Scale",

            // About
            "about.subtitle": "Multi-language Edition · Trackpad Scale",
            "about.disclaimer": "Experimental tool based on Apple's private MultitouchSupport framework. For educational use only.",
        ],

        "zh-Hans": [
            // Common
            "common.begin": "开始",
            "common.start": "开始",
            "common.stop": "停止",
            "common.grams": "克",
            "common.settings": "设置",
            "common.scale": "称重",
            "common.language": "语言",
            "common.followSystem": "跟随系统",
            "common.about": "关于 TrackWeight",
            "common.version": "版本",
            "common.translator": "翻译者",
            "common.originalProject": "原始项目",

            // Language picker
            "lang.system": "跟随系统",

            // Home
            "home.tagline": "将你的 MacBook 触控板变为一台精密称重仪：借助苹果私有的 MultitouchSupport 框架读取压力数据，实现克级精度测量。",
            "home.importantLimitations": "重要限制",
            "home.limit1": "需手指接触以触发电容感应",
            "home.limit2": "放置物品时可能出现压力漂移",
            "home.limit3": "金属 / 磁性物品可能无法测量",

            // Tabs
            "tab.guided": "引导模式（实验性）",
            "tab.scale": "称重",
            "tab.settings": "设置",

            // Settings
            "settings.trackpad": "触控板",
            "settings.devices": "%d 个设备",
            "settings.noDevices": "暂无可用设备",
            "settings.debugConsole": "调试控制台",
            "settings.debugDesc": "原始触控数据与诊断信息",
            "settings.languageDesc": "选择界面显示语言",
            "settings.languageHint": "更改后全应用即时生效",

            // Debug
            "debug.title": "调试控制台",
            "debug.close": "关闭调试控制台",
            "debug.trackpadDevice": "触控板设备：",
            "debug.selectDevice": "选择设备",

            // Guided flow
            "guided.welcomeTitle": "TrackWeight",
            "guided.welcomeDesc": "将触控板变为精密称重仪。放上物品，即可读取以克为单位的重量。",
            "guided.placeItem": "放置物品",
            "guided.placeItemSub": "在保持手指接触触控板的同时，轻轻放上物品；参考手指尽量施加最小压力。",
            "guided.minPressure": "保持手指不动并施加最小压力",
            "guided.holdSteady": "请稳住手指",
            "guided.keepThreeSeconds": "将手指放在触控板上并保持 3 秒",
            "guided.baseline": "这将建立你的基准压力值",
            "guided.weighing": "称量中…",
            "guided.releasePressure": "保持接触的同时释放压力",
            "guided.keepMinPressure": "保持手指在触控板上，但尽量减小压力",
            "guided.stabilizing": "稳定中…",
            "guided.secondsRemaining": "%d 秒后完成",
            "guided.result": "你的物品重量为",

            // Scale
            "scale.title": "称重",
            "scale.placeFinger": "将手指放在触控板上即可开始",
            "scale.pressSpace": "按空格键或点击以归零",
            "scale.zero": "归零",

            // About
            "about.subtitle": "多语言版 · 触控板称重工具",
            "about.disclaimer": "基于苹果私有 MultitouchSupport 框架的实验性工具，仅供学习研究使用。",
        ],
    ]
}
