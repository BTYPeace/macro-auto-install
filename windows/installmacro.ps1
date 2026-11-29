Param()

# Windows installer for Fuzzy Macro
# Downloads latest release zip from GitHub, extracts to Downloads, and runs install_dependencies.bat

Write-Host "Fuzzy Macro Windows installer"

try {
    $AppDir = Join-Path -Path $env:USERPROFILE -ChildPath "Downloads\Fuzzy Macro"
    # An older install goes to the Recycle Bin. Your profiles, patterns and data carry over.
    $Keep = 'settings\profiles', 'src\data\user', 'src\data\models', 'settings\patterns'
    $Stash = Join-Path -Path $env:TEMP -ChildPath ("fuzzy_keep_" + [guid]::NewGuid().ToString('N'))
    if (Test-Path $AppDir) {
        Write-Host "Keeping your profiles, patterns and data from the existing install..."
        foreach ($rel in $Keep) {
            $src = Join-Path $AppDir $rel
            if (Test-Path -LiteralPath $src) {
                $dst = Join-Path $Stash $rel
                New-Item -ItemType Directory -Path (Split-Path $dst -Parent) -Force | Out-Null
                Move-Item -LiteralPath $src -Destination $dst
            }
        }
        Write-Host "Moving the old folder to the Recycle Bin..."
        Add-Type -AssemblyName Microsoft.VisualBasic
        [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory($AppDir, 'OnlyErrorDialogs', 'SendToRecycleBin')
    }
    New-Item -ItemType Directory -Path $AppDir | Out-Null

    Write-Host "Querying GitHub for latest release..."
    $release = Invoke-RestMethod -Uri 'https://api.github.com/repos/Fuzzy-Team/Fuzzy-Macro/releases/latest' -UseBasicParsing -ErrorAction SilentlyContinue
    if ($null -eq $release -or $release.tag_name -eq $null) {
        Write-Host "Falling back to tags API"
        $tags = Invoke-RestMethod -Uri 'https://api.github.com/repos/Fuzzy-Team/Fuzzy-Macro/tags?per_page=100' -UseBasicParsing
        if ($tags -and $tags[0].name) { $tag = $tags[0].name } else { $tag = 'main' }
        $zipUrl = "https://github.com/Fuzzy-Team/Fuzzy-Macro/archive/refs/tags/$tag.zip"
    } else {
        $zipUrl = $release.zipball_url
        $tag = $release.tag_name
    }

    Write-Host "Downloading $zipUrl"
    $tmpZip = Join-Path -Path $env:TEMP -ChildPath "fuzzy_macro.zip"
    Invoke-WebRequest -Uri $zipUrl -OutFile $tmpZip -UseBasicParsing

    Write-Host "Extracting to $AppDir"
    Expand-Archive -LiteralPath $tmpZip -DestinationPath $AppDir -Force
    Remove-Item $tmpZip -Force

    # Move inner folder contents up if necessary
    $inner = Get-ChildItem -LiteralPath $AppDir -Directory | Where-Object { $_.Name -like 'Fuzzy-Macro*' } | Select-Object -First 1
    if ($inner) {
        Get-ChildItem -LiteralPath $inner.FullName | ForEach-Object {
            Move-Item -LiteralPath $_.FullName -Destination $AppDir -Force
        }
        Remove-Item -Recurse -Force -LiteralPath $inner.FullName
    }

    # Put your profiles, patterns and data back. Patterns: keep yours and add the built-in ones you don't have yet.
    foreach ($rel in $Keep) {
        $kept = Join-Path $Stash $rel
        if (-not (Test-Path -LiteralPath $kept)) { continue }
        $target = Join-Path $AppDir $rel
        if ($rel -eq 'settings\patterns' -and (Test-Path -LiteralPath $target)) {
            & robocopy $target $kept /E /XC /XN /XO /NFL /NDL /NJH /NJS /NP | Out-Null
        }
        if (Test-Path -LiteralPath $target) { Remove-Item -Recurse -Force -LiteralPath $target }
        New-Item -ItemType Directory -Path (Split-Path $target -Parent) -Force | Out-Null
        Move-Item -LiteralPath $kept -Destination $target
    }
    if (Test-Path -LiteralPath $Stash) { Remove-Item -Recurse -Force -LiteralPath $Stash }

    # Run the bundled Windows dependency installer. It installs Python 3.9 if the PC doesn't have it.
    $installScript = Join-Path -Path $AppDir -ChildPath 'install_dependencies.bat'
    if (-not (Test-Path $installScript)) {
        throw "install_dependencies.bat is missing from this Fuzzy Macro download."
    }
    Write-Host "Running dependency installer: $installScript"
    Start-Process -FilePath $installScript -WorkingDirectory $AppDir -Verb runAs

    # Create Desktop shortcut to run_macro.bat
    $runMacro = Join-Path -Path $AppDir -ChildPath 'run_macro.bat'
    if (Test-Path $runMacro) {
        $desktopLnk = Join-Path -Path $env:USERPROFILE -ChildPath 'Desktop\Fuzzy Macro.lnk'
        $WshShell = New-Object -ComObject WScript.Shell
        $Shortcut = $WshShell.CreateShortcut($desktopLnk)
        $Shortcut.TargetPath = $runMacro
        $Shortcut.WorkingDirectory = $AppDir
        $Shortcut.WindowStyle = 1
        $Shortcut.Save()
        Write-Host "Created Desktop shortcut at $desktopLnk"
    } else {
        Write-Host "run_macro.bat not found; skipping shortcut creation."
    }
    # Remove macOS helper scripts that are not needed on Windows installs
    $cmd1 = Join-Path -Path $AppDir -ChildPath 'run_macro.command'
    $cmd2 = Join-Path -Path $AppDir -ChildPath 'install_dependencies.command'
    if (Test-Path $cmd1) { Remove-Item -LiteralPath $cmd1 -Force -ErrorAction SilentlyContinue }
    if (Test-Path $cmd2) { Remove-Item -LiteralPath $cmd2 -Force -ErrorAction SilentlyContinue }

    Write-Host "Installation complete. Open the Desktop shortcut or run run_macro.bat to launch the macro."
    exit 0
}
catch {
    Write-Error "Installer failed: $_"
    exit 1
}
