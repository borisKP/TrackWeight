# TrackWeight · Multilingual Edition v1.2 — Release Notes
# TrackWeight · 多语言版 v1.2 — 升级报告

> Project / 项目：[borisKP/TrackWeight](https://github.com/borisKP/TrackWeight)
> Status / 状态：Prepared locally, pending upload / 本地已合并，待上传
> Version / 版本号：**1.2**
> Architecture / 架构：Universal **arm64 + x86_64**

## 1. Version overview / 版本概览

**EN** — v1.2 is an interaction and visual-polish release. It keeps the multilingual and unit-conversion foundation from v1.1, then adds a selectable animation system, sound feedback, a restored original scale style, and consistent control sizing.

**中文** — v1.2 是一次交互与视觉打磨版本。在 v1.1 的多语言和单位换算基础上，新增可选择动画系统、提示音、原版秤体样式，并统一顶部控件与设置卡片的尺寸规则。

## 2. What's new in v1.2 / v1.2 升级内容

### 2.1 Six selectable animation profiles / 六种可选动画

- Digital display / 数显
- Finger-pressure interaction / 手指按压下沉
- Signal bars / 信号柱
- Radar sweep / 雷达扫描
- Minimal / 简洁
- Original scale / 原版秤体

The weighing page supports a compact pager with left and right buttons. A horizontal swipe also changes the selected profile. Settings and the weighing page use the same preference value, so changes are synchronized immediately.

称重页使用紧凑的左右切换器，也支持横向滑动切换。设置页与称重页共用同一个偏好值，选择会即时同步。

### 2.2 Touch-state motion / 触摸状态动效

Digital display and radar sweep no longer jump directly between idle and live states. Touch progress drives the entrance, sweep, contact feedback and release transition. Radar scanning fades out and stops when sampling ends.

数显和雷达不再在待机与采样之间直接跳变。触摸进度驱动渐入、扫光、接触反馈和释放过渡。采样结束后雷达扫描会淡出并停止。

### 2.3 Finger-pressure interaction / 手指按压交互

The compression profile now uses the `FingerPress` line-art asset. It shows an abstract right index finger pressing a thin glass trackpad, with a contact ring and pressure ripples. The asset is animated with pressure-driven offset and scale.

称压下沉动画改用 `FingerPress` 线稿资源。画面表现抽象右手食指按压薄玻璃触控板，并加入接触环和压力波纹。资源会根据压力驱动位移与缩放。

### 2.4 Sound cues / 提示音

Optional sound cues are available in Settings. The cues cover touch start, touch end, zeroing and guided weighing state changes. The preference is stored locally as `TrackWeight.soundEnabled`.

设置页新增提示音开关。提示音覆盖触摸开始、触摸结束、归零和引导称重状态变化。选项保存在本地偏好 `TrackWeight.soundEnabled` 中。

### 2.5 Layout consistency / 布局一致性

- The animation pager and live-status badge share a 34pt height, capsule corner radius, translucent background and 1pt border.
- Settings cards use one shared content column.
- The sound toggle uses a fixed left label and right switch row.
- Safe-area handling prevents title, status and settings content from being clipped.

- 动画切换器与实时状态徽章统一为 34pt 高度、胶囊圆角、半透明背景和 1pt 描边。
- 设置卡片使用统一内容列宽。
- 提示音开关采用左侧标签、右侧开关的固定控制行。
- 安全区域处理避免标题、状态和设置内容被窗口顶部裁切。

## 3. Documentation and screenshots / 文档与界面截图

- `README.md` receives the original cover and the v1.2 interface screenshot and the bilingual release-note entry.
- `assets/01-v1.2-weighing-preview.png` is the v1.2 README screenshot.
- `UPGRADE_REPORT.md` contains the v1.2 release notes.

- `README.md` 保留原版封面，增加 v1.2 界面截图与双语升级记录。
- `assets/01-v1.2-weighing-preview.png` 是 README 使用的 v1.2 界面截图。
- `UPGRADE_REPORT.md` 已包含 v1.2 升级报告。

## 4. Version metadata / 版本信息

| Item / 项目 | Value / 值 |
| --- | --- |
| Marketing version / 营销版本 | **1.2** |
| macOS deployment target | 13.0+ |
| Architectures / 架构 | arm64 + x86_64 |
| Signing / 签名 | Local Ad Hoc signing for review / 本地 Ad Hoc 签名 |

## 5. Known limitations / 已知限制

- Force Touch behavior still needs validation on physical MacBook hardware.
- The 3.5 kg notice is conservative and is not an official calibration ceiling.

- Force Touch 行为仍需在真实 MacBook 硬件上验证。
- 3.5 kg 提示是保守警告值，并非官方标定上限。
