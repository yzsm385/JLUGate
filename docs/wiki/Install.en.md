🌐 [中文](Install) · [English](Install.en)

# 📥 Install & first launch

## Pick a download format

One app supports macOS 14+: Liquid Glass on 26+, regular materials on 14/15. Choose one of two formats:

| Format | File | Contents | Best for |
|---|---|---|---|
| **DMG** | `JLU-Gate-vX.Y.Z.dmg` | App, Applications shortcut, uninstaller, short README | First-time installation |
| **APP archive** | `JLU-Gate-vX.Y.Z.zip` | `JLU Gate.app` only | Direct use and in-app auto-update |

[Latest release](https://github.com/yzsm385/JLUGate/releases/latest)

> Both formats contain the same app and share the same bundle id—**install only one**.

![Setup wizard step 1: account and password](images/06-wizard.png)

## Three steps

1. Download the **DMG** (recommended for first install) or the APP archive from Releases
2. DMG: open it and drag `JLU Gate` into the Applications shortcut. APP archive: unzip and drag `JLU Gate.app` into Applications
3. Open the app and finish the setup wizard

Keeping the app in Applications is recommended: launch at login only works there, and portable copies are not registered for auto-start.

## If macOS blocks the first launch

The official 2.1.1 release is signed with a Developer ID and notarized by Apple, so it should open normally. If macOS still says “unidentified developer” or “not notarized” (for example, an older package or a network blocking notarization checks):

1. Open **System Settings → Privacy & Security**
2. Scroll to the bottom, find the blocked **JLU Gate** entry and click **Open Anyway**
3. Enter your login password
4. Open the app again

After allowing it once, macOS will not ask again for that version.

## Where is the icon?

- It lives in the menu bar—no Dock icon, no main window
- Click the JLU Gate icon to open the panel
- If it first appears near the left edge: hold `⌘` and drag it next to the clock; macOS remembers the position

## Launch at login

1. Make sure the app is in `/Applications` and has been launched once
2. Open Settings → Launch at login (or click the prompt on the main panel)
3. Open **System Settings → General → Login Items & Extensions** (called Login Items on macOS 14/15)
4. Turn on **JLU Gate** under **Open at Login**
5. Allow it if prompted

## Auto update

The update row at the bottom of the main panel:

| Text | Action |
|---|---|
| “New version … found” + 「立即更新」 | Download, verify, quit, replace and relaunch automatically |
| 「再查一次呗」 | Already up to date; check again if you want |
| 「再试一次」 | Retry after a failed check/download |
| 「先只下载不安装」 | Download only when automatic install fails; install manually afterward |

Version 2.1.0+ uses a 25s first-byte grace period, 12s sliding-window stall detection, resumable downloads and clearer errors.

> 2.1.1 ships a single macOS 14+ app. If you are on 2.1.0 or an older Compat build, install 2.1.1 manually once from this release's DMG / APP archive; the update bar will work again afterward.

## Uninstall

1. Quit JLU Gate from the footer 「退出」
2. Open the downloaded **DMG** and double-click `Uninstall JLU Gate.command` (the APP archive has no uninstaller)
3. Confirm with `y`

It removes the app, `~/Library/Application Support/JLUGate`, `~/Library/Logs/JLUGate` and the `dev.jlugate.app` Keychain item. Deleting just the app will not remove config or Keychain entries.

Next: [Usage: first connection](Usage.en#first-connection) · [Settings](Settings.en) · [FAQ](FAQ.en)
