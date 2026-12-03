---
title: '把 Omarchy 搬到 niri：onarchi 与 Nirism'
published: 2026-12-03
description: '一个把 Omarchy 真移植到 niri，一个在 Hyprland 上复刻 niri 的手感——两条路，同一个目标'
image: './cover.webp'
tags: [Linux, niri, Omarchy, Arch, QML]
category: 'Linux'
draft: false
lang: ''
---

[Omarchy](https://github.com/basecamp/omarchy) 是 basecamp 那套「Arch + Hyprland 开箱即用」的桌面方案。好看是真好看，但它跟 Hyprland 绑得很死。而我日常用的合成器是 [niri](https://github.com/YaLTeR/niri)——纵向滚动、工作区有方向感，用习惯之后回不去了。于是冒出个念头：**能不能把 Omarchy 整个搬到 niri 上？**

## onarchi：真的搬过去

::github{repo="jianlongliu/onarchi"}

`onarchi` 就是这个答案。它不是「照着样式自己抄一遍」，而是把 Omarchy 的源码拿过来打补丁、跑在 niri 上：

- QML 壳层（状态栏、工作区、背景）按 niri 的口径重写、打补丁；
- `port-bin/` 里一组 PATH 优先级更高的垫片，把跟 Hyprland 耦合的地方翻译成 niri。最关键的是 `hyprctl` 垫片，因为 Omarchy 的 `bin/` 里到处都在调它；还有 `uwsm-app`，那是 uwsm 会话才有的东西，niri 会话下没有，不打垫片会有一堆调用点直接死；
- `niri.patch` + `Niri.qml` 组成幂等覆盖层，跑完 `omarchy update` 还能重新贴上；
- 开机动画、锁屏、磨砂玻璃这些细节也一起搬了过来。

代价是它**不是一个安装器**：假设你已经有一个能登录的 Arch + niri 会话，并且愿意照着 `docs/INSTALL.md` 手动来。仓库里那几卷文档（移植主线、视觉、行为、插件、垫片、上游跟进、迁移、本机改动、锁屏登录）基本把踩过的坑都记下来了，想复刻的话建议从文档读起。

> 锁屏上的指纹与面部解锁：[《为 Arch Linux 实现指纹识别和面部解锁》](https://jianl.dev/posts/howdy-fprintd/)

顺带一提：这个仓原名 `omarchy-on-niri`，2026-09-28 改的名。另一个仓 `Nirism` 走的是另一条路子，两仓不是同一份代码，别混。

> 这套桌面跑在 ThinkPad X1 Carbon Gen 9 上，硬件与装机过程写在[《ThinkPad X1 Carbon Gen 9 个人使用指南》](https://jianl.dev/posts/panther/)里。

## Nirism：不换合成器，只偷 niri 的手感

::github{repo="jianlongliu/Nirism"}

`onarchi` 是把合成器换掉；但有些时候你不想动合成器，只想让 Hyprland 用起来像 niri。`Nirism` 干的就是这个：

- `SUPER + TAB` 打开**滚动总览**：工作区卡片网格 + 背景模糊，滚轮带动画切换工作区；
- 平铺状态下 `SUPER + 滚轮` **纵向滑动**切工作区，滚到空工作区就停住，不会无限往下新建；
- `SUPER + CTRL + ↑/↓` 把当前窗口往上/下工作区扔，碰到空工作区同样停住；
- `ALT + TAB` 换成 Fathom 深度式切换器：窗口按「多久没用过」排 z 轴，最近用的在最前面。

效果本体分别来自 [`yayuuu/hyprland-scroll-overview`](https://github.com/yayuuu/hyprland-scroll-overview) 和 [`mtolhuys/fathom`](https://github.com/mtolhuys/fathom) 两个第三方插件，这个仓负责把它们接进 Omarchy 的绑定体系里。比如滚动总览必须走 Lua API 调用，写成 dispatcher 字符串会**静默空操作**——这种坑不踩一遍是不知道的。

名字里的「niri 风格」只指操作习惯，不是窗口管理器本身。README 里写了三遍这件事，因为真的会有人搞混。这个仓原名 `omarchy-like-niri`，也是 2026-09-28 改的名。

## 仓库与项目网址

- onarchi：<https://github.com/jianlongliu/onarchi>
- Nirism：<https://github.com/jianlongliu/Nirism>
- Omarchy：<https://github.com/basecamp/omarchy>
- niri：<https://github.com/YaLTeR/niri>
- hyprland-scroll-overview：<https://github.com/yayuuu/hyprland-scroll-overview>
- Fathom：<https://github.com/mtolhuys/fathom>

---

> 本文由 DeepSeek 生成。
