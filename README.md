<div align="center">

# TrackWeight · 多语言版

**把你的 MacBook 触控板变成一台精密电子秤**

[![macOS](https://img.shields.io/badge/macOS-13.0%2B-blue.svg)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Languages](https://img.shields.io/badge/语言-EN%20%7C%20中文-purple.svg)](#-多语言)

> 本仓库是 [KrishKrosh/TrackWeight](https://github.com/KrishKrosh/TrackWeight) 的中文增强 Fork。
> 在原作基础上新增了**简体中文完整翻译**、**科技感界面**与**应用内多语言切换**。

</div>

---

## 📖 简介

TrackWeight 是一款 macOS 应用，它利用现代 MacBook 触控板内置的 **Force Touch 压力传感器**，把触控板变成一台可以读出克数的精密称重仪。

https://github.com/user-attachments/assets/7eaf9e0b-3dec-4829-b868-f54a8fd53a84

**使用方法：**

1. 打开应用，进入称重界面
2. 将手指轻放在触控板上
3. 保持手指接触的同时，把待测物品放到触控板上
4. 尽量减小参考手指的压力——此时显示的读数即为物品重量

---

## ✨ 本 Fork 的增强

- 🇨🇳 **简体中文完整翻译**：所有界面文案、引导流程、设置与调试控制台均已汉化
- 🌐 **应用内多语言切换**：在「设置 → 语言」中即时切换**原版英文 / 简体中文 / 跟随系统**
- 🔌 **可扩展的语言架构**：新增语言只需在语言表中加一个条目，无需改动界面代码（见[下方说明](#-如何新增语言)）
- 🎨 **科技感设计**：渐变标题、状态动效与「关于」页面（含翻译者署名）

---

## 🌐 多语言

应用支持三种语言模式。**首页右上角的 🌐 语言按钮**即可随时切换；进入主界面后也可在 **设置 → 语言** 中切换。更改即时生效：

| 模式 | 说明 |
| --- | --- |
| **System / 跟随系统** | 自动根据系统首选语言选择中文或英文 |
| **English / 英文** | 原版英文界面 |
| **简体中文** | 完整中文界面 |

语言偏好会保存在本地，下次启动自动沿用。

### 如何新增语言

所有文案集中在 `TrackWeight/LocalizationManager.swift`，采用「语义键 → 文案」的语言表结构。新增一门语言只需三步：

1. 在 `AppLanguage` 枚举中加一个 `case`（如 `case japanese = "ja"`）
2. 在 `strings` 字典中新增同名语言子字典，把各语义键翻译进去
3. 在 `displayName` 中补充该语言的显示名

界面代码无需任何改动。任何语言缺少的键会自动回退到英文基准文案。

---

## ⚙️ 工作原理

TrackWeight 基于 [Takuto Nakamura](https://github.com/Kyome22) 的 [Open Multi-Touch Support 库](https://github.com/krishkrosh/OpenMultitouchSupport) 的定制分支，私有访问 macOS 上所有的鼠标与触控板事件，从而获取标准应用无法读取的压力数据。

其关键洞察是：只有当触控板表面检测到电容（手指或导电物体接触）时，才会产生压力事件。此时 Force Touch 传感器提供的压力读数经过标定后即可换算为重量——而且从 MultitouchSupport 取得的数据本身就是克为单位。

---

## 📋 系统要求

- **macOS 13.0**（Ventura）或更高版本
- **配备 Force Touch 触控板的 MacBook**（2015 年后的 MacBook Pro、2016 年后的 MacBook）
- **需关闭 App Sandbox**（底层触控板访问所必需）
- 开发构建需 **Xcode 16.0+** 与 **Swift 6.0+**

---

## 📦 安装

### 方式一：下载 DMG（推荐）

1. 前往 [Releases](https://github.com/borisKP/TrackWeight/releases) 页面
2. 下载最新的 `TrackWeight 中文版.dmg`
3. 打开 DMG，将应用拖入「应用程序」文件夹
4. 首次运行若提示未验证开发者，请在「系统设置 → 隐私与安全性」中点击「仍要打开」

### 方式二：Homebrew

```bash
brew install --cask krishkrosh/apps/trackweight --force
```

### 方式三：从源码构建

1. 克隆本仓库：`git clone https://github.com/borisKP/TrackWeight.git`
2. 用 Xcode 打开 `TrackWeight.xcodeproj`
3. 在项目设置中关闭 App Sandbox（触控板访问所必需）
4. 构建并运行

更多构建流水线细节见 [.github/workflows/README.md](.github/workflows/README.md)。

---

## 🔬 标定过程

重量计算通过以下方式验证：

1. 将 MacBook 触控板直接置于一台传统电子秤之上
2. 在保持手指接触触控板的同时，施加各种已知重量的物体
3. 将压力读数与电子秤的测量值对比并标定
4. 确保在不同重量区间都保持一致精度

---

## ⚠️ 已知限制

- **需要手指接触**：触控板仅在检测到电容时提供压力读数，因此必须在保持接触的情况下间接称重
- **放置方式**：物品需在不影响手指接触的前提下摆放
- **金属物品**：金属可能被识别为手指触摸，建议在物品与触控板之间垫一张纸或布以获得准确读数

---

## 🛠 技术栈

- **SwiftUI** — 用户界面
- **Combine** — 响应式数据流
- **Open Multi-Touch Support** — 底层触控板访问
- **LocalizationManager** — 本 Fork 新增的应用内多语言切换

本项目很大程度上得益于 **Takuto Nakamura**（[@Kyome22](https://github.com/Kyome22)）的出色工作，以及 [Open Multi-Touch Support 库](https://github.com/krishkrosh/OpenMultitouchSupport)。该库提供了：

- 访问 macOS 触控板上的全局多点触控事件
- 包含位置、压力、角度与密度的详细触控数据
- 线程安全的 async/await 触控事件流
- 触控状态追踪与完整的传感器数据

---

## 🙏 致谢

- 原作者 [KrishKrosh](https://github.com/KrishKrosh) — 创造了 TrackWeight
- [Takuto Nakamura](https://github.com/Kyome22) — Open Multi-Touch Support 库
- **中文翻译与多语言化：aibanana**

---

## 📄 许可

本项目基于 [MIT License](LICENSE) 开源（与原项目一致）。

---

## ⚠️ 免责声明

本应用仅用于实验与教育目的。尽管已尽力保证精度，TrackWeight 不应被用于关键测量或对精度要求严苛的商业场景。重要用途请务必用经过标定的电子秤复核。
