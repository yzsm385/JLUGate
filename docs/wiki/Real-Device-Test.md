🌐 [中文](Home) · [English](Real-Device-Test.en)

# 🧪 真机验证

> 这只能在那台插着校园网线的 Mac 上做。开发机（环境 A）只做编译、单测、模拟网关；这份流程假设你坐在地**那台有校园网的有线 Mac**（环境 B）前。

## 0. 准备

```bash
# 在开发机上打包 universal 二进制，拷到真机
make release-probe
# 产物：dist/jlugate-probe
lipo -info dist/jlugate-probe
```

真机只需要这个二进制 + 终端，不需要装 Xcode。

## 1. 只读诊断（3 秒，不影响上网）

```bash
./jlugate-probe --interfaces
./jlugate-probe --route-check
```

要确认四件事：

| 看什么 | 期望 | 不对的话 |
|---|---|---|
| 有线口 MAC | 与学校平台登记一致 | 换卡 / 换口后要重新登记 |
| `ConfigMethod` | `Manual` | 是 DHCP 必须先改手动，否则认证必失败 |
| 路由出口 | 物理口（`en7` 之类） | 是 `utunN` → 代理接管了校园网段 |
| 默认网关 | 档案里那个 | 不一致说明网络参数抄错 |

补充命令：

```bash
sudo lsof -nP -iUDP:61440     # 谁占着认证端口
arp -an | grep 10.100.61.3    # 网关 ARP 在不在
scutil --dns | grep nameserver | head -5
```

## 2. 判链路（发 1 个 challenge，不认证）

```bash
./jlugate-probe --detect
```

## 3. 登录 + 保活

```bash
./jlugate-probe --login \
    --account <账号> --password <密码> --mac <登记MAC> --seconds 60
```

## 判定标准

**能登录、能撑 10 分钟不掉线** ✅。

把终端输出和 `tcpdump -i en7 -n "udp port 61440"` 的抓包贴回来。完整排障步骤见 [docs/runbook.md](https://github.com/yzsm385/JLUGate/blob/main/docs/runbook.md)。

> ⚠️ 贴日志和抓包前**先脱敏**——别贴明文密码、别贴完整学号 / 真实 IP / 真实 MAC。规则见 [隐私与安全](Privacy)。

更多：[构建与运行](Build) · [连接路径冻结](Freeze-Policy) · [快速开始](Quick-Start)
