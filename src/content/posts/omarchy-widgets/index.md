---
title: 'vantage 与 Omarchy 状态栏三件套：顺手攒的小工具'
published: 2026-12-03
description: '一个已经退休的 TUI 工具集，外加三个让状态栏顺手一点的小插件'
image: './cover.png'
tags: [Linux, Omarchy, niri, Rust, QML]
category: 'Linux'
draft: false
lang: ''
---

Omarchy 的状态栏支持第三方插件，写起来挺方便，于是顺手攒了几个。另外还有一个用 Rust 写的 TUI 工具集——它已经退休了，但退休的原因挺有意思。

## vantage：一个 TUI 工具集，以及它为什么退休

::github{repo="jianlongliu/vantage"}

用 [ratatui](https://github.com/ratatui/ratatui) 写的 TUI 小工具集，四个功能：切分辨率、改电池充电阈值、开关 paru 的执行权限、切默认 AI agent。

现在**已归档**。原因不是不好用，而是这四件事后来都搬进图形界面了：分辨率归状态栏的 Monitor 面板、充电阈值归电池面板的 CHARGE LIMIT、paru 权限和默认 agent 归菜单。TUI 干不过一个点一下就行的面板——那就把仓库当存档，功能搬走，写清楚每个功能现在住哪儿。

Rust 单文件二进制，release 里留了 x86_64 的构建，想考古的可以直接下载。

## 状态栏插件三件套

### Workspace Pill

::github{repo="jianlongliu/omarchy-workspace-pill"}

GNOME 45 风格的工作区指示器：每个工作区一个小实心点，当前那个横着展开成胶囊。纯视觉——没有数字、没有边框、没有重底色，颜色取自状态栏自己的前景色（未选中约 34% alpha、当前约 85%），切换时有 220ms 的宽度和颜色过渡。点某个点可以直接切到那个工作区，没有按钮边框。

### Wallpaper AIO

::github{repo="jianlongliu/omarchy-wallpaper-aio"}

把自定义壁纸库接到 Omarchy 的主题背景选择器上：做法是往 `~/.config/omarchy/backgrounds/<主题>` 建一条软链，统一指向自己的壁纸库（默认 `~/Pictures/wallpapers`）。不含壁纸、不含取色，只解决「换壁纸只能翻主题自带那几张」这一件事。

### System Menu

::github{repo="jianlongliu/omarchy-system-menu"}

一个按钮，点一下直接开 System 菜单（锁屏 / 挂起 / 注销 / 重启 / 关机），省掉从根菜单进去的两步。背后就是 `omarchy menu toggle system`。

## 仓库与项目网址

- vantage：<https://github.com/jianlongliu/vantage>（已归档）
- omarchy-workspace-pill：<https://github.com/jianlongliu/omarchy-workspace-pill>
- omarchy-wallpaper-aio：<https://github.com/jianlongliu/omarchy-wallpaper-aio>
- omarchy-system-menu：<https://github.com/jianlongliu/omarchy-system-menu>
- Omarchy：<https://github.com/basecamp/omarchy> / <https://omarchy.org/>
- ratatui：<https://github.com/ratatui/ratatui>

> 这几个插件没有单独的项目网站，仓库 README 就是项目页。

---

> 本文由 DeepSeek 生成。
