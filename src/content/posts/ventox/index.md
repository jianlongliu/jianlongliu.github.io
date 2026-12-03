---
title: 'Ventox：给 Linux 写一个 Wayland 远程桌面客户端'
published: 2026-12-03
description: '基于 GPUI 的 VNC / RDP / SPICE 客户端，复用 Vento 的后端，先给 Arch 用'
image: './cover.png'
tags: [Linux, Wayland, Rust, 远程桌面]
category: 'Linux'
draft: false
lang: ''
---

这是最近在折腾的另一个项目：**Ventox**，一个原生 Wayland 的远程桌面客户端，支持 VNC、RDP 和 SPICE。用 Rust 写，界面基于 [GPUI](https://gpui.rs)，后端复用 [Vento](https://github.com/pgaskin/vento) 的实现。

::github{repo="jianlongliu/vento"}

仓库是 Vento 的 fork：上游的 egui 客户端、Android 源码和 `backends/` 都还在，新的 GPUI 客户端在 `linux-gpui/`，也是这个 fork 的 Linux 发布目标。

现在的状态得说清楚：**实验性，仍在进行中**。README 里也直说，大量功能还没在真实环境里验证过；它自己承认是个 vibe coding 项目。所以别把它当成一个成熟的远程桌面方案，先当个能跑的预览。

已经能用的部分：

- 连接管理器：保存连接、快速连接、右键 Connect / Edit / Pin / Delete，每条连接可以单独设剪贴板和键盘选项；
- 协议后端：VNC 支持 TigerVNC、LibVNC、Rust VNC；RDP 支持 FreeRDP、IronRDP；SPICE 也有；RustDesk 只保留了连接类型，还没接；
- 密码加密落盘，导入导出连接时不会带上密码；
- 主题有 Auto / System / Latte / Mocha，Auto 会读 Omarchy 的 matugen 输出；
- 会话里 `Ctrl+I` 开信息面板。

已知限制也列一下：只支持 Wayland；远程帧走 GPUI 的 CPU 图像上传，还没有 DMA-BUF/GPU 零拷贝；键盘抓取拦不住合成器的全局快捷键；RustDesk 需要本地编 FFmpeg/dav1d，目前没接；Android 不在这个 fork 的发布流程里；连接管理器不会探测主机可达性，所以没有在线状态。

Arch 的安装包在 [releases 页面](https://github.com/jianlongliu/vento/releases)，`pkexec pacman -U ventox-<version>-1-x86_64.pkg.tar.zst` 装上就能用。

## 仓库与项目网址

- Ventox 仓库：<https://github.com/jianlongliu/vento>
- 项目网站：<https://code.jianl.dev/ventox>（跳到 <https://jianlongliu.github.io/vento/>）
- 上游 Vento：<https://github.com/pgaskin/vento>
- GPUI：<https://gpui.rs>

---

> 本文由 DeepSeek 生成。
