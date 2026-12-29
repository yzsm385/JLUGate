#!/usr/bin/env bash
# 发布分发包：只产出两种可安装格式，内容同一份 App
#   dist/JLU Gate <VERSION>.zip   APP 压缩包：仅含 JLU Gate.app，解压即用；应用内自动更新也下载它
#   dist/JLU Gate <VERSION>.dmg   DMG 安装盘：App + Applications 快捷方式 + 卸载工具 + 简短说明；适合首次安装
#
# 两者 bundle id 相同（dev.jlugate.app），不能同时安装；DMG 里的 App 与 ZIP 里的完全一致。
# 单一 App 支持 macOS 14+：26+ 用 Liquid Glass，14/15 自动用普通材质。
#
# 可选环境变量：
#   JLUGATE_SKIP_BUILD=1        不重新构建，直接用 dist/JLU Gate.app（供已签名版本打包）
#   JLUGATE_SKIP_DMG=1          只做 APP 压缩包（CI 无图形环境时也可做，但发布必须同时有 DMG）
set -euo pipefail
cd "$(dirname "$0")/../.."

VERSION="$(tr -d '[:space:]' < VERSION)"
test -n "$VERSION" || { echo "ERROR: 根目录 VERSION 文件为空" >&2; exit 1; }
APP="dist/JLU Gate.app"
ZIP="dist/JLU Gate ${VERSION}.zip"
DMG="dist/JLU Gate ${VERSION}.dmg"

if [ "${JLUGATE_SKIP_BUILD:-0}" != "1" ]; then
    echo "==> 构建 .app"
    ./scripts/app/make-app-bundle.sh >/dev/null
fi
test -d "$APP" || { echo "ERROR: 找不到 $APP" >&2; exit 1; }

echo "==> 打包 APP 压缩包（只含 .app）"
rm -f "$ZIP"
ditto -c -k --norsrc --keepParent "$APP" "$ZIP"
echo "OK -> $ZIP"

made=0
if [ "${JLUGATE_SKIP_DMG:-0}" != "1" ]; then
    STAGE_PARENT="$(mktemp -d)"
    STAGE_ROOT="$STAGE_PARENT/JLU Gate ${VERSION}"
    mkdir -p "$STAGE_ROOT"
    trap 'rm -rf "$STAGE_PARENT"' EXIT

    echo "==> 组装 DMG 安装目录"
    cp -R "$APP" "$STAGE_ROOT/"
    ln -sfn /Applications "$STAGE_ROOT/Applications"

    cat > "$STAGE_ROOT/Uninstall JLU Gate.command" <<'UNINSTALL'
#!/bin/bash
# 把 JLU Gate 从这台机器上彻底清掉：应用、配置、日志、钥匙串条目。
set -u
echo "即将卸载 JLU Gate，并删除以下内容："
echo "  · /Applications/JLU Gate.app"
echo "  · ~/Library/Application Support/JLUGate  （配置 / 凭据 / 门户缓存）"
echo "  · ~/Library/Logs/JLUGate                 （日志）"
echo "  · 钥匙串里 service 为 dev.jlugate.app 的密码条目"
echo
read -r -p "确认继续？[y/N] " answer
[[ "$answer" == "y" || "$answer" == "Y" ]] || { echo "已取消。"; exit 1; }

osascript -e 'tell application id "dev.jlugate.app" to quit' >/dev/null 2>&1 || true
pkill -f "JLU Gate.app/Contents/MacOS/JLUGate" 2>/dev/null || true
sleep 1

rm -rf "/Applications/JLU Gate.app" 2>/dev/null || true
rm -rf "$HOME/Library/Application Support/JLUGate"
rm -rf "$HOME/Library/Logs/JLUGate"

# 钥匙串条目（可能有多条，循环删）
while security delete-internet-password -s dev.jlugate.app >/dev/null 2>&1; do :; done || true

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# 从只读 DMG 里运行时删不掉自身，也不需要删；复制到本机后则顺手清掉自己。
if [ -w "$SCRIPT_DIR" ] && [[ "$SCRIPT_DIR" == "$HOME"* ]]; then
    rm -rf "$SCRIPT_DIR" 2>/dev/null || true
fi

echo
echo "已卸载。现在可以推出磁盘映像并删除下载的 DMG。"
echo "如果之前在「系统设置 → 通用 → 登录项」里登记过开机自启，那一项会在下次系统检查时自动消失；"
echo "也可以现在手动移除。"
UNINSTALL
    chmod +x "$STAGE_ROOT/Uninstall JLU Gate.command"

    cat > "$STAGE_ROOT/README.txt" <<README
JLU Gate ${VERSION}（macOS 14 及以上）

一、这个 DMG 和 APP 压缩包有什么区别
  · DMG（本文件）：首次安装用。打开后把 JLU Gate 拖进 Applications，
    里面还有卸载工具和这份说明。
  · APP 压缩包：只含 JLU Gate.app，解压即用；应用内自动更新下载的也是它。
  两者是同一个 App，bundle id 相同，装其中一个就行，不要同时安装。

二、安装
  把「JLU Gate.app」拖进旁边的 Applications 文件夹即可。
  新版 macOS 26+ 自动显示 Liquid Glass；macOS 14 / 15 自动使用普通材质。
  App 已经 Developer ID 签名并经过 Apple 公证时，首次打开不应再被系统拦截；
  若下载的旧版本仍提示「无法验证开发者」，请到「系统设置 → 隐私与安全性」点「仍要打开」。

三、基本使用（详细教程在 Wiki，不用在这里背）
  1. 菜单栏出现图标 → 点开 → 第一次进入设置向导；
  2. 账号 = 学校邮箱前缀，密码 = 统一身份认证密码（不是 6 位 V 卡密码）；
  3. 接入方式：有线 / JLU.PC / JLU.WIFI / 自动；
     JLU.WIFI 不用填静态地址；有线 / JLU.PC 的固定 IP、网关、登记 MAC 从校园网自助平台查。
  4. 回到主面板点「登录」。

  完整教程：https://github.com/yzsm385/JLUGate/wiki
  安装说明：https://github.com/yzsm385/JLUGate/wiki/Install
  常见问题：https://github.com/yzsm385/JLUGate/wiki/FAQ

四、卸载
  双击本目录的「Uninstall JLU Gate.command」。它会删 App、配置、日志与钥匙串条目。
  只把 App 拖进废纸篓不会清掉这些本机数据。

五、它在本机只写这些位置
  ~/Library/Application Support/JLUGate/   配置、凭据、门户页面缓存
  ~/Library/Logs/JLUGate/                  日志（2MB 滚动）
  钥匙串 service = dev.jlugate.app         密码
README

    echo "==> 打包 DMG"
    rm -f "$DMG"
    if hdiutil create -volname "JLU Gate ${VERSION}" -srcfolder "$STAGE_ROOT" -ov -format UDZO "$DMG" >/dev/null 2>&1 \
       && hdiutil verify "$DMG" >/dev/null 2>&1; then
        echo "OK -> $DMG"
        made=1
    else
        echo "ERROR: DMG 创建或校验失败" >&2
        rm -f "$DMG"
        exit 1
    fi
fi

if [ "$made" = "0" ]; then
    echo "  ⚠️ 已跳过 DMG（JLUGATE_SKIP_DMG=1）"
fi
ls -lh "$ZIP" ${DMG:+"$DMG"}
