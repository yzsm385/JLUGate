🌐 [中文](Home) · [English](Quick-Start.en)

# 🔧 快速开始（开发 / 测试）

> 普通用户请直接看 [安装与首次打开](Install) 和 [使用教程](Usage)。这一页面向开发和排障。

## 环境

- macOS 26+ 构建主包（需要用 macOS 26 SDK 编译 SwiftUI 新 API）；部署目标为 macOS 14
- Xcode / Swift 6 工具链
- Python 3（GPA 工具与部分脚本）
- 可选：`xcodegen`（生成 Xcode 工程）、Node.js（GPA 学号校验）

## make 命令

```bash
make test             # 250 条单元测试：编码器黄金向量 / 状态机 / 通道 / 探针 / 选路 / 路由守卫
make core-test        # 只跑主 Core 测试
make self-test        # 对 127.0.0.1 的模拟网关跑 challenge → 登录 → 保活
make portal-self-test # 对 127.0.0.1 的模拟门户跑 302 → 登录页 → POST → 204
make ci               # test + self-test + portal-self-test + 隐私扫描 + 连接冻结检查
make dump-login       # 离线打印 342 字节登录包，人工核对偏移
```

其他常用：

```bash
make build            # swift build
make app-bundle       # → dist/JLU Gate.app（主包）
make app-compat       # → dist/JLU Gate (Compat).app（macOS 14 兼容版）
make package          # → dist/JLU Gate x.x.x.zip / .dmg（主包）
make package-compat   # → dist/JLU Gate x.x.x (Compat).zip
```

## 只读诊断 `jlugate-probe`

```bash
swift run jlugate-probe --interfaces    # 网卡 / MAC / IPv4
swift run jlugate-probe --route-check   # 10.100.61.3 出口是否被 TUN 接管、ConfigMethod 是否 Manual
swift run jlugate-probe --detect        # 判链路，只发 1 个 challenge 不认证（真机用）
swift run jlugate-probe --net-detail    # 网口 / 路由 / DNS / VPN 快照
swift run jlugate-probe --ping          # 网关 / 公网延迟（直连 vs 默认出口）
swift run jlugate-probe --speed         # 下载测速（直连 vs VPN）
```

这些只读命令不改系统状态。真机完整验证见 [真机验证](Real-Device-Test)。

## 仓库结构

```
App/                 macOS App 的唯一源码与 XcodeGen 配置
  Sources/           共享 App 源码（新版与兼容版同一份）
  Resources/         图标与资源
  project.yml        新版：macOS 26，Liquid Glass
  Compat/project.yml 兼容版：macOS 14，JLUGATE_COMPAT 条件
Sources/             JLUGateCore / JLUGateNet / jlugate-probe
Tests/               Swift Testing 单元测试
Tools/               模拟网关、模拟门户、研究工具
scripts/
  app/               App 构建、图标生成
  release/           分发包（ZIP / DMG）
  quality/           隐私扫描、连接冻结检查
  dev/               本地联调诊断
  hooks/             Git 钩子
gpa/                 产品主页 + GPA 网页工具（assets/docs/data/tools）
docs/                设计、开发、发布文档（索引见 docs/README.md）
Fixtures/            脱敏的协议夹具
```

## 提交前

```bash
./scripts/quality/privacy-scan.sh   # 必须输出 ✅ 干净
./scripts/hooks/install-hooks.sh    # 第一次克隆安装 pre-commit 钩子
```

隐私与发布见 [隐私与安全](Privacy)，连接冻结文件见 [连接路径冻结](Freeze-Policy)，构建与签名见 [构建与运行](Build)。
