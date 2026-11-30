# How to install Fuzzy Macro

## **WAIT**, before proceeding please note that this is not how to install the macro, please refer to the documentation below:
[https://www.fuzzymacro.com/docs](https://www.fuzzymacro.com/docs)

## macOS

Works on Intel Macs with macOS 10.12 or later, and Apple Silicon Macs (M1 and newer) with macOS 13 or later.

The installer downloads the newest [GitHub release](https://github.com/Fuzzy-Team/Fuzzy-Macro/releases/latest), installs Python and the libraries with that release's own `install_dependencies.command`, and adds a shortcut to your Desktop. Running it again reinstalls the macro and keeps your profiles, patterns and data. The old folder goes to the Trash.

| Script | What it does |
| --- | --- |
| `macos/install.command` | Fresh install, or reinstall of the latest release |
| `macos/migrate_from_existance.command` | Move an Existance Macro folder to the latest release, or reinstall over any Fuzzy Macro folder, keeping profiles, patterns and data |
| `macos/update_from_commit.command` | Update or roll back to a specific commit or tester ID, keeping profiles, patterns and data |

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/macos/install.command)"
```

## Windows (beta)

Run in PowerShell as Administrator. Windows support is only on `main` for now, so install the `main` channel:

```
& ([ScriptBlock]::Create((irm "https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/windows/install.ps1"))) main
```

| Script | What it does |
| --- | --- |
| `windows/install.ps1` | Fresh install, or reinstall. Keeps your profiles, patterns and data, and sends the old folder to the Recycle Bin |
| `windows/update_from_commit.ps1` | Update or roll back to a specific commit, keeping profiles, patterns and data |

## Channels

`macos/install.command`, `macos/migrate_from_existance.command` and `windows/install.ps1` take an optional channel:

| Channel | Version |
| --- | --- |
| `stable` (default) | The newest GitHub release marked Latest |
| `beta` | The newest release, including pre-releases |
| `main` | The latest commit on `main` |

On macOS, add the channel after the closing quote, for example `beta`:

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/macos/install.command)" _ beta
```

On Windows, add it after the command, as in the `main` example above.

## Older links

The scripts used to live at the top of this repo, and the Windows ones were called `installmacro.ps1` (stable) and `installmacrob.ps1` (main). Those old paths still work. Each one forwards to the script above.

Installer Source Code: https://github.com/Fuzzy-Team/macro-auto-install/

Macro Source Code: https://github.com/Fuzzy-Team/Fuzzy-Macro/tree/main
