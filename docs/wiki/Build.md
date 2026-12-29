🌐 [中文](Home) · [English](Build.en)

# 🛠️ 构建与运行

## 仓库结构

- `App/Sources/`：新版与兼容版共用的 App 源码
- `App/Resources/`：图标、Assets.car 等资源
- `App/project.yml`：新版 XcodeGen 配置（macOS 26，Liquid Glass）
- `App/Compat/project.yml`：兼容版 XcodeGen 配置（macOS 14，定义 `JLUGATE_COMPAT`）
- `Sources/JLUGateCore`：协议、账号、学院、GPA 等核心
- `Sources/JLUGateNet`：通道、认证、探针、路由
- `Sources/jlugate-probe`：命令行探针 / 自测
- `Tests/`：JLUGateCoreTests / JLUGateNetTests
- `scripts/app/`、`scripts/release/`、`scripts/quality/`、`scripts/dev/`、`scripts/hooks/`
- `gpa/`：产品主页与 GPA 网页（`assets/{css,js,images}`、`data/`、`docs/`、`tools/`）
- `docs/`：文档；`docs/README.md` 为索引

## 本地构建（无开发者账号）

没有开发者账号也能在本机运行（脚本默认 ad-hoc 签名，不能公证 / 对外分发）：

```bash
make app-bundle     # → dist/JLU Gate.app（菜单栏常驻，macOS 26，Liquid Glass）
open "dist/JLU Gate.app"

make app-compat     # → dist/JLU Gate (Compat).app（macOS 14，普通材质）
open "dist/JLU Gate (Compat).app"
```

### 两个包的区别

| | 新版 `JLU Gate.app` | 兼容版 `JLU Gate (Compat).app` |
|---|---|---|
| 最低系统 | macOS 26 | macOS 14 (Sonoma) |
| 界面 | Liquid Glass | 普通材质 `.regularMaterial` |
| 源码 | `App/Sources/` | 同一份 `App/Sources/`，用 `-DJLUGATE_COMPAT` 编译 |
| XcodeGen | `App/project.yml` | `App/Compat/project.yml` |
| bundle id | `dev.jlugate.app` | `dev.jlugate.app`（相同，别同时安装） |

> `AppearanceCompat.swift` 用 `#if JLUGATE_COMPAT` 区分两套外观实现；兼容版没有 `glassEffect`，在 macOS 14/15 上不会因 missing selector 崩溃。二进制 minos 必须是 14.0（脚本打包前会用 `vtool` 检查）。

## 用 XcodeGen 生成 Xcode 工程（可选）

```bash
brew install xcodegen

cd App
xcodegen generate
open JLUGate.xcodeproj

cd Compat
xcodegen generate
open JLUGate.xcodeproj
```

新版和兼容版都引用仓库根目录的本地 Swift Package；兼容版通过 `SWIFT_ACTIVE_COMPILATION_CONDITIONS: JLUGATE_COMPAT` 选择兼容外观。两个目录各自生成自己的工程，互不覆盖。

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
make package          # dist/JLU Gate x.x.x.zip + .dmg（主包；DMG 环境不支持时只出 ZIP）
make package-compat   # dist/JLU Gate x.x.x (Compat).zip（兼容版，只出 ZIP）
```

脚本位于 `scripts/release/`，App 构建位于 `scripts/app/`。GitHub Release workflow（`.github/workflows/release.yml`）在推送 `v*` tag 时构建两份 zip 并挂到同一个 Release；版本号来自根目录 `VERSION`，tag 必须与之匹配。

## 签名与公证

当前脚本默认 ad-hoc 签名，不能代表正式分发。对外发布需要：

1. Apple Developer Program 的 **Developer ID Application** 证书（安装到钥匙串，确认 `security find-identity -v -p codesigning` 能看到）
2. Apple 公证凭据（`xcrun notarytool store-credentials <profile>`），对 App 进行签名（`--options runtime --timestamp`）、公证并 staple
3. 在 Release workflow 里配置对应的签名 / 公证 secrets；本地 app 构建脚本在收到相应 Developer ID 环境后可直接签名

> 没有 Developer ID 签名和公证的安装包，用户首次打开仍然会被 macOS 的 Gatekeeper 拦，见 [安装与首次打开](Install#首次打开遇到系统拦截怎么办)。网络 / 认证核心文件见 [连接路径冻结](Freeze-Policy)。

## 发布前检查清单

```bash
make ci
./scripts/quality/privacy-scan.sh
git status
```

- 修改了网络连接核心文件时先读 [连接路径冻结](Freeze-Policy)
- 用户可见文案在 `docs/UI-COPY.md` 和 `Sources/JLUGateCore/CopyTable-*.swift` 三语同步
- 发布说明写在 `docs/releases/vX.Y.Z.md`
