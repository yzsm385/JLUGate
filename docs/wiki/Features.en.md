🌐 [中文](Features) · [English](Features.en)

# ⚙️ Features in depth

How the pieces work and why. Step-by-step button instructions live in [Usage](Usage.en), [Settings](Settings.en), etc.

## Three-network access

| Entry | Protocol | Static address / MAC |
|---|---|---|
| Wired | Dr.Com on UDP 61440 | School-assigned IP, mask, gateway, DNS, registered MAC |
| JLU.PC | Dr.Com on UDP 61440 (wireless) | Same static info; uses Wi-Fi NIC MAC |
| JLU.WIFI | Web portal login | No static address; DHCP |

- **Auto-detect**: sends one challenge to decide Dr.Com vs web portal; sends no auth packets if not on campus
- **10-second keepalive**
- **Exponential backoff reconnect**
- **Sleep/wake recovery and cable plug/unplug handling**
- **MAC-based NIC selection** or choose a NIC manually
- Guide: [Usage](Usage.en)

![Main panel](images/panel-zh-hans.png)

## Parameters & MAC

- Shows **current MAC / factory MAC / registered MAC** side by side; macOS Private Wi-Fi Address / randomized MAC can hide the real address
- Settings can use the registered MAC in auth packets without changing the NIC; turning off Private Wi-Fi Address in System Settings is safest
- System readings can fill static parameters, but **only when the adapter is manually configured**—DHCP values are never copied
- Config card export / import, no password
- See [Settings](Settings.en#static-network-parameters) and [FAQ](FAQ.en)

## Campus links

- 44 college sites, academic system, OA, email, WebVPN, self-service portal, library and more
- Tags: public / campus-only / VPN-needed; searchable; open in system browser, not embedded web view
- Copy account / password; password copied is cleared from clipboard after 60 seconds
- My College recognizes college from student ID or login prefix; one-click official site
- Campus portal opens only when you click—never auto-pops

![Campus links page](images/02-sites.png)

## Health Check

![Health Check results](images/04-inspect.png)

- **Reachability**: public websites + campus systems, attributed by DNS / TCP / TLS / HTTP layer
- **Egress IP**: Cloudflare / ipify / ifconfig.me cross-check with flags
- **Cloudflare location**: country and datacenter
- **WebRTC (STUN)**: self-implemented STUN probe
- **DNS leak**: compares system DNS vs public DNS egress; explains fake-IP
- **Captcha reachability**: reCAPTCHA / local mirrors / Turnstile / Cloudflare challenge
- **IP purity**: residential/ISP / datacenter / mobile / unknown
- **Bandwidth**: direct / default egress / local proxy tiers
- Details and result explanations: [Health Check](Health-Check.en#health-check)

## Proxy & routing

- Shows proxy mode (direct / rule split / global / TUN idle / unknown), VPN/TUN interfaces and default/auth egress
- Health Check measures auth-channel latency, Ping and speed; Details is display-only
- If campus subnet is hijacked, the main panel offers a copyable `-ifscope` route command; run it and re-check
- Best practice: set `10.0.0.0/8` to `DIRECT` in proxy rules
- See [Health Check](Health-Check.en#network-details) and [FAQ](FAQ.en)

![Network Details](images/05-detail.png)

## Interface & status

- Menu-bar resident, no Dock; plain-language copy tells you what's wrong and what to do next
- Dorm reminders (Beijing time), launch watchdog (after a crash: safe mode, no auto-connect, no password read), launch at login (needs System Settings approval)
- Hold `⌘` to drag the menu-bar icon; the panel follows it

## Update & uninstall

- Auto-check update at the bottom of the panel; one-click download, verify, replace, relaunch
- On failure: retry or download-only; uninstall script removes app, config, logs and Keychain item
- See [Install](Install.en)

## Security restraint

- Passwords in macOS Keychain (portable builds: local user-only file), used only locally
- JLU.WIFI prefers background HTTPS portal API; falls back to system browser; no DOM manipulation or auto-fill
- Diagnostics auto-redact accounts (`stu***`) and MAC prefixes; auto mode sends no auth packets off-campus
- Real credentials and captures never enter the public repo—see [Privacy](Privacy.en)

## GPA / admission calculator

- GPA card in the main panel opens the web calculator
- 48 colleges, 1030 plans for 2022–2026; tick courses and enter grades; live GPA and target estimates
- Up to class of 2025: banded scale; class of 2026+: continuous 0.1 GPA steps
- Guide: [GPA](GPA.en)
