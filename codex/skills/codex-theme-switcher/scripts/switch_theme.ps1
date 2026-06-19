param(
  [Parameter(Mandatory = $false)]
  [string]$Theme = "dimmed",

  [Parameter(Mandatory = $false)]
  [string]$ConfigPath = "C:\Users\Administrator\.codex\config.toml"
)

$ErrorActionPreference = "Stop"

$skillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$themesPath = Join-Path $skillRoot "references\themes.json"
$themes = Get-Content -LiteralPath $themesPath -Raw | ConvertFrom-Json

$aliases = @{
  "github-dimmed" = "dimmed"
  "github dark dimmed" = "dimmed"
  "soft dark" = "soft-dark"
  "solarized dark" = "solarized-dark"
  "solarized light" = "solarized-light"
  "warm light" = "warm-light"
  "warm" = "warm-light"
  "paper" = "warm-light"
  "default" = "original"
  "restore" = "original"
}

$key = $Theme.Trim().ToLowerInvariant()
if ($aliases.ContainsKey($Theme.Trim())) {
  $key = $aliases[$Theme.Trim()]
}

$preset = $themes.$key
if ($null -eq $preset) {
  $available = ($themes.PSObject.Properties.Name | Sort-Object) -join ", "
  throw "Unknown theme '$Theme'. Available themes: $available"
}

if (-not (Test-Path -LiteralPath $ConfigPath)) {
  throw "Config file not found: $ConfigPath"
}

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$backupPath = "$ConfigPath.bak-theme-$timestamp"
Copy-Item -LiteralPath $ConfigPath -Destination $backupPath -Force

$text = Get-Content -LiteralPath $ConfigPath -Raw

function Set-LineValue {
  param(
    [string]$Source,
    [string]$Key,
    [string]$Value
  )
  return [regex]::Replace($Source, "(?m)^$([regex]::Escape($Key))\s*=.*$", "$Key = $Value", 1)
}

function Replace-ThemeBlock {
  param(
    [string]$Source,
    [string]$Header,
    [object]$ThemeData
  )

  $block = @"
[$Header]
accent = "$($ThemeData.accent)"
contrast = $($ThemeData.contrast)
ink = "$($ThemeData.ink)"
opaqueWindows = true
surface = "$($ThemeData.surface)"
"@

  $pattern = "(?ms)^\[$([regex]::Escape($Header))\]\r?\n.*?(?=^\[desktop\.appearance(?:Light|Dark)ChromeTheme\.fonts\])"
  return [regex]::Replace($Source, $pattern, $block + [Environment]::NewLine + [Environment]::NewLine, 1)
}

function Replace-SemanticBlock {
  param(
    [string]$Source,
    [string]$Header,
    [object]$ThemeData
  )

  $block = @"
[$Header]
diffAdded = "$($ThemeData.diffAdded)"
diffRemoved = "$($ThemeData.diffRemoved)"
skill = "$($ThemeData.skill)"
"@

  $pattern = "(?ms)^\[$([regex]::Escape($Header))\]\r?\n.*?(?=^\[desktop\.appearance(?:Light|Dark)ChromeTheme\]|^\[windows\])"
  return [regex]::Replace($Source, $pattern, $block + [Environment]::NewLine + [Environment]::NewLine, 1)
}

$text = Set-LineValue -Source $text -Key "appearanceTheme" -Value "`"$($preset.appearanceTheme)`""
$text = Replace-ThemeBlock -Source $text -Header "desktop.appearanceLightChromeTheme" -ThemeData $preset.light
$text = Replace-SemanticBlock -Source $text -Header "desktop.appearanceLightChromeTheme.semanticColors" -ThemeData $preset.light
$text = Replace-ThemeBlock -Source $text -Header "desktop.appearanceDarkChromeTheme" -ThemeData $preset.dark
$text = Replace-SemanticBlock -Source $text -Header "desktop.appearanceDarkChromeTheme.semanticColors" -ThemeData $preset.dark

Set-Content -LiteralPath $ConfigPath -Value $text -NoNewline

$globalState = Join-Path (Split-Path -Parent $ConfigPath) ".codex-global-state.json"
if (Test-Path -LiteralPath $globalState) {
  try {
    (Get-Item -LiteralPath $globalState).LastWriteTime = Get-Date
  } catch {
    Write-Warning "Could not touch global state file: $($_.Exception.Message)"
  }
}

[PSCustomObject]@{
  theme = $key
  configPath = $ConfigPath
  backupPath = $backupPath
  restartMayBeNeeded = $true
} | ConvertTo-Json
