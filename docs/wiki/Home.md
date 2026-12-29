🌐 [中文](Home) · [English](Home.en)

<p align="center">
  <img src="images/app-icon.png" width="112" alt="JLU Gate 应用图标">
</p>

<h1 align="center">JLU Gate Wiki</h1>

> 📌 吉林大学校园网的 macOS 菜单栏工具 · 完整使用手册与开发文档

主面板只做一件事：让你知道现在是什么状态、下一步按哪个按钮。下面这些页面把每一个按钮、每一种设置、每一条出错提示都讲清楚。

<p align="center">
  <a href="https://github.com/yzsm385/JLUGate/releases/latest"><b>📥 下载最新版</b></a> ·
  <a href="Install"><b>📦 安装</b></a> ·
  <a href="Usage"><b>🚀 第一次连接</b></a> ·
  <a href="FAQ"><b>🩺 遇到问题</b></a>
</p>

![JLU Gate 菜单栏面板](images/panel-zh-hans.png)

## 第一次用从这里开始

1. [安装与首次打开](Install) — 选对安装包、拖进「应用程序」、处理首次打开和自动更新
2. [使用教程](Usage) — 从向导到主面板，每个按钮在什么时候按、按了发生什么
3. [设置详解](Settings) — 账号、链路、静态参数、DNS、网卡、路由保障、更新和高级区
4. [吉大常用站点与我的学院](Campus-Links) — 站点搜索、复制账号密码、学院官网
5. [GPA / 推免测算](GPA) — 从菜单栏打开网页计算器、选专业、勾课、看目标 GPA
6. [体检 · 详情 · 诊断](Health-Check) — 断网、代理、DNS、出口 IP 一层层查
7. [常见问题与排障](FAQ) — 报错提示对应的问题和下一步
8. [界面截图](Screenshots) — 全部界面截图与说明

## 功能地图

| 功能 | 入口 | 详细说明 |
|---|---|---|
| 三网接入（有线 / JLU.PC / JLU.WIFI） | 主面板「冲鸭！登录！」 | [使用教程](Usage#第一次连接) · [功能详解](Features#三网接入) |
| 账号密码与连接向导 | 面板「重新设置一下…」 | [使用教程](Usage#第一次连接) |
| 自动保活、掉线重连、休眠唤醒 | 自动进行，状态卡显示 | [功能详解](Features#三网接入) |
| 网卡与静态参数 | 设置 → 链路设置 / 静态网络参数 | [设置详解](Settings#静态网络参数) |
| 常用站点与我的学院 | 底栏「宝藏站点」 | [站点与学院](Campus-Links) |
| 网络体检 | 底栏「体检」 | [体检 · 详情 · 诊断](Health-Check) |
| 网络详情 / 代理与 TUN | 底栏「详情」 | [体检 · 详情 · 诊断](Health-Check) |
| 诊断导出与参数卡 | 底栏「诊断」 | [体检 · 详情 · 诊断](Health-Check#诊断与导出) |
| GPA / 推免测算 | 主面板「GPA / 推免测算」卡片 | [GPA 使用教程](GPA) |
| 自动更新 | 主面板底部更新栏 | [安装与首次打开](Install#自动更新) |
| 开机自启 | 设置 → 开机自启 | [设置详解](Settings#开机自启) |
| 手动刷新 / 重新设置 / 退出 | 主面板和底栏按钮 | [使用教程](Usage#主面板上的每个按钮) |

## 开发者文档

| 页面 | 内容 |
|---|---|
| [快速开始](Quick-Start) | `make` 命令、测试、`jlugate-probe` 只读诊断 |
| [构建与运行](Build) | 新版 / 兼容版构建、XcodeGen、打包、发布 |
| [连接路径冻结](Freeze-Policy) | 网络核心哪些文件不能随便动、要改怎么改 |
| [真机验证](Real-Device-Test) | 在真实校园网环境验证认证与保活 |
| [隐私与安全](Privacy) | 脱敏、凭据存放、隐私扫描、发布流程 |
| [参与贡献](Contributing) | 学院 / 站点 / 体检探针 / 文案 / Issue 规范 |

## 仓库与帮助

- [源码仓库](https://github.com/yzsm385/JLUGate)
- [问题反馈](https://github.com/yzsm385/JLUGate/issues) — 提问前请先看 [常见问题](FAQ)，贴日志前先脱敏
- [版本发布](https://github.com/yzsm385/JLUGate/releases)
- [仓库内文档索引](https://github.com/yzsm385/JLUGate/blob/main/docs/README.md)

> ⚠️ 不要在 Issue、截图或日志里贴明文密码、完整学号、真实 MAC、原始抓包。诊断导出默认会自动脱敏，但仍请自己再检查一遍。
