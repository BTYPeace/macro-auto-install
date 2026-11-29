Install scripts for Windows. Run them in PowerShell (as Administrator).

Latest commit on `main` (the only version with Windows support so far):

```
& ([ScriptBlock]::Create((irm "https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/windows/installmacrob.ps1")))
```

Latest release (use this once a release includes Windows):

```
& ([ScriptBlock]::Create((irm "https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/windows/installmacro.ps1")))
```

Running either one again reinstalls the macro and keeps your profiles, patterns and data. The old folder goes to the Recycle Bin.
