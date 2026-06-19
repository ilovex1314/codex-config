---
name: codex-theme-switcher
description: 切换 Codex 桌面端外观主题，把护眼配色预设写入用户的 Codex config.toml。用户要求切换 Codex 主题、修改 Codex 外观颜色、降低黑白对比、使用 Solarized、GitHub Dimmed、Warm Light、Soft Dark、Happy 配色，或恢复原始主题时使用。
---

# Codex Theme Switcher

这个 skill 用来修改 Codex 桌面端外观配置。目标配置文件是：

`C:\Users\Administrator\.codex\config.toml`

优先运行内置 PowerShell 脚本，不要手动改 TOML：

```powershell
powershell -ExecutionPolicy Bypass -File <skill-dir>\scripts\switch_theme.ps1 -Theme dimmed
```

可用主题：

- `dimmed`：默认推荐。参考 GitHub Dark Dimmed，深灰背景、柔和文字，适合长时间使用。
- `soft-dark`：中性暗色。比 `dimmed` 稍亮，蓝调更少。
- `solarized-dark`：Solarized 风格深色主题。
- `warm-light`：暖白纸张感浅色主题。
- `solarized-light`：Solarized 风格浅色主题。
- `happy`：Atom One Dark 风格深色主题，使用青色 `#00BCD4` 作为强调色。
- `original`：恢复这台机器上 Codex 原始的高对比深色/浅色配置。

面向用户的文档：

- 用户问“怎么用这个 skill”或想看说明时，读取 `references/USAGE.md`。
- 用户问“选哪个主题”或想了解主题差异时，读取 `references/THEMES.md`。

如果用户用中文描述主题，先推断到对应主题 ID，再运行脚本：

- 柔和暗色、护眼深色、舒服深色、GitHub Dimmed -> `dimmed`
- 中性暗色、灰色暗色、soft dark -> `soft-dark`
- Solarized 深色、日晒深色 -> `solarized-dark`
- 暖白、纸张感、浅色护眼 -> `warm-light`
- Solarized 浅色、日晒浅色 -> `solarized-light`
- happy、Happy 配色、切换happy配置、Atom One Dark -> `happy`
- 恢复默认、原始主题 -> `original`

切换主题后，告诉用户配置是否已修改。说明当前 Codex 桌面端看起来会在启动时或通过应用内设置读取 `desktop.appearance*` 配置；从外部修改文件后，已打开的 Electron 窗口不一定会立刻重绘。如果颜色没有马上变化，建议重启 Codex。

如果用户追问为什么不能立即生效，说明：app-server 协议里有 `ConfigBatchWriteParams.reloadUserConfig`，它可以把更新后的用户配置热加载到已加载线程，但这不等同于桌面外观状态一定重新渲染。可靠的不重启方式通常是通过 Codex app 内部设置界面切换主题；外部脚本写 `config.toml` 是稳定持久但不保证当前窗口热更新。
