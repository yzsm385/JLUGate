🌐 [中文](Usage) · [English](Usage.en)

# 🚀 Usage guide

This walks through first connection and every button on the main panel.

## First connection

### Step 1: account and password

![Setup wizard: account & password](images/06-wizard.png)

If the main panel has no saved setup, click 「重新设置一下…」 to open the wizard.

1. **JLU email prefix**: the part before `@`, not the full address
   - Undergraduates: full surname pinyin + given-name initials + 4 digits (2-digit major code + 2-digit enrollment year), e.g. `zhangcyy2122`
   - Graduate students / PhD: name pinyin + 2-digit enrollment year, e.g. `zhangcyy23`
   - Staff: full pinyin name, e.g. `zhangshanwu`; duplicate names may have a numeric suffix—use your actual prefix
2. **Password**: your JLU Pass (Unified Identity Auth) password, the same one used for the academic system and WebVPN—not the campus-card number, the 6-digit V-card PIN, or the separate email password
3. The field gives a live hint; if it shows the orange question mark, follow the hint
4. Click 「下一步」 (Next)

Passwords are stored in macOS Keychain (portable builds use a local user-only file). The “password fingerprint” shown is not the plaintext.

### Step 2: choose access method

![Wizard step 2: choose access method](images/guide-wizard-link.png)

| Option | When to pick | Required parameters |
|---|---|---|
| Auto-detect (recommended) | You're unsure which network you're on | Sends a probe first; never sends auth packets off-campus |
| Wired | Dorm Ethernet / USB Ethernet adapter | Static IP, mask, gateway, DNS, registered MAC |
| JLU.PC | Connected to the JLU.PC Wi-Fi | Same static info; uses the Wi-Fi NIC MAC |
| JLU.WIFI | Connected to JLU.WIFI (web portal) | No static addresses; account + password only |

> ⚠️ Wi-Fi names must be exact: `JLU.PC` or `JLU.WIFI` (all caps, a dot in the middle). Never type credentials into lookalike hotspots.

### Step 3: network parameters (wired / JLU.PC only)

![Self-service guide card](images/guide-settings.png)

- `IP` / subnet mask / gateway / registered MAC fields auto-format segment by segment
- **Where to look**：Settings and the wizard include the 「不会填？去校园网自助平台查」 card—click 「打开 ip.jlu.edu.cn/pay」. Sign in with your campus-card number + 6-digit V-card PIN. Under 「查询信息」 find IP / gateway / DNS; under 「变更 MAC」 view or update the registered MAC.
- 「直接把系统当前读数填进去」 fills from the computer's current readings—**only when the adapter is manually configured**, never DHCP values
- 「把上次填的参数召唤出来」 restores saved values
- 「统统清空」 clears IP / mask / gateway / DNS / MAC
- DNS offers campus `10.10.10.10`, public `223.5.5.5`, or custom
- The adapter dropdown defaults to automatic MAC matching; you can choose a specific NIC
- Click 「完成」 (Done) or 「下一步」 (Next) to save

### Back on the main panel: press 「冲鸭！登录！」

The primary button runs authentication. When it succeeds, the status card switches to online and starts showing connection time.

## Every button on the main panel

![Main panel](images/panel-zh-hans.png)

| Button / state | When it appears | What it does |
|---|---|---|
| 「冲鸭！登录！」 | Not connected, account configured | Start authentication / reconnect |
| 「先撤啦（下线）」 | Online or connecting | Disconnect; press login again to return |
| 「再试一次」 | Auth failed, or online but internet unreachable | Retry without re-entering settings |
| 「填好账号密码…」 | An existing online session is observed, but no credentials saved | Open wizard to save credentials for auto-reconnect |
| 「重新输入密码」 | Server rejected the password | Open wizard to re-enter it |
| 「重新设置一下…」 | Not configured / need to change account, link or network params | Open setup wizard |
| 「重新把在线名额抢回来！」 | JLU.WIFI device limit reached | Re-login via web portal; kicks the oldest device |
| 「打开网页登录页」 | JLU.WIFI / web authentication needs manual action | Opens the portal in default browser; press 「我已完成登录啦」 when done |
| 「改用出厂自带 MAC …」 | Private/random MAC differs from registered MAC | Use the factory MAC in auth packets |
| 「打开自助平台（去改登记的 MAC）」 | MAC rejected or mismatched | Open ip.jlu.edu.cn/pay to update registered MAC |
| 「复制魔法命令」 / 「我跑完命令啦，重新检测！」 | Proxy/TUN hijacks the campus subnet | Copy an `-ifscope` direct-route command; run it in Terminal, then re-check |
| 「去设置里打开」 | Launch at login is off | Jump to the login-items guide in Settings |
| 「关闭系统登录弹窗」 | macOS captive portal popup is still around | Try closing that window |
| 「我已完成登录啦」/「算了，取消」/「重新打开登录页」 | During portal login | Mark login complete / cancel / reopen login page |

Other things on the panel:

- **Keepalive / reconnect**: after login a heartbeat is sent every ~10 seconds; drops trigger automatic retries with backoff
- **Off-campus**: auto mode sends no auth packets; a WebVPN card opens VPN, copies your account/password (password cleared after 60s)
- **Dorm reminders**: local-time reminders for power cutoff, 8 AM class and after-school—no action needed
- **Update row**: see [Install & first launch](Install.en#auto-update)
- **GPA card**: see [GPA guide](GPA.en)

## Footer: six buttons

| Footer button | Opens | Details |
|---|---|---|
| 诊断 | Diagnostic exports, config card, glossary | [Health Check](Health-Check.en) |
| 设置 | Account, link, static params, DNS, NIC, route guard, update, advanced | [Settings](Settings.en) |
| 宝藏站点 | Campus sites, My College, portal | [Campus Links](Campus-Links.en) |
| 详情 | Current IP, proxy mode, VPN/TUN, routes & DNS | [Health Check](Health-Check.en#network-details) |
| 体检 | Internet reachability, egress IP, WebRTC, DNS, captcha, speed | [Health Check](Health-Check.en#health-check) |
| 退出 | Quit the app completely | Launch again by clicking the menu-bar icon |

## JLU.WIFI web login flow

1. Select `JLU.WIFI` in the wizard or settings
2. Press the primary button. In most cases the app signs in silently through the portal API
3. If manual login is required, click 「打开网页登录页」 or follow the system portal window
4. Sign in with your JLU Pass credentials on the web page
5. Return to the app and click 「我已完成登录啦」；non-`jlu.edu.cn` URLs trigger a warning before opening
6. If the device limit is hit, click 「重新把在线名额抢回来！」 or log out on another device, wait 30 seconds and retry

## Menu-bar icon missing or on the left

The icon lives only in the menu bar. Hold `⌘` and drag it next to the clock; the panel will follow it. If the menu bar is full, remove other menu-bar icons or use a menu-bar manager.

More troubleshooting: [FAQ](FAQ.en).
