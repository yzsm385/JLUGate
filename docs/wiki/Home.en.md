🌐 [中文](Home) · [English](Home.en)

<p align="center">
  <img src="images/app-icon.png" width="112" alt="JLU Gate app icon">
</p>

<h1 align="center">JLU Gate Wiki</h1>

> 📌 A macOS menu-bar tool for Jilin University's campus network · user manual and developer docs

The main panel only answers two questions: where am I now, and which button do I press next. These pages explain every button, every setting and every error message.

<p align="center">
  <a href="https://github.com/yzsm385/JLUGate/releases/latest"><b>📥 Download latest</b></a> ·
  <a href="Install.en"><b>📦 Install</b></a> ·
  <a href="Usage.en"><b>🚀 First connection</b></a> ·
  <a href="FAQ.en"><b>🩺 Troubleshooting</b></a>
</p>

![JLU Gate menu-bar panel](images/panel-zh-hans.png)

## Start here

1. [Install & first launch](Install.en) — pick the right package, move it to Applications, handle Gatekeeper and auto-update
2. [Usage guide](Usage.en) — from the setup wizard to every button on the main panel
3. [Settings reference](Settings.en) — account, link, static parameters, DNS, NIC, route protection, updates, advanced zone
4. [Campus links & My College](Campus-Links.en) — search sites, copy credentials, open college sites
5. [GPA / admission calculator](GPA.en) — opening the web calculator from the menu bar and using it
6. [Health Check · Details · Diagnostics](Health-Check.en) — inspect network, egress IP, proxy/DNS, export diagnostics
7. [FAQ & troubleshooting](FAQ.en) — error messages and next steps
8. [Screenshots](Screenshots.en) — all interface screenshots with descriptions

## Feature map

| Feature | Where | Details |
|---|---|---|
| Wired / JLU.PC / JLU.WIFI access | Main panel 「冲鸭！登录！」 | [Usage](Usage.en#first-connection) · [Features](Features.en#three-network-access) |
| Account setup wizard | 「重新设置一下…」 | [Usage](Usage.en#first-connection) |
| Keepalive, reconnect, sleep/wake | Automatic; shown on status card | [Features](Features.en#three-network-access) |
| NIC & static parameters | Settings → Link / Static parameters | [Settings](Settings.en#static-network-parameters) |
| Campus links & My College | Footer 「宝藏站点」 | [Campus Links](Campus-Links.en) |
| Health Check | Footer 「体检」 | [Health Check](Health-Check.en) |
| Network Details | Footer 「详情」 | [Health Check](Health-Check.en#network-details) |
| Diagnostics export | Footer 「诊断」 | [Health Check](Health-Check.en) |
| GPA / admission calculator | 「GPA / 推免测算」card | [GPA guide](GPA.en) |
| Auto update | Bottom update bar | [Install](Install.en#auto-update) |
| Launch at login | Settings → Launch at login | [Settings](Settings.en#launch-at-login) |

## Developer docs

| Page | Contents |
|---|---|
| [Quick Start](Quick-Start.en) | `make` commands, tests, read-only `jlugate-probe` |
| [Build & Run](Build.en) | Single app (macOS 14+), XcodeGen, packaging, release |
| [Freeze Policy](Freeze-Policy.en) | Frozen connection files and how to change them safely |
| [Real-Device Test](Real-Device-Test.en) | Verifying login and keepalive on a real campus Mac |
| [Privacy & Security](Privacy.en) | Sanitized fixtures, credentials, privacy scan, release |
| [Contributing](Contributing.en) | Colleges, sites, probes, copy, issue template |

## Links

- [Source repository](https://github.com/yzsm385/JLUGate)
- [Issues](https://github.com/yzsm385/JLUGate/issues) — read [FAQ](FAQ.en) first; sanitize logs before posting
- [Releases](https://github.com/yzsm385/JLUGate/releases)
- [In-repo docs index](https://github.com/yzsm385/JLUGate/blob/main/docs/README.md)

> ⚠️ Never post plaintext passwords, full student IDs, real MAC addresses or raw packet captures. Diagnostics exports are redacted automatically, but double-check before sharing.
