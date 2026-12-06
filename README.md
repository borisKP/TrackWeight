<div align="center">

# TrackWeight · Multilingual Edition v1.1

**Turn your MacBook trackpad into a precision scale.**
**把你的 MacBook 触控板变成一台精密电子秤。**

![TrackWeight Multilingual Edition — MacBook trackpad scale with 18 languages and unit conversion](assets/00-cover.png)

[![macOS](https://img.shields.io/badge/macOS-13.0%2B-blue.svg)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org/)
[![Version](https://img.shields.io/badge/version-1.1-red.svg)](#-release-notes--升级报告)
[![Languages](https://img.shields.io/badge/languages-18-purple.svg)](#-languages--多语言)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

> This repository is an enhanced fork of [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight), adding **full Simplified Chinese localization**, **18 switchable interface languages**, a **maximum-weight warning**, and **weight-unit conversion**.
>
> 本仓库是 [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight) 的增强 Fork，在原作基础上新增 **简体中文完整翻译**、**18 种界面语言自由切换**、**最大重量警告** 与 **重量单位换算**。

📝 **改造日志 / Development log** — [把 MacBook 触控板变成一台电子秤：TrackWeight 翻译改造全记录](https://boriskp.github.io/TrackWeight/)

</div>

---

## 📖 Introduction / 简介

**EN** — TrackWeight is a macOS app that uses the **Force Touch pressure sensor** built into modern MacBook trackpads to turn the trackpad into a precision scale that reads out in grams.

**中文** — TrackWeight 是一款 macOS 应用，它利用现代 MacBook 触控板内置的 **Force Touch 压力传感器**，把触控板变成一台可以读出克数的精密称重仪。

https://github.com/user-attachments/assets/7eaf9e0b-3dec-4829-b868-f54a8fd53a84

**How to use / 使用方法：**

1. Open the app and go to the Weighing tab. / 打开应用，进入称重界面。
2. Rest a finger lightly on the trackpad. / 将手指轻放在触控板上。
3. While keeping contact, place the item to be weighed on the trackpad. / 保持手指接触的同时，把待测物品放到触控板上。
4. Minimize the reference finger's pressure — the displayed reading is the item's weight. / 尽量减小参考手指的压力——此时显示的读数即为物品重量。

---

## 🆚 Differences from the Original / 与原版有什么不同

**EN** — The original [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight) is an English-only build with no weight warning and no unit conversion. The enhancements below are unique to this fork:

**中文** — 原版 [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight) 是英文单语、无重量警告、无单位换算的原生版本。以下增强均为本仓库独有：

| Feature / 功能 | Original / 原版 | This Fork v1.1 / 本 Fork v1.1 |
| --- | --- | --- |
| Interface languages / 界面语言 | English only / 仅英文 | **18 languages + follow system**, switch instantly / **18 种语言 + 跟随系统**，即时切换 |
| Arabic RTL / 阿拉伯语 RTL | ❌ | ✅ Automatic mirrored layout / 自动镜像布局 |
| Simplified Chinese / 简体中文 | ❌ | ✅ Full UI localization / 全界面汉化 |
| Max-weight warning / 最大重量警告 | ❌ | ✅ Warning banner on Home / Weighing / Guide / Settings / 首页、称重、引导、设置四处提示 |
| Weight units / 重量单位 | Grams only / 仅克 | ✅ g / kg / oz / lb / jin, with professional descriptions / 克/千克/盎司/磅/市斤，带专业释义 |
| Debug console / 调试控制台 | Fixed size / 固定尺寸 | ✅ Elastic, adaptive layout / 弹性自适应布局 |
| About page / 关于页 | Basic / 原生 | ✅ Redesigned with translator credit / 科技感设计 + 翻译者署名 |
| Home layout / 首页布局 | Subtitle clipped / 副标题截断 | ✅ Fully visible, buttons not pushed out / 完整显示、按钮不被挤出 |
| Build method / 构建方式 | SPM | ✅ Local framework, manual embedding (offline build) / 本地 framework 手动嵌入，可离线构建 |

> See **[UPGRADE_REPORT.md](UPGRADE_REPORT.md)** for the complete change log and measurement references.
> 完整改动明细与计量依据见 **[升级报告 UPGRADE_REPORT.md](UPGRADE_REPORT.md)**。

---

## ✨ Highlights / 功能亮点

- 🇨🇳 **Full Simplified Chinese localization** — UI, guide, settings and debug console all localized. / **简体中文完整翻译**——界面、引导、设置与调试控制台均已汉化。
- 🌐 **18 languages + follow system** — switchable from the Home 🌐 button or Settings; includes Arabic RTL. / **18 种语言 + 跟随系统**——首页 🌐 按钮或设置页均可切换，含阿拉伯语 RTL。
- 🔌 **Extensible language architecture** — add a language by adding one table entry, no UI code changes. / **可扩展的语言架构**——新增语言只需加一条语言表，无需改动界面代码。
- ⚠️ **Maximum-weight warning** — a restrained but clear banner across all screens, with a conservative limit of approx. 3.5 kg. / **最大重量警告**——各界面统一显示醒目而克制的警告横幅，采用约 3.5 kg 的保守上限。
- ⚖️ **Unit conversion with professional descriptions** — g / kg / oz / lb / jin, each with an authoritative conversion note; readings convert in real time. / **重量单位换算 + 专业释义**——克/千克/盎司/磅/市斤，各附权威换算说明，读数实时换算。
- 🎨 **Tech-inspired design** — gradient title, status animations and an About page with translator credit. / **科技感设计**——渐变标题、状态动效与含翻译者署名的「关于」页。

---

## 🌐 Languages / 多语言

**EN** — The app supports **18 interface languages + follow-system** (19 options). Tap the 🌐 button in the top-right of the Home screen to switch at any time, or use Settings → Language. Changes take effect immediately.

**中文** — 应用支持 **18 种界面语言 + 跟随系统**，共 19 个选项。首页右上角的 🌐 按钮即可随时切换，也可在「设置 → 语言」中切换。更改即时生效。

| Language / 语言 | Language / 语言 | Language / 语言 |
| --- | --- | --- |
| English | 简体中文 | Español |
| Deutsch | Français | Português |
| Português (Brasil) | Русский | 日本語 |
| 한국어 | Bahasa Indonesia | ไทย |
| Tiếng Việt | العربية (RTL) | Italiano |
| Türkçe | Polski | Nederlands |

- **System / 跟随系统** — reads the real system language via `AppleLanguages`, matching any language above. / 通过 `AppleLanguages` 读取真实系统语言，匹配上表任一语言即自动应用。
- **Arabic (العربية)** is RTL — the layout mirrors automatically. / 阿拉伯语为从右到左语言，界面自动镜像布局。
- The preference is saved locally and restored on next launch. / 语言偏好保存在本地，下次启动自动沿用。

> Languages other than Simplified Chinese were generated by AI translation and are provided as basic localization coverage; community corrections are welcome.
> 除简体中文外的其他语种为 AI 翻译生成，仅作基础本地化覆盖，欢迎社区校正。

### How to add a language / 如何新增语言

All copy lives in `TrackWeight/LocalizationManager.swift` as a semantic-key → string table. To add a language:

1. Add a `case` to the `AppLanguage` enum.
2. Add its native display name in `displayName`.
3. Add the language-code mapping in `systemLanguageMap`.
4. Add a matching sub-dictionary in `strings` with the translated keys.

No UI code changes are needed. Missing keys fall back to English, and RTL languages are mirrored automatically once registered in `AppLanguage.isRTL`.

所有文案集中在 `TrackWeight/LocalizationManager.swift`，采用「语义键 → 文案」的语言表结构。新增语言只需：在 `AppLanguage` 加一个 `case`、在 `displayName` 补原生显示名、在 `systemLanguageMap` 补语言代码映射、在 `strings` 新增同名子字典并翻译各语义键。界面代码无需改动；缺项自动回退英文，RTL 语言在 `AppLanguage.isRTL` 登记后自动镜像。

---

## ⚖️ Weight Units / 重量单位

**EN** — Settings offers professional unit descriptions, with conversion factors verified against public information from national metrology authorities. Readings are stored internally in grams and converted in real time.

**中文** — 设置页单位选择附带专业括号说明，换算关系依据国家计量机构公开资料核实。底层读数统一按克存储，选择单位后实时换算。

- **g** — gram, 1 g = 0.001 kg / 克，1 克 = 0.001 千克
- **kg** — kilogram, SI base unit of mass; 1 kg = 1000 g / 千克，国际单位制质量基本单位，1 千克 = 1000 克
- **oz** — avoirdupois ounce, 1 oz ≈ 28.3495 g / 常衡盎司，1 盎司 ≈ 28.3495 克
- **lb** — pound, 1 lb = 453.59237 g ≈ 0.454 kg / 磅，1 磅 = 453.59237 克 ≈ 0.454 千克
- **jin** — Chinese jin (shìjīn), 1 jin = 500 g = 0.5 kg / 中国市斤，1 斤 = 500 克 = 0.5 千克

All 18 languages provide localized descriptions that switch with the interface language. / 全部 18 种语言均提供本地化说明，随界面语言即时切换。

---

## ⚙️ How it works / 工作原理

TrackWeight is based on a customized fork of [Open Multi-Touch Support](https://github.com/krishkrosh/OpenMultitouchSupport) by [Takuto Nakamura](https://github.com/Kyome22), which privately accesses all mouse and trackpad events on macOS to obtain pressure data unavailable to standard apps.

The key insight: pressure events are only generated when the trackpad detects capacitance (a finger or conductive object touching it). At that moment, the Force Touch sensor's pressure reading — which MultitouchSupport reports natively in grams — can be calibrated into a weight.

TrackWeight 基于 [Takuto Nakamura](https://github.com/Kyome22) 的 [Open Multi-Touch Support 库](https://github.com/krishkrosh/OpenMultitouchSupport) 定制分支，私有访问 macOS 上所有鼠标与触控板事件，从而获取标准应用无法读取的压力数据。关键在于：只有触控板检测到电容（手指或导电物体接触）时才产生压力事件，此时 Force Touch 传感器的读数（MultitouchSupport 原生即以克为单位）经标定后即可换算为重量。

---

## 📋 Requirements / 系统要求

- **macOS 13.0** (Ventura) or later / **macOS 13.0**（Ventura）或更高版本
- **MacBook with a Force Touch trackpad** (MacBook Pro 2015+, MacBook 2016+) / **配备 Force Touch 触控板的 MacBook**（2015 年后 MacBook Pro、2016 年后 MacBook）
- **App Sandbox must be disabled** for low-level trackpad access / **需关闭 App Sandbox**，底层触控板访问所必需
- Building from source requires **Xcode 16.0+** and **Swift 6.0+** / 从源码构建需 **Xcode 16.0+** 与 **Swift 6.0+**

---

## 📦 Installation / 安装

### Option 1: Download the DMG (recommended) / 方式一：下载 DMG（推荐）

1. Go to [Releases](https://github.com/borisKP/TrackWeight/releases). / 前往 [Releases](https://github.com/borisKP/TrackWeight/releases) 页面。
2. Download the latest `TrackWeight-Multilingual-v1.1.dmg`. / 下载最新的 `TrackWeight-Multilingual-v1.1.dmg`。
3. Open the DMG and drag the app into Applications. / 打开 DMG，将应用拖入「应用程序」文件夹。
4. If macOS says the developer is unverified on first launch, open System Settings → Privacy & Security → Open Anyway. / 首次运行若提示未验证开发者，请在「系统设置 → 隐私与安全性」中点击「仍要打开」。

### Option 2: Homebrew (original version) / 方式二：Homebrew（原版）

```bash
brew install --cask krishkrosh/apps/trackweight --force
```

> This installs the **original English app**, not this multilingual fork. / 此命令安装的是**原版英文应用**，非本多语言 Fork。

### Option 3: Build from source / 方式三：从源码构建

1. Clone the repo: `git clone https://github.com/borisKP/TrackWeight.git`. / 克隆本仓库。
2. Open `TrackWeight.xcodeproj` in Xcode. / 用 Xcode 打开工程。
3. Disable App Sandbox in the project settings. / 在项目设置中关闭 App Sandbox。
4. Build and run. / 构建并运行。

See [.github/workflows/README.md](.github/workflows/README.md) for build-pipeline details. / 构建流水线细节见 [.github/workflows/README.md](.github/workflows/README.md)。

---

## 🔬 Calibration / 标定过程

**EN** — The weight calculation was verified by placing a MacBook trackpad directly on a traditional scale, applying objects of known weight while keeping a finger in contact, then comparing and calibrating the pressure readings for consistent accuracy across weight ranges.

**中文** — 重量计算通过以下方式验证：将 MacBook 触控板直接置于传统电子秤之上，在保持手指接触的同时施加各种已知重量的物体，将压力读数与电子秤测量值对比并标定，确保不同重量区间保持一致精度。

---

## ⚠️ Known limitations / 已知限制

- **Approx. 3.5 kg maximum** — this fork adopts a conservative warning limit; it is **not an officially calibrated ceiling**. Do not weigh heavy objects, and always verify important measurements with a calibrated scale. Warnings appear on Home, Weighing, Guide and Settings. / **最大称量约 3.5 kg**——本 Fork 采用保守的警告上限，**并非官方标定的精确上限**。请勿称量重物，重要用途务必用经标定的电子秤复核。首页、称重、引导、设置四处均有提示。
- **Finger contact required** — the trackpad only reports pressure when capacitance is detected, so weighing must be done indirectly while maintaining contact. / **需要手指接触**——触控板仅在检测到电容时提供压力读数，须保持接触间接称重。
- **Placement** — the item must be positioned without breaking finger contact. / **放置方式**——物品需在不影响手指接触的前提下摆放。
- **Metal objects** — metal may be mistaken for a finger touch; place a sheet of paper or cloth between the item and the trackpad. / **金属物品**——金属可能被识别为手指触摸，建议在物品与触控板之间垫一张纸或布。

---

## 📝 Release notes / 升级报告

See **[UPGRADE_REPORT.md](UPGRADE_REPORT.md)** for details. / 各版本改动详情见 **[升级报告 UPGRADE_REPORT.md](UPGRADE_REPORT.md)**：

- **v1.1** — optimized maximum-weight warning, redesigned warning banners, professional unit descriptions, version bump. / 警告上限优化、警告横幅美化、单位专业释义、版本升级。
- **v1.0** — Chinese localization, multilingual architecture, RTL, warning and unit conversion, layout fixes. / 中文翻译、多语言架构、RTL、警告与单位换算、布局修复。

---

## 🛠 Tech stack / 技术栈

- **SwiftUI** — user interface / 用户界面
- **Combine** — reactive data flow / 响应式数据流
- **Open Multi-Touch Support** — low-level trackpad access / 底层触控板访问
- **LocalizationManager** — in-app language switching added by this fork / 本 Fork 新增的应用内多语言切换
- **WeightUnitManager** — unit conversion added by this fork / 本 Fork 新增的重量单位换算

This project owes much to **Takuto Nakamura** ([@Kyome22](https://github.com/Kyome22)) and the [Open Multi-Touch Support library](https://github.com/krishkrosh/OpenMultitouchSupport), which provides access to global multi-touch events on macOS, detailed touch data (position, pressure, angle, density), a thread-safe async/await event stream, touch-state tracking and full sensor data.

本项目很大程度上得益于 **Takuto Nakamura**（[@Kyome22](https://github.com/Kyome22)）的出色工作，以及 [Open Multi-Touch Support 库](https://github.com/krishkrosh/OpenMultitouchSupport)。该库提供访问 macOS 触控板全局多点触控事件、含位置/压力/角度/密度的详细触控数据、线程安全的 async/await 事件流、触控状态追踪与完整传感器数据。

---

## 🙏 Credits / 致谢

- Original author [KrishKrosh](https://github.com/KrishKrosh) — creator of TrackWeight / 原作者——创造了 TrackWeight
- [Takuto Nakamura](https://github.com/Kyome22) — Open Multi-Touch Support library / Open Multi-Touch Support 库
- **Chinese localization & multilingualization: aibanana** (AI-assisted translation) / **中文翻译与多语言化：aibanana**（AI 翻译）

---

## 📄 License / 许可

Released under the [MIT License](LICENSE), same as the original project. / 本项目基于 [MIT License](LICENSE) 开源（与原项目一致）。

---

## ⚠️ Disclaimer / 免责声明

This app is intended for experimentation and education only. Despite best efforts to ensure accuracy, TrackWeight should not be used for critical measurements or precision-demanding commercial scenarios. Always verify important measurements with a calibrated scale.

本应用仅用于实验与教育目的。尽管已尽力保证精度，TrackWeight 不应被用于关键测量或对精度要求严苛的商业场景。重要用途请务必用经过标定的电子秤复核。
