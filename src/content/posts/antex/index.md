---
title: 'antex：让 opencode 的 TUI 跑在 Ante 后端上'
published: 2026-12-03
description: '照着 opencode 的 server API 做一个垫片，让现成的 TUI 以为自己在跟 opencode 说话——数据全部换成 Ante'
image: './cover.png'
tags: [Ante, opencode, Rust, TUI]
category: 'IT'
draft: false
lang: ''
---

还有一个比较疯的：把 [opencode](https://github.com/sst/opencode) v2 自带的 TUI 接到 Ante 后端上跑。做法是**照着 opencode 要求的 server API 实现一个垫片**，让 `opencode --server <url>` 分辨不出真假——界面、主题、键位一行不改，数据换成 Ante 的。理念和 `onarchi` 是同一套：**改接口，不改消费者**。

::github{repo="jianlongliu/antex"}

这个仓原名 `ante-opentui`，现在叫 `antex`（ANTEX = ANTE + OPENTUI），旧链接会 301 跳过来。分层大概是这样：

```text
OpenTUI（opencode 的界面）      ← 界面
        ↕  opencode 协议（本仓库实现的垫片）
antex（一个二进制）             ← 垫片
        ↕  ante-sdk / ante serve --stdio
Ante                            ← 后端
```

界面里看到的每一条都是真数据，不是模拟：启动、提示词送达、流式文本、推理、工具调用、审批、失败，全由垫片喂 Ante 的真事件。会话列表、恢复后继续、`/undo`、`/redo`、`!` 命令这些也都接在 Ante 的真接口上，不是前端遮一层。

代价也写得很诚实：**Ante 没有的概念**（LSP、VCS、终端、子代理会话）直接从界面里摘掉，而不是留一个点了没反应的入口；MCP 按 `~/.ante/settings.json` 里的配置来，面板里不能启停——Ante 没有运行时开关。仓库 README 里把「不装样子」写得很清楚，相关的取舍和查证过程在 `docs/` 里也有记录。

另外，antex 把遥测关死了：自身不发，而且给所有 Ante 子进程都带上 `ANTE_TELEMETRY=off`。这点在现在的工具里算加分项。

## 仓库与项目网址

- antex 仓库：<https://github.com/jianlongliu/antex>
- 项目网站：<https://code.jianl.dev/antex>（跳到 <https://jianlongliu.github.io/antex/>）
- 界面展示：<https://jianlongliu.github.io/antex/showcase.html>
- 技术文档：<https://jianlongliu.github.io/antex/docs/>
- Ante：<https://github.com/AntigmaLabs/ante>
- opencode：<https://github.com/sst/opencode>

---

> 本文由 DeepSeek 生成。
