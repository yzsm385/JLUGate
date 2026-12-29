🌐 [中文](Install) · [English](Install.en)

# 📥 Install & first launch

## Pick the right package

| Your macOS | Download | Notes |
|---|---|---|
| macOS 26+ | `JLU-Gate-vX.Y.Z.zip` or `.dmg` | Main build with Liquid Glass |
| macOS 14 / 15 | `JLU-Gate-vX.Y.Z-Compat.zip` | Compat build with regular materials; same features |

[Latest release](https://github.com/yzsm385/JLUGate/releases/latest)

> Both builds share the same bundle id—**don't install both**.

![Setup wizard step 1: account and password](images/06-wizard.png)

## Three steps

1. Download the matching package from Releases and unzip it
2. Drag `JLU Gate.app` into Applications
3. Open the app and finish the setup wizard

Keeping the app in Applications is recommended: launch at login only works there, and portable copies are not registered for auto-start.

## If macOS blocks the first launch

Currently published packages are not notarized yet. If macOS says “unidentified developer”:

1. Open **System Settings → Privacy & Security**
2. Scroll to the bottom, find the blocked **JLU Gate** entry and click **Open Anyway**
3. Enter your login password
4. Open the app again

After allowing it once, macOS will not ask again for that version. Future releases will move to Developer ID signing and Apple notarization.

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

> Users on very old macOS 14/15 builds may need to install a newer Compat package manually once; after that the in-app updater works.

## Uninstall

1. Quit JLU Gate from the footer 「退出」
2. Double-click `Uninstall JLU Gate.command` from the downloaded package folder
3. Confirm with `y`

It removes the app, `~/Library/Application Support/JLUGate`, `~/Library/Logs/JLUGate` and the `dev.jlugate.app` Keychain item. Deleting just the app will not remove config or Keychain entries.

Next: [Usage: first connection](Usage.en#first-connection) · [Settings](Settings.en) · [FAQ](FAQ.en)
