# 主题说明

这里记录 `codex-theme-switcher` 目前内置的主题。真实颜色值在 `themes.json`，这份文档只解释使用场景。

## dimmed

推荐默认主题。深色背景不是纯黑，文字也不是纯白，减少黑白硬对比。

适合：

- 晚上使用
- 长时间看聊天和代码
- 觉得默认黑白配色刺眼

主要颜色：

- 深色背景：`#22272e`
- 深色文字：`#c9d1d9`
- 强调蓝：`#58a6ff`

## soft-dark

中性暗色。背景更像深灰蓝，整体比 dimmed 稍微柔一点。

适合：

- 不喜欢 GitHub Dimmed 那种偏蓝灰的人
- 想要暗色，但不想太冷

主要颜色：

- 深色背景：`#252936`
- 深色文字：`#d6deeb`
- 强调蓝：`#7aa2f7`

## solarized-dark

Solarized 风格深色。颜色更有经典终端感，背景偏青黑，文字偏灰绿。

适合：

- 喜欢 Solarized 的用户
- 终端、代码阅读场景

主要颜色：

- 深色背景：`#002b36`
- 深色文字：`#93a1a1`
- 强调蓝：`#268bd2`

## warm-light

暖白浅色。背景接近纸张，不是纯白。

适合：

- 白天使用
- 房间光线较亮
- 不喜欢暗色模式的人

主要颜色：

- 浅色背景：`#fbf7ef`
- 浅色文字：`#2f3437`
- 强调蓝：`#2f6f9f`

## solarized-light

Solarized 风格浅色。比普通白底更柔和，颜色更偏复古。

适合：

- 喜欢 Solarized
- 白天看代码
- 想要低刺激浅色主题

主要颜色：

- 浅色背景：`#fdf6e3`
- 浅色文字：`#586e75`
- 强调蓝：`#268bd2`

## happy

Atom One Dark 风格深色主题，背景调成更柔和的暗淡紫，使用你提供的 VS Code 配置里的青色 `#00BCD4` 作为强调色。Codex 当前主题配置不像 VS Code 那样支持 `activityBarBadge.background`、`tab.activeBorder` 这类细粒度 UI token，所以这里把 `#00BCD4` 映射到 Codex 的 `accent` 和 `skill` 颜色。

适合：

- 喜欢 Atom One Dark，但想要更淡紫一点的背景
- 想要更明快的青色强调色
- 想通过 `切换happy配置` 快速触发

主要颜色：

- 深色背景：`#302a3d`
- 深色文字：`#d8d3e6`
- 强调青：`#00BCD4`

## original

恢复 Codex 原始高对比配置。

适合：

- 想回到默认效果
- 测试新主题前后差异
