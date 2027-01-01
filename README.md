<div align="center">

# TrackWeight · Multilingual Edition v1.2

**Turn your MacBook trackpad into a precision scale.**
**把你的 MacBook 触控板变成一台精密电子秤。**

![TrackWeight Multilingual Edition — MacBook trackpad scale with 18 languages and unit conversion](assets/00-cover.png)


[![macOS](https://img.shields.io/badge/macOS-13.0%2B-blue.svg)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org/)
[![Version](https://img.shields.io/badge/version-1.2-red.svg)](#-release-notes--升级报告)
[![Languages](https://img.shields.io/badge/languages-18-purple.svg)](#-languages--多语言)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

> This fork keeps the original weighing workflow and adds **Simplified Chinese**, **18 selectable interface languages**, a **follow-system option**, a **weight warning**, and **unit conversion**.
>
> 这个 Fork 保留原版的称重流程，补上了 **简体中文**、**18 种可切换界面语言**、**跟随系统语言**、**重量警告** 和 **单位换算**。

📝 **改造日志 / Development log** — [把 MacBook 触控板变成一台电子秤：TrackWeight 翻译改造全记录](https://boriskp.github.io/TrackWeight/)

> **v1.2 is a second pass over the interaction design.** The weighing page has six styles. Switch with the arrow buttons or a horizontal swipe. Optional sounds mark touch, zeroing and guided weighing. The original scale view is back, and the compression style uses a simple line drawing of a finger pressing the glass trackpad.
>
> **v1.2 对交互重新做了一轮打磨。** 称重页提供六种样式，可用左右按钮或横向滑动切换。提示音可标记触摸、归零和引导称重。原版秤体已经恢复，按压样式改成线条化手指按压玻璃触控板。

</div>

---

## 📖 Introduction / 简介

**EN** — TrackWeight reads the Force Touch pressure sensor in a modern MacBook trackpad and presents the result as grams.

**中文** — TrackWeight 读取 MacBook 触控板的 Force Touch 压力传感器，把压力换算成克数显示。

https://github.com/user-attachments/assets/7eaf9e0b-3dec-4829-b868-f54a8fd53a84

**How to use / 使用方法：**

1. Open the app and go to the Weighing tab. / 打开应用，进入称重界面。
2. Rest a finger lightly on the trackpad. / 将手指轻放在触控板上。
3. While keeping contact, place the item to be weighed on the trackpad. / 保持手指接触的同时，把待测物品放到触控板上。
4. Keep the reference finger in contact with as little pressure as possible. The number on screen is the item's weight. / 保持手指接触，同时尽量减小按压力度。屏幕上的数字就是物品重量。

---

## 🖼️ Screenshots / 界面截图

This screenshot shows the v1.2 weighing interface and its animation pager. / 这张截图展示 v1.2 称重界面与动画切换控件。

![TrackWeight v1.2 animation pager and weighing display](assets/01-v1.2-weighing-preview.png)


## 🆚 Differences from the Original / 与原版有什么不同

**EN** — The original [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight) is English-only and does not include the warning or unit settings listed here.

**中文** — 原版 [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight) 只有英文，也没有下表中的重量警告和单位设置。

| Feature / 功能 | Original / 原版 | This Fork v1.2 / 本 Fork v1.2 |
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
| Animation profiles / 动画效果 | Original scale only / 原版秤体 | ✅ Digital, finger-pressure, signal bars, radar, minimal and original / 数显、手指按压、信号柱、雷达、简洁、原版六种效果 |
| Sound cues / 提示音 | ❌ | ✅ Touch start/end, zeroing and guided-state cues with a settings toggle / 触摸开始结束、归零与引导状态提示音，可在设置中开关 |
| Header controls / 顶部控件 | Basic / 基础 | ✅ Unified capsule sizing, animation pager and status badge alignment / 统一胶囊尺寸、动画切换器与状态徽章对齐 |

> See **[UPGRADE_REPORT.md](UPGRADE_REPORT.md)** for the complete change log and measurement references.
> 完整改动明细与计量依据见 **[升级报告 UPGRADE_REPORT.md](UPGRADE_REPORT.md)**。

---

## ✨ Highlights / 功能亮点

- 🇨🇳 **Full Simplified Chinese localization** — UI, guide, settings and debug console all localized. / **简体中文完整翻译**——界面、引导、设置与调试控制台均已汉化。
- 🌐 **18 languages + follow system** — switchable from the Home 🌐 button or Settings; includes Arabic RTL. / **18 种语言 + 跟随系统**——首页 🌐 按钮或设置页均可切换，含阿拉伯语 RTL。
- 🔌 **Extensible language architecture** — add a language table without changing the views. / **可扩展的语言架构**——增加语言表即可，不用改界面代码。
- ⚠️ **Maximum-weight warning** — a clear banner on every main screen, with a conservative limit of about 3.5 kg. / **最大重量警告**——主要页面都显示统一横幅，上限采用约 3.5 kg 的保守值。
- ⚖️ **Unit conversion** — g / kg / oz / lb / jin, with the conversion note shown in Settings. / **重量单位换算**——支持克、千克、盎司、磅和市斤，设置页显示换算说明。
- 🎨 **Visual refresh** — gradient titles, status motion and a redesigned About page. / **视觉更新**——渐变标题、状态动效和重新设计的「关于」页。
- 🎞️ **Six weighing animations** — digital, finger pressure, signal bars, radar, minimal and original scale. Switch with arrows or a horizontal swipe. / **六种称重动画**——数显、手指按压、信号柱、雷达、简洁和原版秤体，可用左右按钮或横向滑动切换。
- 🔊 **Sound cues** — optional sounds for touch, zeroing and guided weighing. / **提示音**——触摸、归零和引导称重都可播放提示音。
- 📐 **Unified controls** — the animation pager and live-status badge use the same capsule size and alignment. / **统一控件**——动画切换器与实时状态徽章使用相同的胶囊尺寸和对齐方式。


---

## 🌐 Languages / 多语言

**EN** — The app supports **18 interface languages plus follow-system**. Use the 🌐 button on Home or open Settings → Language. The choice applies immediately.

**中文** — 应用支持 **18 种界面语言和跟随系统**。点击首页的 🌐 按钮，或打开「设置 → 语言」，选择会立即生效。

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

Language text lives in `TrackWeight/LocalizationManager.swift` as semantic keys and string tables. Add a language by updating four places.

1. Add a `case` to `AppLanguage`.
2. Add its native name to `displayName`.
3. Add the language code to `systemLanguageMap`.
4. Add the translated keys to `strings`.

Views do not need to change. Missing keys fall back to English. Register an RTL language in `AppLanguage.isRTL` to mirror the layout.

所有文案都在 `TrackWeight/LocalizationManager.swift`。新增语言时，在 `AppLanguage`、`displayName`、`systemLanguageMap` 和 `strings` 中补上对应内容。界面代码不用改，缺少的键会回退英文。RTL 语言登记到 `AppLanguage.isRTL` 后会自动镜像布局。

---

## ⚖️ Weight Units / 重量单位

**EN** — Settings shows the conversion note for each unit. Readings are stored in grams and converted when you switch units.

**中文** — 设置页会显示每个单位的换算说明。读数统一按克保存，切换单位时实时换算。

- **g** — gram, 1 g = 0.001 kg / 克，1 克 = 0.001 千克
- **kg** — kilogram, SI base unit of mass; 1 kg = 1000 g / 千克，国际单位制质量基本单位，1 千克 = 1000 克
- **oz** — avoirdupois ounce, 1 oz ≈ 28.3495 g / 常衡盎司，1 盎司 ≈ 28.3495 克
- **lb** — pound, 1 lb = 453.59237 g ≈ 0.454 kg / 磅，1 磅 = 453.59237 克 ≈ 0.454 千克
- **jin** — Chinese jin (shìjīn), 1 jin = 500 g = 0.5 kg / 中国市斤，1 斤 = 500 克 = 0.5 千克

---

## ⚙️ How it works / 工作原理

TrackWeight uses a customized fork of [Open Multi-Touch Support](https://github.com/krishkrosh/OpenMultitouchSupport) by [Takuto Nakamura](https://github.com/Kyome22). It reads mouse and trackpad events that standard apps cannot access.

Pressure data appears only when the trackpad detects capacitance from a finger or another conductive object. MultitouchSupport reports that pressure in grams, which TrackWeight calibrates as weight.

TrackWeight 使用 [Takuto Nakamura](https://github.com/Kyome22) 的 [Open Multi-Touch Support 库](https://github.com/krishkrosh/OpenMultitouchSupport) 定制分支，读取标准应用无法访问的鼠标和触控板事件。

触控板检测到手指或其他导电物体后才会产生压力数据。MultitouchSupport 直接以克提供读数，TrackWeight 再用它进行重量标定。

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
2. Download the latest `TrackWeight-Multilingual-v1.2.dmg`. / 下载最新的 `TrackWeight-Multilingual-v1.2.dmg`。
3. Open the DMG and drag the app into Applications. / 打开 DMG，将应用拖入「应用程序」文件夹。
4. On first launch, macOS may show “Apple cannot verify the developer”. Right-click `TrackWeight.app`, choose **Open**, then confirm. You can also use System Settings → Privacy & Security → **Open Anyway**. / 首次运行可能提示“无法验证开发者”。请右键点击 `TrackWeight.app`，选择「打开」并确认，也可以前往「系统设置 → 隐私与安全性」点击「仍要打开」。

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

**EN** — We compared pressure readings with a conventional scale. The MacBook trackpad sat on the reference scale while known weights were applied and a finger stayed in contact. The readings were calibrated across several weight ranges.

**中文** — 我们把 MacBook 触控板放在传统电子秤上，在保持手指接触的同时放置已知重量的物体，再把两边的读数进行对比和标定。

---

## ⚠️ Known limitations / 已知限制

- **Approx. 3.5 kg maximum** — this fork adopts a conservative warning limit; it is **not an officially calibrated ceiling**. Do not weigh heavy objects, and always verify important measurements with a calibrated scale. Warnings appear on Home, Weighing, Guide and Settings. / **最大称量约 3.5 kg**——本 Fork 采用保守的警告上限，**并非官方标定的精确上限**。请勿称量重物，重要用途务必用经标定的电子秤复核。首页、称重、引导、设置四处均有提示。
- **Finger contact required** — the trackpad only reports pressure when capacitance is detected, so weighing must be done indirectly while maintaining contact. / **需要手指接触**——触控板仅在检测到电容时提供压力读数，须保持接触间接称重。
- **Placement** — the item must be positioned without breaking finger contact. / **放置方式**——物品需在不影响手指接触的前提下摆放。
- **Metal objects** — metal may be mistaken for a finger touch; place a sheet of paper or cloth between the item and the trackpad. / **金属物品**——金属可能被识别为手指触摸，建议在物品与触控板之间垫一张纸或布。

---

## 📝 Release notes / 升级报告

See **[UPGRADE_REPORT.md](UPGRADE_REPORT.md)** for details. / 各版本改动详情见 **[升级报告 UPGRADE_REPORT.md](UPGRADE_REPORT.md)**：

- **v1.2** — six selectable weighing animations, line-art finger pressure interaction, restored original scale style, touch-state transitions, optional sound cues, synchronized settings and weighing-page controls, unified header capsule sizing, and layout alignment refinements. / **v1.2**——六种可选称重动画、线条化手指按压交互、恢复原版秤体、触摸状态过渡、可选提示音、设置页与称重页同步、顶部胶囊控件统一尺寸，以及布局对齐优化。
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
