🌐 [中文](Contributing) · [English](Contributing.en)

# 🤝 Contributing

JLU Gate was written by one person from their own JLU pain points—coverage is incomplete. No Swift required to help.

## What you can add

- **College directory / student-ID recognition** — [CollegeDirectory.swift](https://github.com/yzsm385/JLUGate/blob/main/Sources/JLUGateCore/CollegeDirectory.swift). If your college is missing or your ID isn't recognized, open an Issue with **college name + official domain + ID/email-prefix format (if known)**. Graduate/PhD email prefixes contain no college code (name + 2 digits).
- **Campus site directory** — [JLUSiteDirectory.swift](https://github.com/yzsm385/JLUGate/blob/main/Sources/JLUGateCore/JLUSiteDirectory.swift). Suggest a site with **name + URL + public/intranet/VPN + one-line purpose**.
- **Health-check probes** — [ReachabilityService.swift](https://github.com/yzsm385/JLUGate/blob/main/Sources/JLUGateNet/ReachabilityService.swift).
- **Real-device tests** on other Macs / campuses; **copy feedback**; **Wiki docs**.

## Bug report checklist

- macOS version, Apple Silicon or Intel
- JLU Gate version (Settings → Software Update)
- Access mode: wired / JLU.PC / JLU.WIFI / auto
- Exact message or screenshot
- Redacted diagnostic report from 诊断 → 「导出诊断报告文件…」 or 「把诊断内容复制到剪贴板」
- Whether a proxy/VPN is on, and its mode (rule / global / TUN)

> ⚠️ **Never post**: plaintext passwords, full student IDs, real MAC addresses, raw untouched packet captures. Diagnostics are auto-redacted, but review them yourself.

## Issue / Project fields

Maintainers classify issues in GitHub Project with: **Type** (Bug / Feature / Docs / Other), **Priority** (P0–P3), **Module** (Account & login / Campus connection / Health Check / Campus sites / GPA web / Packaging & release / Docs), **Platform** (macOS app / Web / GitHub / Other), **Status** (Todo / In Progress / Done). Reporters don't need to set these.

## Local checks before submitting

```bash
make test
make ci
./scripts/quality/privacy-scan.sh   # must print ✅ clean
./scripts/hooks/install-hooks.sh   # once per clone
```

Read [Freeze Policy](Freeze-Policy.en) before touching connection code. Build instructions: [Build & Run](Build.en). Doc index: [docs/README.md](https://github.com/yzsm385/JLUGate/blob/main/docs/README.md).

## Docs & screenshots

- Rich design HTML is kept as HTML: [docs/design/JLUDrCOMSwiftPlan.html](https://github.com/yzsm385/JLUGate/blob/main/docs/design/JLUDrCOMSwiftPlan.html)
- Plain-text docs use Markdown
- Use sanitized data only: synthetic accounts, documentation IPs, placeholder MACs
