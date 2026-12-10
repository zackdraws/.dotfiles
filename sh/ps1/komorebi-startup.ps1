param(
    [switch]$Install,
    [switch]$Uninstall,
    [switch]$NoBar,
    [switch]$WithBar,
    [switch]$NoWhkd,
    [switch]$Restart
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$DotfilesRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$ConfigRoot = Join-Path $DotfilesRoot ".config"
$KomorebiConfigHome = Join-Path $ConfigRoot "komorebi"
$KomorebiConfig = Join-Path $KomorebiConfigHome "komorebi.json"
$WhkdConfig = Join-Path $ConfigRoot "whkdrc"
$KomorebiBin = Join-Path $env:ProgramFiles "komorebi\bin"
$Komorebic = Join-Path $KomorebiBin "komorebic.exe"
$ShortcutName = "komorebi-dotfiles.lnk"
$StartBar = $WithBar -and -not $NoBar

function Get-StartupShortcutPath {
    $startup = [Environment]::GetFolderPath("Startup")
    if ([string]::IsNullOrWhiteSpace($startup)) {
        throw "Could not find the current user's Startup folder."
    }

    Join-Path $startup $ShortcutName
}

function Get-WindowsPowerShellPath {
    $powershell = Get-Command powershell.exe -ErrorAction SilentlyContinue
    if ($powershell) {
        return $powershell.Source
    }

    Join-Path $PSHOME "powershell.exe"
}

if ($Uninstall) {
    $shortcutPath = Get-StartupShortcutPath
    if (Test-Path $shortcutPath) {
        Remove-Item $shortcutPath
        Write-Host "Removed startup shortcut: $shortcutPath"
    } else {
        Write-Host "No startup shortcut found: $shortcutPath"
    }

    return
}

if ($Install) {
    $shortcutPath = Get-StartupShortcutPath
    $shell = New-Object -ComObject WScript.Shell
    $shortcut = $shell.CreateShortcut($shortcutPath)
    $shortcut.TargetPath = Get-WindowsPowerShellPath
    $shortcutArgs = @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$PSCommandPath`"")
    if ($StartBar) {
        $shortcutArgs += "-WithBar"
    } else {
        $shortcutArgs += "-NoBar"
    }
    if ($NoWhkd) {
        $shortcutArgs += "-NoWhkd"
    }
    $shortcut.Arguments = $shortcutArgs -join " "
    $shortcut.WorkingDirectory = $DotfilesRoot
    $shortcut.WindowStyle = 7
    $shortcut.Description = "Start komorebi with dotfiles config"
    $shortcut.Save()

    Write-Host "Installed startup shortcut: $shortcutPath"
    return
}

if (-not (Test-Path $Komorebic)) {
    throw "komorebic.exe was not found at $Komorebic"
}

if (-not (Test-Path $KomorebiConfig)) {
    throw "komorebi.json was not found at $KomorebiConfig"
}

if (-not $StartBar) {
    Get-Process komorebi-bar -ErrorAction SilentlyContinue | Stop-Process -Force
}

$env:KOMOREBI_CONFIG_HOME = $KomorebiConfigHome
$env:WHKD_CONFIG_HOME = $ConfigRoot
$env:Path = "$KomorebiBin;$env:Path"

# v0.1.41 can pass the quoted --config value through to komorebi.exe as a
# literal argument. KOMOREBI_CONFIG_HOME is already set above and is the
# version-stable way to select this repository's komorebi.json.
$startArgs = @("start")

if ($Restart) {
    # `komorebic stop` uses the same IPC socket that can be unavailable when a
    # stale/elevated instance is present. Stop accessible processes directly so
    # a restart actually loads this configuration.
    Get-Process komorebi, komorebi-bar, whkd -ErrorAction SilentlyContinue |
        Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 500

    $remaining = Get-Process komorebi -ErrorAction SilentlyContinue
    if ($remaining) {
        throw "komorebi is still running. Close it (or run this script from an elevated PowerShell if it was started elevated), then retry with -Restart."
    }
}

if ($StartBar) {
    $bar = Join-Path $KomorebiBin "komorebi-bar.exe"
    if (Test-Path $bar) {
        $startArgs += "--bar"
    } else {
        Write-Warning "komorebi-bar.exe was not found, so the bar will not be started."
    }
}

$Whkd = $null
if (-not $NoWhkd) {
    $whkdCommand = Get-Command whkd.exe -ErrorAction SilentlyContinue
    if ($whkdCommand) {
        $Whkd = $whkdCommand.Source
    } else {
        $whkdCandidates = @(
            (Join-Path $env:ProgramFiles "whkd\bin\whkd.exe"),
            (Join-Path $KomorebiBin "whkd.exe")
        )

        foreach ($whkdCandidate in $whkdCandidates) {
            if (Test-Path $whkdCandidate) {
                $Whkd = $whkdCandidate
                break
            }
        }
    }

    if (-not $Whkd) {
        Write-Warning "whkd.exe was not found on PATH, so komorebi hotkeys will not be started."
    } elseif (-not (Test-Path $WhkdConfig)) {
        Write-Warning "whkdrc was not found at $WhkdConfig, so komorebi hotkeys will not be started."
        $Whkd = $null
    }
}

& $Komorebic @startArgs

if ($Whkd) {
    # CIM process inspection can be denied on managed Windows installs, which
    # previously caused duplicate whkd instances. A running whkd is sufficient
    # outside an explicit restart; -Restart has already stopped it above.
    $hasDesiredWhkd = Get-Process whkd -ErrorAction SilentlyContinue | Select-Object -First 1

    if (-not $hasDesiredWhkd) {
        Start-Process $Whkd -ArgumentList @("--config", $WhkdConfig) -WindowStyle Hidden
    }
}
