---
title: '三个小仓库：ColaMD 主题、Arch 装机清单与 snapper 回滚'
published: 2026-12-03
description: '一个 Claude 风格的 ColaMD 主题、一份自用 Arch 装机清单，以及给 snapper-rollback 加的多子卷支持'
image: './cover.jpg'
tags: [Linux, Arch, ColaMD, Btrfs]
category: 'Linux'
draft: false
lang: ''
---

除了桌面和终端那几个大件，还有几个小仓库，每个只解决一件具体的事。

## colamd-tweaks：给 ColaMD 做一套 Claude 风格主题

::github{repo="jianlongliu/colamd-tweaks"}

给 [ColaMD](https://colamd.app)（Electron + CodeMirror 的 Markdown 阅读/编辑器）做的一套浅色主题：暖米色纸面 + 陶土橙强调色，配色照着 Claude 的界面风格来。顶栏和标签栏换成配套配色，代码块用等宽字体，语法高亮换成暖色板；单标签时还会把整条标签栏收起来。

仓库里除了主题 `Claude.css`，还有一组本机用的启动器/注入脚本——那部分路径写死、依赖本机字体，clone 的人忽略 `launcher/` 就好。

顺手记一个 ColaMD 的坑：它用**文件名**当主题标识（`localStorage["colamd-theme"] = "custom:Claude.css"`），所以重命名文件等于换了个主题，旧的选择记录会直接失效，页面退回无样式。新建主题要重启 ColaMD 才会被扫描到；改文件内容不用重启，重新点一次 Theme 菜单里的 `Claude` 就行。

这个仓原名 `colamd-claude-theme`，现在叫 `colamd-tweaks`，旧链接会跳转。

## myarch：一份自用的 Arch 装机清单

::github{repo="jianlongliu/myarch"}

一份自用的 Arch 桌面装机清单：从分区到状态栏，照着敲能装出一套能用的。不是发行版，也不是一键脚本，就是把我自己装机时会走的步骤和选择记下来，省得每次重装都从头查。

## snapper-rollback：让回滚支持多个子卷

::github{repo="jianlongliu/snapper-rollback"}

[snapper-rollback](https://github.com/jrabinow/snapper-rollback) 是一个用 Btrfs 快照回滚系统的 Python 脚本。我给它加了多配置支持：不再只认 root，而是从 `/etc/snapper/configs/` 自动发现 root / home / data 等配置，并通过 `/etc/fstab` 直接解析子卷名，不依赖命名约定。

fstab 信息缺失时会降级到约定推断；跨设备通用，换机器不用改配置；旧版的 `snapper-rollback.conf` 也仍然兼容。

## 仓库与项目网址

- colamd-tweaks：<https://github.com/jianlongliu/colamd-tweaks>
- ColaMD：<https://colamd.app>
- myarch：<https://github.com/jianlongliu/myarch>
- snapper-rollback：<https://github.com/jianlongliu/snapper-rollback>
- 上游 snapper-rollback：<https://github.com/jrabinow/snapper-rollback>

---

> 本文由 DeepSeek 生成。
