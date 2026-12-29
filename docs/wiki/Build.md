🌐 [中文](Home) · [English](Build.en)

# 🛠️ 构建与运行

## 仓库结构

- `App/Sources/`：唯一一份 App 源码（macOS 14+ 通用，26+ 自动使用 Liquid Glass）
- `App/Resources/`：图标、Assets.car 等资源
- `App/project.yml`：XcodeGen 配置（最低 macOS 14）
- `Sources/JLUGateCore`：协议、账号、学院、GPA 等核心
- `Sources/JLUGateNet`：通道、认证、探针、路由
- `Sources/jlugate-probe`：命令行探针 / 自测
- `Tests/`：JLUGateCoreTests / JLUGateNetTests
- `scripts/app/`、`scripts/release/`、`scripts/quality/`、`scripts/dev/`、`scripts/hooks/`
- `gpa/`：产品主页与 GPA 网页（`assets/{css,js,images}`、`data/`、`docs/`、`tools/`）
- `docs/`：文档；`docs/README.md` 为索引

## 本地构建（无开发者账号）

```bash
make app-bundle     # → dist/JLU Gate.app（菜单栏常驻，最低 macOS 14）
open "dist/JLU Gate.app"
```

默认 ad-hoc 签名，只在本机运行；不能用于对外分发。

### 单一 App，两套外观

| | 一个 `JLU Gate.app` |
|---|---|
| 最低系统 | macOS 14 (Sonoma) |
| 界面 | macOS 26+：Liquid Glass；macOS 14/15：普通材质 `.regularMaterial` |
| 源码 | `App/Sources/`，无需 Compat 编译条件 |
| 设置兼容模式 | 设置里打开「兼容模式」，或 `JLUGATE_COMPAT=1`，在 26+ 也强制普通材质 |
| bundle id | `dev.jlugate.app` |

`AppearanceCompat.swift` 用 `#available(macOS 26.0, *)` 在运行时选择玻璃或普通材质；二进制 minos 必须是 14.0，SDK 标记为 26.0，这样 26+ 才会启用新外观。

## 用 XcodeGen 生成 Xcode 工程（可选）

```bash
brew install xcodegen
cd App
xcodegen generate
open JLUGate.xcodeproj
```

工程引用仓库根目录的本地 Swift Package。

## 测试与自测

```bash
make test             # 250 条单元测试
make self-test        # 模拟网关 challenge → 登录 → 保活
make portal-self-test # 模拟门户 302 → 登录 → 204
make ci               # 单测 + 两个自测 + 隐私扫描 + 连接冻结检查
```

完整命令列表见 [快速开始](Quick-Start)。

## 打包发布

```bash
make package          # 一次产出 APP 压缩包 + DMG
```

只发布两种安装格式，里面是同一份 App：

| 产物 | 内容 | 用途 |
|---|---|---|
| `dist/JLU Gate x.x.x.zip` | 只含 `JLU Gate.app` | 解压即用；应用内自动更新下载这个包 |
| `dist/JLU Gate x.x.x.dmg` | `JLU Gate.app`、Applications 快捷方式、卸载工具、简短说明 | 首次安装 |

脚本位于 `scripts/release/`，App 构建位于 `scripts/app/`。GitHub Release workflow（`.github/workflows/release.yml`）在推送 `v*` tag 时构建这两种格式并校验版本、图标和 DMG 内容；版本号来自根目录 `VERSION`，tag 必须与之匹配，并上传 `SHA256SUMS.txt`。

## 签名与公证

- 本地默认 ad-hoc 签名。
- `make-app-bundle.sh` 接受 `JLUGATE_SIGN_IDENTITY`（Developer ID Application 身份）和可选的 `JLUGATE_SIGN_KEYCHAIN`，可签出带 hardened runtime、timestamp 的正式包。
- 对外发布的正式版本需要用 Developer ID 签名、Apple 公证并 staple；GitHub Actions 侧需要配置对应凭据后才能自动完成。
- 没有签名的本地包被系统拦截时，见 [安装与首次打开](Install#首次打开遇到系统拦截怎么办)。网络 / 认证核心文件见 [连接路径冻结](Freeze-Policy)。

## 发布前检查清单

```bash
make ci
./scripts/quality/privacy-scan.sh
git status
```

- 修改了网络连接核心文件时先读 [连接路径冻结](Freeze-Policy)
- 用户可见文案在 `docs/UI-COPY.md` 和 `Sources/JLUGateCore/CopyTable-*.swift` 三语同步
- 发布说明写在 `docs/releases/vX.Y.Z.md`
