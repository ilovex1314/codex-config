# Codex 主题切换使用说明

这个 skill 用来切换 Codex 桌面端的护眼主题。它会修改：

`C:\Users\Administrator\.codex\config.toml`

每次切换前都会自动备份原配置，备份文件会放在同一目录下，名字类似：

`config.toml.bak-theme-20260603-193125`

## 常用说法

你可以直接对 Codex 说：

- `切换主题到 dimmed`
- `切换成柔和暗色`
- `切换到暖白浅色`
- `换成 solarized-dark`
- `切换happy配置`
- `恢复原始主题`

Codex 会把中文说法映射到下面的主题 ID，然后运行脚本。

## 主题 ID

- `dimmed`：推荐默认值，柔和深色，适合长时间聊天和写代码。
- `soft-dark`：中性暗色，比 dimmed 少一点蓝调。
- `solarized-dark`：Solarized 风格深色，适合喜欢经典终端配色的人。
- `warm-light`：暖白浅色，适合白天和亮环境。
- `solarized-light`：Solarized 风格浅色。
- `happy`：Atom One Dark 风格深色主题，使用青色 `#00BCD4` 作为强调色。
- `original`：恢复 Codex 原始黑白高对比配置。

## 手动运行

一般不需要手动运行。如果你想自己执行，可以用：

```powershell
powershell -ExecutionPolicy Bypass -File C:\Users\Administrator\.codex\skills\codex-theme-switcher\scripts\switch_theme.ps1 -Theme dimmed
```

把 `dimmed` 换成其他主题 ID 即可。

## 为什么有时要重启

这个 skill 是从外部修改 Codex 的配置文件。当前 Codex 桌面端看起来会在启动时读取 `desktop.appearance*` 配置，并把主题放进正在运行的窗口状态里。

所以配置文件已经改了，但当前窗口不一定马上重新绘制。脚本会尝试触碰全局状态文件，让 app 有机会感知变化；如果界面没有马上变色，重启 Codex 后会生效。

## 不重启方案

目前可以分三种情况理解：

- 在 Codex app 自己的设置界面里切换外观：最可能立即生效，因为这是应用内部状态变化。
- 通过 app-server 的配置接口写配置并设置 `reloadUserConfig = true`：可以热加载用户配置到已加载线程，但它主要面向线程配置，不保证桌面外观立即重绘。
- 从外部直接改 `config.toml`：最稳定，但通常需要重启或应用内部触发一次主题切换。

所以这个 skill 的默认策略是先安全写配置和备份；如果未来确认了稳定的 app-server 外观重绘接口，再把脚本升级成真正热切换。

## 回滚

有两种方式：

- 说 `恢复原始主题`，会切到 `original` 预设。
- 找到最近的 `config.toml.bak-theme-*` 备份，恢复成 `config.toml`。
