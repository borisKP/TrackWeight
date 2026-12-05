# TrackWeight · Multilingual Edition v1.1 — Release Notes
# TrackWeight · 多语言版 v1.1 — 升级报告

> Project / 项目：[borisKP/TrackWeight](https://github.com/borisKP/TrackWeight) (forked from / Fork 自 [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight))
> Date / 日期：2026-12-05
> Translation / 翻译：aibanana (AI-assisted / AI 翻译)

---

## 1. Version Overview / 版本概览

| Item / 项目 | Detail / 内容 |
| --- | --- |
| Version / 版本号 | **1.1** (build 2) |
| Requirements / 系统要求 | macOS 13.0+, Force Touch trackpad / macOS 13.0+，需 Force Touch 触控板 |
| Architecture / 架构 | Universal (arm64 + x86_64) |
| Base / 基线 | Original KrishKrosh/TrackWeight + Multilingual Fork v1.0 / 原版 + 本地化 Fork v1.0 |

**EN** — v1.1 is a feature-polish release of the multilingual fork, focusing on the maximum-weight warning, warning-banner design, and professional weight-unit descriptions.

**中文** — v1.1 是多语言 Fork 的功能完善版本，重点在于最大重量警告、警告横幅设计与重量单位的专业化显示。

---

## 2. What's new in v1.1 / v1.1 升级内容

### 2.1 Maximum-weight warning / 最大重量警告 ⚠️

- All 18 language tables now present a consistent, conservative upper-limit warning of approx. 3.5 kg, with the full disclaimer that it is not an officially calibrated limit and that important measurements should be verified with a calibrated scale.
- **全部 18 种语言**统一呈现约 3.5 kg 的保守上限警告，并保留「非官方精确值、请勿称量重物、重要用途请用经标定的电子秤复核」的完整免责语义。
- Files / 改动位置：`TrackWeight/LocalizationManager.swift` (all language tables / 所有语言表)。

### 2.2 Redesigned warning banners / 警告横幅美化

The warning banner was unified across Home, Weighing, Guide and Settings with a consistent, content-fitting, centered layout.

警告横幅在首页、称重、引导、设置四处统一为贴合内容、居中显示的一致样式。

| Page / 页面 | v1.1 design / v1.1 样式 |
| --- | --- |
| Weighing / 称重页 | Banner moved between title and scale, enlarged to 14pt, centered / 横幅移至标题与电子秤之间，字号加大至 14pt，居中 |
| Guide / 引导页 | Centered content-fitting banner, consistent typography / 贴合内容的居中横幅，字号与其他页一致 |
| Home / 首页 | Enlarged typography / 字号统一加大 |
| Settings / 设置页 | Enlarged typography, tighter padding for the card / 字号加大，内边距适配卡片 |

- The banner no longer stretches a full row with `Spacer`; it uses `.frame(maxWidth: 560)` with centered content. / 横幅不再用 `Spacer` 撑满整行，改为 `.frame(maxWidth: 560)` + 内容居中。
- The Weighing page's zero button was moved up and no longer hugs the window bottom. / 称重页「归零」按钮上移，不再贴窗口底边。
- Files / 改动位置：`WarningBanner.swift`、`ScaleView.swift`、`TrackWeightView.swift`、`HomeView.swift`、`SettingsView.swift`。

### 2.3 Professional unit descriptions / 重量单位专业释义 ⚖️

Settings now shows each weight unit with a professional conversion description, verified against public information from national metrology authorities.

设置页为每个重量单位附带专业换算说明，依据国家计量机构公开资料核实。

| Unit / 单位 | Example (Chinese) / 中文示例 | Reference / 依据 |
| --- | --- | --- |
| g | g（克，1 克 = 0.001 千克） | SI / 国际单位制 |
| kg | kg（千克，国际单位制质量基本单位，1 千克 = 1000 克） | SI base unit / SI 基本单位 |
| oz | oz（常衡盎司，1 盎司 ≈ 28.3495 克） | Avoirdupois ounce / 常衡盎司 |
| lb | lb（磅，1 磅 = 453.59237 克 ≈ 0.454 千克） | International avoirdupois pound / 国际常衡磅 |
| jin | 斤（中国市斤，1 斤 = 500 克 = 0.5 千克） | Chinese shìjīn / 中国市斤 |

- All 18 languages ship localized descriptions that switch with the interface language. / 全部 18 种语言均提供本地化说明，随界面语言即时切换。
- Added 5 semantic keys `unit.*.detail` and the `detailKey` property in `WeightUnitManager`. / 新增 5 个语义键 `unit.*.detail` 与 `WeightUnitManager.detailKey`。
- Files / 改动位置：`LocalizationManager.swift`、`WeightUnitManager.swift`、`SettingsView.swift`。

### 2.4 Version and documentation / 版本与文档

- `MARKETING_VERSION` → **1.1**, `CURRENT_PROJECT_VERSION` → 2.
- Rewrote `README.md` as a bilingual document with a dedicated section comparing against the original. / 将 `README.md` 重写为中英双语文档，并以专门章节对比原版差异。
- Added this bilingual release notes file. / 新增本双语升级报告。

---

## 3. Differences from the Original / 相对原版的差异

> The original is English-only, with no weight warning, no unit conversion and no Chinese UI. The following are cumulative changes in this fork.
> 原版仅为英文单语、无重量警告、无单位换算、无中文界面。以下为本 Fork 的累积改动。

### Features / 功能层

1. **18 interface languages + follow system** — switchable instantly from the Home 🌐 button or Settings. / **18 种界面语言 + 跟随系统**——首页 🌐 按钮与设置页均可即时切换。
2. **Arabic RTL** — automatic mirrored layout. / **阿拉伯语 RTL**——自动镜像布局。
3. **Follow-system language** — reads the real system language via `AppleLanguages` / `preferredLanguages`. / **跟随系统语言**——通过 `AppleLanguages` / `preferredLanguages` 读取真实系统语言。
4. **Maximum-weight warning** — shown on Home, Weighing, Guide and Settings. / **最大重量警告**——首页、称重、引导、设置四处显示。
5. **Unit conversion** — g / kg / oz / lb / jin, stored in grams internally, converted in real time, with professional descriptions. / **重量单位换算**——克/千克/盎司/磅/市斤，底层按克存储，实时换算，附专业释义。
6. **Elastic debug console** — adapts to small windows. / **调试控制台弹性布局**——小窗口自适应。
7. **About page** — redesigned with translator credit and links. / **关于页**——科技感设计，含翻译者署名与链接。

### Architecture / 架构层

8. `LocalizationManager.swift` — semantic-key language tables; adding a language needs only a table entry, with English fallback.
9. `WeightUnitManager.swift` — unit conversion and preference persistence (`TrackWeight.weightUnit`).
10. `WarningBanner.swift` — reusable warning component.
11. `TrackWeightApp.swift` — global injection of language/unit environment objects and RTL direction.
12. Removed the SPM dependency in favor of a local `OpenMultitouchSupportXCF.framework` with manual embedding (ad-hoc signing + `disable-library-validation`) for offline builds and distribution.

### Copy & docs / 文案与文档层

13. Full UI localization (proper nouns such as TrackWeight and MultitouchSupport preserved). / 全界面本地化（保留 TrackWeight、MultitouchSupport 等专名）。
14. Bilingual README covering installation, how it works, calibration, limitations, tech stack and credits. / 双语 README，含安装、原理、标定、限制、技术栈与致谢。
15. Fixed the clipped Home subtitle and pushed-out buttons (ScrollView + adaptive layout). / 修复首页副标题截断与按钮被挤出的问题。

---

## 4. Known Limitations / 已知限制

- **Approx. 3.5 kg maximum** — not an officially calibrated ceiling; do not weigh heavy objects and verify important measurements with a calibrated scale. / **最大称量约 3.5 kg**——非官方精确上限，请勿称量重物，重要用途务必用经标定的电子秤复核。
- Requires a finger in contact with the trackpad to trigger capacitance; metal/magnetic items may not be measurable — place paper or cloth between the item and the trackpad. / 需保持手指接触触控板以触发电容感应；金属/磁性物品可能无法测量，建议垫纸或布。
- Translations other than Simplified Chinese were AI-generated; community corrections are welcome. / 除简体中文外的语种为 AI 翻译生成，欢迎社区校正。
- Built on Apple's private `MultitouchSupport` framework — for experimentation and education only. / 基于苹果私有 `MultitouchSupport` 框架，仅供实验与教育用途。

---

## 5. Build & Verification / 构建与验证

```bash
xcodebuild -project TrackWeight.xcodeproj -scheme TrackWeight \
  -configuration Release -destination 'generic/platform=macOS' \
  ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_IDENTITY="-" CODE_SIGN_STYLE=Manual \
  archive -archivePath build/TrackWeight.xcarchive
```

- Artifact / 产物：`TrackWeight-Multilingual-v1.1.dmg` (~1.2 MB)
- Checks / 校验：CRC valid, `codesign --verify --deep --strict` passed, Universal dual-architecture confirmed / CRC 通过、代码签名深度校验通过、Universal 双架构确认。
