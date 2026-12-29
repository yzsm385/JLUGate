<a id="top"></a>
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/branding/app-icon-dark-256.png">
    <source media="(prefers-color-scheme: light)" srcset="docs/branding/app-icon-256.png">
    <img alt="JLU Gate App Icon" src="docs/branding/app-icon-256.png" width="128" height="128">
  </picture>
</p>

<h1 align="center">JLU Gate</h1>

<p align="center">
  <a href="#top">🌐 中文</a> ·
  <a href="#english">🇬🇧 English</a> ·
  <a href="https://github.com/yzsm385/JLUGate/releases/latest">📦 最新下载</a> ·
  <a href="https://github.com/yzsm385/JLUGate/wiki">📖 使用手册</a>
</p>

> 📌 吉林大学校园网的 macOS 菜单栏小工具。界面支持 **简体中文 / 繁體中文 / English**，跟着系统语言走。

宿舍网线、JLU.PC、JLU.WIFI 三扇门，账号只填一次。该走哪条路它自己认，掉了线自己接回来；顺带把常用校园站点、GPA / 推免测算、网络体检和代理路由诊断都收进菜单栏。

> 支持 macOS 14 及以上：26+ 自动使用 Liquid Glass，14 / 15 自动使用普通材质。**完整教程、每个按钮的用法和排障都在 [Wiki](https://github.com/yzsm385/JLUGate/wiki)**。

<p align="center">
  <img src="docs/screenshots/panel-zh-hans.png" width="320" alt="JLU Gate 主面板">
</p>

## 📥 下载

去 [Releases](https://github.com/yzsm385/JLUGate/releases/latest) 下载：

| 格式 | 适合什么 | 里面有什么 |
|---|---|---|
| **DMG** `JLU-Gate-vX.Y.Z.dmg` | 第一次安装 | App、Applications 快捷方式、卸载工具、简短说明 |
| **APP 压缩包** `JLU-Gate-vX.Y.Z.zip` | 直接运行 / 应用内自动更新 | 只含 `JLU Gate.app`，解压即用 |

两者是同一个 App，bundle id 相同，二选一安装，不要同时放两份。系统要求 macOS 14 及以上。2.1.1 正式包已使用 Developer ID 签名并经过 Apple 公证。首次打开、开机自启、自动更新和卸载步骤见 **[安装与首次打开](https://github.com/yzsm385/JLUGate/wiki/Install)**。

## 🚀 快速上手

打开菜单栏图标 → 第一次会进入设置向导：

1. 填学校邮箱前缀和统一身份认证密码（不是校园卡密码，也不是吉大邮箱独立密码）
2. 选接入方式：自动识别 / 有线 / JLU.PC / JLU.WIFI
3. 有线和 JLU.PC 填学校分配的固定 IP、网关、DNS、登记 MAC；JLU.WIFI 不用填静态地址
4. 回主面板点「冲鸭！登录！」

- 第一次连接和主面板每个按钮：**[使用教程](https://github.com/yzsm385/JLUGate/wiki/Usage)**
- 设置页每一项：**[设置详解](https://github.com/yzsm385/JLUGate/wiki/Settings)**
- 常见报错与下一步：**[常见问题](https://github.com/yzsm385/JLUGate/wiki/FAQ)**

## ✨ 主要功能

| 功能 | 说明 |
|---|---|
| 三网接入 | 自动识别链路，10 秒保活，掉线自动重连，休眠唤醒 / 插拔网线自适应 |
| MAC 与参数 | 当前 / 出厂 / 登记 MAC 并排显示；静态参数一键核对（只抄手动配置，不抄 DHCP） |
| 宝藏站点 | 常用校园入口分类搜索、复制账号；密码 60 秒清剪贴板；我的学院 / 校园门户 |
| 网络体检 | 能否上网、出口 IP、WebRTC、DNS 泄漏、人机验证、IP 纯净度、带宽三档对比 |
| 详情与诊断 | 代理 / TUN 出口、路由、网卡；诊断报告自动脱敏，参数卡导出导入 |
| GPA / 推免测算 | 48 个学院、1030 套 2022–2026 级主修方案；网页计算器逐门计算，详见 **[GPA 教程](https://github.com/yzsm385/JLUGate/wiki/GPA)** |
| 其他 | 自动更新、开机自启、三语界面、作息提醒、Keychain 密码保护 |

完整功能说明：[功能详解](https://github.com/yzsm385/JLUGate/wiki/Features) · 界面截图：[截图页](https://github.com/yzsm385/JLUGate/wiki/Screenshots)

## 🛠 开发与文档

```bash
make test             # 250 条单元测试
make ci               # 测试 + 离线自测 + 隐私扫描 + 连接冻结检查
make app-bundle       # → dist/JLU Gate.app（macOS 14+ 单一 App）
make package          # 生成 APP 压缩包 + DMG
```

源码、文档和构建脚本说明见 **[docs/README.md](docs/README.md)**；开发文档在 Wiki 的 [快速开始](https://github.com/yzsm385/JLUGate/wiki/Quick-Start)、[构建与运行](https://github.com/yzsm385/JLUGate/wiki/Build)、[连接路径冻结](https://github.com/yzsm385/JLUGate/wiki/Freeze-Policy)、[真机验证](https://github.com/yzsm385/JLUGate/wiki/Real-Device-Test) 和 [隐私与安全](https://github.com/yzsm385/JLUGate/wiki/Privacy)。

## 🤝 参与贡献

学院目录、常用站点、体检探针、真机测试、文案和 Wiki 都欢迎补充。提 Issue 前请先看 [贡献指南](https://github.com/yzsm385/JLUGate/wiki/Contributing)，贴日志前请脱敏。

> ⚠️ 不收任何真实凭据；Issue / PR / 截图里不要出现明文密码、完整学号、真实 MAC 或原始抓包。规则见 [SECURITY.md](SECURITY.md)。

---

<a id="english"></a>

## 🇬🇧 English

JLU Gate is a macOS menu-bar utility for Jilin University's campus network. Enter your JLU Pass credentials once and use them for wired Ethernet, JLU.PC and JLU.WIFI; it picks the right path automatically and reconnects quietly. It also bundles campus links, a GPA / admission calculator and network health checks.

- **Download**: [Releases](https://github.com/yzsm385/JLUGate/releases/latest) · requires macOS 14+
  - First install: `JLU-Gate-vX.Y.Z.dmg` (app, Applications shortcut, uninstaller)
  - Direct run / auto-update: `JLU-Gate-vX.Y.Z.zip` (the `.app` bundle only)
  - The 2.1.1 release is Developer ID signed and notarized by Apple
- **Manual / tutorials**: [Wiki home](https://github.com/yzsm385/JLUGate/wiki/Home.en) · [Install](https://github.com/yzsm385/JLUGate/wiki/Install.en) · [Usage](https://github.com/yzsm385/JLUGate/wiki/Usage.en) · [Settings](https://github.com/yzsm385/JLUGate/wiki/Settings.en) · [FAQ](https://github.com/yzsm385/JLUGate/wiki/FAQ.en)
- **Development**: [Features](https://github.com/yzsm385/JLUGate/wiki/Features.en) · [Quick Start](https://github.com/yzsm385/JLUGate/wiki/Quick-Start.en) · [Build & Run](https://github.com/yzsm385/JLUGate/wiki/Build.en) · [Privacy](https://github.com/yzsm385/JLUGate/wiki/Privacy.en) · [Contributing](https://github.com/yzsm385/JLUGate/wiki/Contributing.en)

See [docs/README.md](docs/README.md) for the in-repo documentation index. Never paste real credentials, full student IDs, real MAC addresses or raw captures into issues or screenshots.
