$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
Remove-Item -Recurse -Force (Join-Path $root "build") -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force (Join-Path $root "compiled") -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force (Join-Path $root "parsed") -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force (Join-Path $root "release") -ErrorAction SilentlyContinue
Write-Host "Generated outputs removed."
