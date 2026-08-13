# Windows Cleaner Tools

[![License](https://img.shields.io/badge/license-GPL%20v3-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20XP%2F7%2F8%2F10%2F11-0078D6.svg)](https://www.microsoft.com/windows)
[![Version](https://img.shields.io/badge/version-2.2.1-green.svg)](CHANGELOG.md)

> A collection of Windows temp-file and cache cleaners, shipped in both a command-line batch script and a graphical UI, balancing convenience with safety.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Quick Start](#quick-start)
  - [Option 1: Graphical UI (Recommended)](#option-1-graphical-ui-recommended)
  - [Option 2: Command-line Batch](#option-2-command-line-batch)
- [What Gets Cleaned](#what-gets-cleaned)
  - [Standard Cleanup (Safe)](#standard-cleanup-safe)
  - [Advanced Cleanup (Use with Care)](#advanced-cleanup-use-with-care)
  - [Third-party Software Caches](#third-party-software-caches)
- [GUI Cleanup Item Reference](#gui-cleanup-item-reference)
- [FAQ](#faq)
- [Troubleshooting](#troubleshooting)
- [Safety & Disclaimer](#safety--disclaimer)
- [License](#license)
- [Contributing](#contributing)

---

## Overview

This project cleans Windows temporary files, browser caches, redundant system directories, the Recycle Bin, and thumbnail caches.

- `Windows_Cleaner_Enhanced.bat`: Enhanced command-line script with admin self-check, Windows version detection, 6 cleanup phases, and optional third-party cache cleanup.
- `Windows_Cleaner_GUI.ps1` + `启动清理工具.bat`: A zero-dependency GUI built on PowerShell WinForms, with item selection, mid-run stop, and a clear split between "Standard" and "Advanced" cleanup.
- `legacy/Windows_Cleaner.bat.disabled`: The v1.0.0 legacy script. Because it performed dangerous operations (deleting system IME/cursor/help files, disabling services, etc.), its execution is disabled and it is kept for reference only.

## Features

- **Two forms**: command-line batch and graphical UI, choose as needed.
- **Admin self-check**: clear warning when not elevated; GUI supports one-click restart-as-admin.
- **6 cleanup phases**: temp files, system caches, browser caches, system junk, Recycle Bin, recent files & thumbnails.
- **Third-party caches**: optionally clean caches/logs of Thunder, QQ, Sogou Input, and more.
- **Safety guardrails**: v2.x removed every dangerous item from v1.0.0 (e.g. `rescache`, `Setup`, whole-drive `$Recycle.Bin` deletion).
- **Zero dependencies**: the GUI uses the built-in PowerShell 5.1 and .NET WinForms—no extra runtime required.

## Project Structure

```
Windows-Cleaner-Tools/
├── 启动清理工具.bat              # Launcher that starts the GUI with a hidden console
├── Windows_Cleaner_GUI.ps1       # GUI main program (PowerShell + WinForms)
├── Windows_Cleaner_Enhanced.bat  # Enhanced command-line cleaner (v2.2.0)
├── legacy/
│   └── Windows_Cleaner.bat.disabled # v1.0.0 legacy script (disabled, reference only)
├── LICENSE                       # GPL v3 license
├── README.md                     # Chinese documentation
├── README_EN.md                  # This document
├── CHANGELOG.md                  # Version history
└── OPENSPEC.md                   # Project spec (OpenSpec)
```

## Quick Start

### Option 1: Graphical UI (Recommended)

1. Double-click `启动清理工具.bat` to launch the GUI with a hidden console window.
2. Check the items you want to clean (Standard items are checked by default; Advanced items are not).
3. If you need to clean system-level files, click "以管理员重启" (Restart as Admin) to re-run elevated.
4. Click "开始清理" (Start Cleanup), review the items in the confirmation dialog, then confirm.
5. Click "停止" (Stop) at any time to abort. The log area shows live progress.

> You can also run it directly in PowerShell:
> ```powershell
> powershell -ExecutionPolicy Bypass -File .\Windows_Cleaner_GUI.ps1
> ```

### Option 2: Command-line Batch

1. **Right-click** `Windows_Cleaner_Enhanced.bat` and choose "Run as administrator".
2. The script checks admin rights, detects the Windows version, and shows a safety warning.
3. Type `Y` to confirm, then cleaning begins and a completion summary is shown.

```bat
:: Run directly as administrator
Windows_Cleaner_Enhanced.bat
```

## What Gets Cleaned

### Standard Cleanup (Safe)

These are rebuildable system/app caches; deleting them is low risk:

- User and system temp directories (`%TEMP%`, `%WINDIR%\Temp`)
- Prefetch cache
- Windows Update download cache (`SoftwareDistribution\Download`)
- Browser caches (Edge / Chrome / Firefox)
- Recent documents, thumbnail cache, and icon cache
- Recycle Bin (drives C:–L:)

### Advanced Cleanup (Use with Care)

Advanced GUI items originate from v1.0.0 logic and **may delete non-rebuildable data**; unchecked by default and require explicit confirmation:

- Browser cache/config (`INetCache`)
- Font cache (`FontCache`)
- Common software caches (Edge/Chrome/Teams, Firefox/Mozilla wildcard caches)

> Advanced items are usually recoverable (browsers rebuild caches) but may lose unsaved sessions or login state—use with care.

### Third-party Software Caches

The command-line script optionally cleans the following software caches at the final stage (after confirmation):

- Thunder / Thunder X (`Thunder Network`, `thunderx`)
- Sogou Input logs and dumps (`SogouInput`)
- QQ (`Tencent`)

These remove software caches and logs, which may affect some local state but not user data files.

## GUI Cleanup Item Reference

| Category | Item | Target Path | Risk |
|----------|------|-------------|------|
| Standard | Temp files | `%TEMP%` | Low |
| Standard | Windows temp dir | `%SystemRoot%\Temp` | Low |
| Standard | Prefetch | `%SystemRoot%\Prefetch` | Low |
| Standard | Recent documents | `%APPDATA%\Microsoft\Windows\Recent` | Low |
| Standard | Thumbnail cache | `%LOCALAPPDATA%\Microsoft\Windows\Explorer` | Low |
| Standard | Edge browser cache | `%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache` | Low |
| Standard | Chrome browser cache | `%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache` | Low |
| Standard | Firefox cache | `%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*\cache2` | Low |
| Standard | Firefox cache (cache) | `%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*\cache` | Low |
| Standard | Recycle Bin | `$Recycle.Bin` on each drive | Low |
| Advanced | Browser cache/config | `%LOCALAPPDATA%\Microsoft\Windows\INetCache` | High |
| Advanced | Font cache | `%SystemRoot%\ServiceProfiles\LocalService\AppData\Local\FontCache` | High |
| Advanced | Common software cache | `%LOCALAPPDATA%\Microsoft\Edge\User Data\*\Cache` etc. | High |
| Advanced | Firefox/Mozilla cache | `%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*\cache2` | High |

## FAQ

**Q1: The system became slower after cleanup?**
A: After the first restart, Windows rebuilds Prefetch and thumbnail caches; a brief slowdown is normal and recovers with use.

**Q2: Is an internet connection required?**
A: No. All cleaning happens locally with no network requests.

**Q3: What is the difference between GUI and command-line?**
A: The GUI offers finer selection and mid-run stop, and excludes v1.0.0's dangerous items by default. The command-line script covers more system directories and third-party caches but is less interactive.

**Q4: Will my personal documents or photos be deleted?**
A: No. The tool only cleans system/application temp and cache directories. Recycle Bin cleanup traverses and deletes only Recycle Bin contents.

**Q5: Can it run automatically on a schedule?**
A: Yes. You can add `Windows_Cleaner_Enhanced.bat` to Task Scheduler, preferably running as an admin account. Note the script has an interactive confirmation; silent automation would require parameter/script changes (not provided in the current version).

## Troubleshooting

| Symptom | Likely Cause | Solution |
|---------|--------------|----------|
| "Admin rights required" prompt | Not running elevated | Right-click "Run as administrator", or use GUI "Restart as Admin" |
| GUI doesn't start / errors | PowerShell execution policy | Use `启动清理工具.bat` or add `-ExecutionPolicy Bypass` |
| Some directories fail to delete | Files in use | Close the program holding them and retry; `[失败]` items in the log can be ignored |
| Browser asks to re-login after clean | Login-state cache cleared | Expected behavior; just sign in again |
| Garbled Chinese on old systems | Encoding issue | Run the batch under UTF-8 / system default encoding |

## Safety & Disclaimer

- This tool is released under the **GPL v3** open-source license; free to use, modify, and redistribute.
- Cleanup operations **permanently delete** target files, usually unrecoverable—back up important data first.
- Close all running programs before running for best results and to avoid file locks.
- `legacy/Windows_Cleaner.bat.disabled` contains dangerous operations and is disabled—**do not run it on production or others' machines**.
- Provided "as is"; the author is not responsible for any data loss or system issues.

## License

This project is published under the [GNU General Public License v3.0](LICENSE). You are free to use, modify, and distribute this software under the terms of that license.

## Contributing

Issues and Pull Requests are welcome. Please follow the repository's Git commit conventions and keep documentation in sync with code changes.

---

Version: v2.2.1 ｜ License: GPL v3 ｜ Supported OS: Windows XP / 7 / 8 / 10 / 11
