🌐 [中文](Home) · [English](Privacy.en)

# 🔒 隐私与安全

## 仓库里有什么

- 仓库中只有**代码、脱敏夹具和公开文档**
- `Fixtures/` 使用合成账号、保留地址、重算摘要，可以公开
- 原始抓包、真实凭据、真实 MAC、主机名、校园 IP 等不会进入仓库；本机敏感原件放在仓库外的独立归档中

详细历史处理见 [SECURITY.md](https://github.com/yzsm385/JLUGate/blob/main/SECURITY.md)。

## 不入库的东西

- `*.pcap` / `*.pcapng` / `*.har` 与原始抓包文本
- `local/`、`**/PRIVATE.md`
- `docs/debug_proof/`（真机诊断）
- 真实学号、密码、MAC、校园 IP、主机名、摘要
- 含个人信息的截图 / 日志

## 隐私扫描与提交钩子

```bash
# 推送前扫描（会检查 git 跟踪 + 未忽略的新文件）
./scripts/quality/privacy-scan.sh     # 应看到 ✅ 干净

# 安装 pre-commit 钩子（首次克隆一次）
./scripts/hooks/install-hooks.sh
```

扫描覆盖：抓包文件、非合成 MAC、可疑 IPv4、`.local` 主机名、疑似学号、未登记的 32 位摘要。发现命中先人工确认，再脱敏或移到仓库外。

> 截图（OCR 看不见的）和二进制文件不会被文本扫描发现；发布前还要人工检查截图和图片。

## 凭据如何保存

- 正式签名构建：统一身份认证密码保存于 macOS Keychain（`dev.jlugate.app`）
- 便携版 / 未签名构建：密码存放在仅本机用户可读的文件（0600）
- 日志和诊断导出会自动脱敏：账号变 `stu***`，MAC 只留前三段
- 本轮真实凭据与原始样本只在本机 `Archive`（仓库外）；仓库本身可以随时重建 / 下载

## 给开发者的底线

1. 🚫 **开发机不做真实联网认证验证**：测试用 127.0.0.1 上的模拟网关 / 模拟门户；真机验证单独进行
2. 📐 **报文只能照 [docs/CHECKLIST.md](https://github.com/yzsm385/JLUGate/blob/main/docs/CHECKLIST.md) 里的偏移**，不许自创字段；与抓包不一致以抓包为准
3. 🔍 **先怀疑环境，再怀疑凭据**：接口、MAC、DHCP、路由任何一项不对，都不发认证包
4. 🧾 发布前 `make ci` + 人工检查截图 + `./scripts/quality/privacy-scan.sh`

## 发布流程

详见仓库 [docs/PUBLISH.md](https://github.com/yzsm385/JLUGate/blob/main/docs/PUBLISH.md)。关键原则：

- Release 只挂脱敏构建产物；不要把含真实信息的包上传到 GitHub
- 不要把真实凭据贴进 Issue / PR / Wiki / 截图
- 需要反馈诊断日志时用 App 的自动脱敏导出，再人工核对

## 相关

[常见问题](FAQ) · [参与贡献](Contributing) · [SECURITY.md](https://github.com/yzsm385/JLUGate/blob/main/SECURITY.md)
