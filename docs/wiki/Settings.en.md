🌐 [中文](Settings) · [English](Settings.en)

# ⚙️ Settings reference

Open from the main panel footer 「设置」 (or a prompt's 「去设置里打开」). Sections top to bottom:

![Settings page](images/03-settings.png)

## Basic help card

- On first use—or while network parameters are incomplete—「萌新指南 / 第一次用看这里」 stays at the top; after a successful setup it moves to the bottom and collapses.
- It keeps one line of basic guidance: use your JLU Pass account; wired and JLU.PC need the school-assigned static settings; JLU.WIFI does not.
- Two buttons: 「查看 Wiki 教程」 opens the full manual; 「打开自助平台去瞅瞅」 opens ip.jlu.edu.cn/pay.
- Detailed steps, the three password types, finding your MAC and arrears guidance now live in the Wiki. The self-service portal uses **campus-card number + 6-digit V-card PIN**; the app uses **JLU Pass**. Don't mix them.

## Interface language

- Follow System / Simplified Chinese / Traditional Chinese / English
- Applies immediately (the panel rebuilds)

## Launch at login

If disabled, this section shows steps and buttons to open System Settings → Login Items / Login Items & Extensions. Enable **JLU Gate** under **Open at Login**. Requires the app to live in `/Applications`.

## Account

- **JLU email prefix**: `@` prefix only
  - Undergrad: surname pinyin + given-name initials + 4 digits (major code + year), e.g. `zhangcyy2122`
  - Graduate/PhD: name pinyin + 2-digit enrollment year, e.g. `zhangcyy23`
  - Staff: full pinyin name
- **Password**: JLU Pass password; leave empty to keep the saved password
- Stored in Keychain (portable builds: a local 0600 file)
- To forget it: Advanced zone → 「忘掉已保存的密码」

## Link settings

- **Access mode**: Auto / Wired / JLU.PC / JLU.WIFI
  - Auto probes with one challenge packet; off-campus sends nothing
  - Wired and JLU.PC use Dr.Com with static parameters
  - JLU.WIFI uses web authentication and needs no static addresses
- **Channel implementation**:
  - BSD (default): raw socket, pins local port 61440 and binds to a specific NIC—closest to official client
  - NW: Network.framework; use if BSD is restricted
- Yellow warning reminds you that SSIDs must be exactly `JLU.PC` / `JLU.WIFI`

## Static network parameters

Only relevant for wired / JLU.PC. When JLU.WIFI is selected, a note says these are not needed.

- **IP / Subnet Mask / Gateway / DNS / Registered MAC**: copy from the school's assignment; never use DHCP values
- **DNS**: `10.10.10.10` works on campus; `223.5.5.5` can be used off-campus
- **Compatibility mode**: disables Liquid Glass effects for VMs / older GPUs; restart to apply
- **Force registered MAC in auth packets when the system uses Private/Random MAC**: changes only the auth packet's MAC field; the best fix is still turning off Private Wi-Fi Address

Buttons below:

| Button | Effect |
|---|---|
| 「读取系统当前值」 | Fill form from current system readings (DHCP values won't count as static) |
| 「重新检测一下」 | Refresh current network state / route |
| 「导入参数卡」 | Paste a previously generated config card text to restore network params (no password) |
| 「清空网络参数」 | Clear IP / mask / gateway / DNS / MAC |
| 「保存设置」 | Save and return to main panel |
| 「关闭」 | Close without saving |

## NIC selection

- Default is automatic matching by registered MAC
- Manual dropdown lets you choose a specific interface
- 「按登记的 MAC 自动帮你选一次」 re-matches automatically
- Shows **current / factory / registered** MAC side-by-side to help check random-MAC issues

## Link probing

- **Auto-connect on launch**: connect automatically at launch after credentials are saved
- **Auto-probe**: send one challenge packet to see if you're on the campus network; off = only normal 204 checks, no unsolicited auth packets
- **Web portal URL**: leave blank to auto-discover

## Route protection

- Shows the current route-guard status
- 「允许后台小助手添加 -ifscope 直连路由」 needs admin approval; in current builds without the embedded helper, the main panel provides a copyable command instead

## Software updates

Shows current version, check button, available versions and install / download-only choices.

## Power user zone

- **Server address / port**: school auth server; normally leave unchanged
- **Local port**: stays `61440`
- **Launch at login** toggle
- Buttons: save, load / reread readings, import config card, clear network params, forget saved password, reset all local settings (careful, confirm)

More: [Usage](Usage.en) · [FAQ](FAQ.en)
