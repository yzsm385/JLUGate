🌐 [中文](Home) · [English](Contributing.en)

# 🤝 参与贡献

JLU Gate 是一个人照着自己在吉大踩过的坑写的，覆盖面不完整。不需要会 Swift 也能帮上忙。

## 可以补什么

### 学院目录 / 学号识别

- 代码位置：[Sources/JLUGateCore/CollegeDirectory.swift](https://github.com/yzsm385/JLUGate/blob/main/Sources/JLUGateCore/CollegeDirectory.swift)
- 如果你的学院不在 44 所里，或者填学号 / 校园网账号认不出学院，开 Issue 或 PR
- Issue 写：**学院名 + 官网域名 +（如果知道）学号前缀 / 邮箱前缀格式**
- 研究生 / 博士的邮箱前缀只有姓名 + 2 位入学年份，没有学院代码；学院需要手动选一次

### 常用站点 / 体检探针

- 站点合集：[Sources/JLUGateCore/JLUSiteDirectory.swift](https://github.com/yzsm385/JLUGate/blob/main/Sources/JLUGateCore/JLUSiteDirectory.swift)
- 想补一个常用入口：Issue 写 **站点名 + 域名 +「公网 / 仅校内 / 需 VPN」+ 一句话用途**
- 体检站点：[Sources/JLUGateNet/ReachabilityService.swift](https://github.com/yzsm385/JLUGate/blob/main/Sources/JLUGateNet/ReachabilityService.swift)，加探针前先看 [功能详解](Features)

### 真机验证 / 文案 / 文档

- 不同机型、不同校区（朝阳 / 南湖 / 和平 / 南岭 / 新民 / 南部）的真实环境测试
- 界面文案哪里读不懂、哪里不准确
- Wiki 文档：直接改对应页面或开 Issue 指出

## 反馈 Bug 时带上这些

建议在 GitHub 提 Issue 时写明：

- **系统**：macOS 版本、Apple Silicon / Intel
- **版本**：JLU Gate 版本号（设置 → 版本更新）
- **接入方式**：有线 / JLU.PC / JLU.WIFI / 自动
- **现象**：看到的具体提示文字或截图
- **诊断**：诊断页 →「导出诊断报告文件…」或「把诊断内容复制到剪贴板」（已自动脱敏，请再检查一遍）
- **代理**：是否开着代理 / VPN，模式是规则 / 全局 / TUN

> ⚠️ **不要贴**：明文密码、完整学号、真实 MAC 地址、未脱敏的原始抓包。Issue / PR 里只要描述和脱敏日志。

## Issue 与 Project 字段

维护时使用 GitHub Project 的分类字段：

| 字段 | 选项 |
|---|---|
| 类型 | Bug / 功能建议 / 文档 / 其他 |
| 优先级 | P0 紧急 / P1 高 / P2 普通 / P3 低 |
| 模块 | 账号与登录 / 校园网连接 / 网络体检 / 校园站点 / GPA 网页 / 打包发布 / 文档 |
| 平台 | macOS 应用 / 网页 / GitHub / 其他 |
| Status | Todo / In Progress / Done |

提 Issue 不需要自己设置这些字段，维护者会归类。

## 本地开发与提交前检查

```bash
# 完整测试（250 条）与离线自测
make test
make ci

# 隐私扫描：必须输出「✅ 干净」
./scripts/quality/privacy-scan.sh

# 安装提交前钩子（首次克隆一次）
./scripts/hooks/install-hooks.sh
```

- 连接相关改动先读 [连接路径冻结](Freeze-Policy)
- 代码结构、构建与打包见 [构建与运行](Build)
- 文档索引见 [docs/README.md](https://github.com/yzsm385/JLUGate/blob/main/docs/README.md)

## 文档 / 截图贡献

- 设计文档保留带图的 HTML：[docs/design/JLUDrCOMSwiftPlan.html](https://github.com/yzsm385/JLUGate/blob/main/docs/design/JLUDrCOMSwiftPlan.html)
- 纯文字说明用 Markdown
- 截图和示例请使用脱敏数据（合成账号、保留地址、占位 MAC），不要使用真实用户数据
