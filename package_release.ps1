param([string]$OutputPath = "")

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
& (Join-Path $root "build.ps1") -BuildType Release

if ([string]::IsNullOrWhiteSpace($OutputPath)) {
    $OutputPath = Join-Path $root "release\ZombiesDirector-1.0.0.zip"
}

$packageRoot = Join-Path $root "release\package"
Remove-Item -Recurse -Force $packageRoot -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $packageRoot | Out-Null
Copy-Item -Force (Join-Path $root "install.bat") $packageRoot
Copy-Item -Recurse -Force (Join-Path $root "release\mods\zm_zdirector") (Join-Path $packageRoot "zm_zdirector")
Copy-Item -Recurse -Force (Join-Path $root "release\ZombiesDirector\runtime") (Join-Path $packageRoot "runtime")

Remove-Item -Force $OutputPath -ErrorAction SilentlyContinue
Compress-Archive -Path (Join-Path $packageRoot "*") -DestinationPath $OutputPath
Write-Host "Archive created: $OutputPath"
