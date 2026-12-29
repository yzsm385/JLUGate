🌐 [中文](FAQ) · [English](FAQ.en)

# 🩺 FAQ & troubleshooting

## Install / launch

- **“Unidentified developer” on first launch**: the official 2.1.1 release is Developer ID signed and notarized by Apple and should open normally. If it is still blocked (older package or a network blocking notarization checks), open System Settings → Privacy & Security, scroll to the bottom, click “Open Anyway” and confirm with your password. See [Install](Install.en).
- **“Can't be used with this version of macOS”**: 2.1.1 ships one app supporting macOS 14+. There is no separate Compat build. Check that macOS is at least 14 and download the latest release; very old 1.0.0 Compat builds must be updated manually once.
- **Config/credentials lost after update**: unlikely; check you're in the same macOS user and that `~/Library/Application Support/JLUGate` wasn't cleared. Import a saved config card if you have one.

## Account and login

- **“Wrong password” / error 0x15**: use the JLU Pass password (not campus-card PIN or email password). Verify in a browser; if the password changed, click 「重新输入密码」 and save it again.
- **Graduate/PhD email prefix rejected**: update to the latest version. Graduate/PhD prefixes are name pinyin + 2-digit enrollment year, e.g. `zhangcyy23`; undergrads use 4 digits.
- **MAC mismatch**: check current/factory/registered MAC in Settings. Update the registered MAC at [ip.jlu.edu.cn/pay](https://ip.jlu.edu.cn/pay) → 「变更 MAC」; turn off “Private Wi-Fi Address” or enable 「用登记的 MAC 认证」. Use 「改用出厂自带 MAC …」 if offered.
- **DHCP / static parameters rejected**: wired and JLU.PC need a manually configured IP. Go to System Settings → Network → adapter → Details → set IPv4 manually. Don't copy DHCP addresses.
- **Insufficient balance / frozen account**: below −20 yuan disconnects. Top-ups are 20/40/100; if balance is −20, add 40. Frozen accounts need the university network center.

## Connection drops / can't connect

- **Kicked repeatedly: JLU.WIFI allows 3 devices**: the app will notice and retry; press 「重新把在线名额抢回来！」 or log out on another device and wait 30 seconds.
- **Port 61440 occupied**: quit the official Dr.Com client, and kill `DrClientNS` in Activity Monitor; check `sudo lsof -nP -iUDP:61440`.
- **Proxy/VPN breaks login**: set `10.0.0.0/8` to `DIRECT`, or turn off global/TUN while logging in. The main panel can copy an `-ifscope` route command; run it and re-check.
- **Online but external sites fail**: press 「再试一次」, then run Health Check to see whether the failure is DNS, TCP, or TLS. Check Details to confirm auth traffic exits via the physical NIC rather than utun.
- **Auto mode says “not on campus network” / sends nothing**: expected off campus. Use the WebVPN card for campus-only sites.
- **JLU.WIFI asks for manual login**: click 「打开网页登录页」, log in with JLU Pass, then 「我已完成登录啦」. A system captive popup can be dismissed with the app's 「关闭系统登录弹窗」 button.

## Menu bar / updates / uninstall

- **Icon missing or on the left**: it's menu-bar only; hold `⌘` and drag next to the clock. Remove some menu-bar icons if full.
- **Launch at login didn't work**: app must be in `/Applications`; enable JLU Gate in System Settings → General → Login Items & Extensions → Open at Login; allow it if asked.
- **Update failed / no new version**: click 「再查一次呗」 or 「再试一次」; use 「先只下载不安装」 for a manual package; make sure GitHub is reachable.
- **Config left after uninstall**: use `Uninstall JLU Gate.command` from the downloaded DMG. The APP archive contains only the app, with no uninstaller. Dragging the app alone leaves Application Support, logs and Keychain entries.

## When reporting a bug

Include macOS version, chip, JLU Gate version, access mode (wired/JLU.PC/JLU.WIFI/auto), exact message or screenshot, the redacted diagnostic report, and proxy/VPN mode. Never post passwords, full student IDs, real MACs or raw captures. See [Contributing](Contributing.en).
