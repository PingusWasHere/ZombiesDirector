param(
    [ValidateSet("Development", "Debug", "Release")]
    [string]$BuildType = "Development",
    [string]$GscToolPath = $env:GSC_TOOL_PATH,
    [switch]$Install,
    [string]$PlutoniumStorage = $env:PLUTONIUM_STORAGE
)

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$source = Join-Path $root "source\scripts\zm"
$entrySource = Join-Path $source "zdirector.gsc"
$generatedRoot = Join-Path $root "build\generated"
$generatedSourceDir = Join-Path $generatedRoot "scripts\zm"
$generatedEntry = Join-Path $generatedSourceDir "zdirector.gsc"
$compiled = Join-Path $root "compiled\t6"
$compiledEntry = Join-Path $compiled "zdirector.gsc"
$modFolderName = "zm_zdirector"
$releaseRoot = Join-Path $root "release\ZombiesDirector"
$modRoot = Join-Path $root "release\mods\$modFolderName"
$iwdRoot = Join-Path $root "build\iwd"

function Get-NativeSha256 {
    param([Parameter(Mandatory = $true)][string]$LiteralPath)

    $stream = [System.IO.File]::OpenRead($LiteralPath)
    try {
        $sha256 = [System.Security.Cryptography.SHA256]::Create()
        try {
            $bytes = $sha256.ComputeHash($stream)
            return ([System.BitConverter]::ToString($bytes)).Replace("-", "").ToLowerInvariant()
        }
        finally {
            $sha256.Dispose()
        }
    }
    finally {
        $stream.Dispose()
    }
}

if ([string]::IsNullOrWhiteSpace($GscToolPath)) {
    $localTool = Join-Path $root ".tools\gsc-tool\gsc-tool.exe"
    if (Test-Path -LiteralPath $localTool) {
        $GscToolPath = $localTool
    }
}

& (Join-Path $root "verify_project.ps1")
if ($LASTEXITCODE -ne 0) {
    throw "Project validation failed."
}

if ([string]::IsNullOrWhiteSpace($GscToolPath) -or
    -not (Test-Path -LiteralPath $GscToolPath)) {
    throw "GSC Tool was not found. Set GSC_TOOL_PATH."
}

Remove-Item -Recurse -Force (Join-Path $root "compiled") -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force $generatedRoot -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $generatedSourceDir | Out-Null

$generatedLines = [System.Collections.Generic.List[string]]::new()
$entryLines = Get-Content -LiteralPath $entrySource
foreach ($line in $entryLines) {
    if ($line -match '^\s*#include\s+scripts\\zm\\zdirector\\([^;]+);') {
        $moduleName = $Matches[1]
        $modulePath = Join-Path $source ("zdirector\" + $moduleName + ".gsc")
        if (-not (Test-Path -LiteralPath $modulePath)) {
            throw "Missing module source: $modulePath"
        }
        $generatedLines.Add("")
        $generatedLines.Add("// BEGIN MODULE " + $moduleName)
        foreach ($moduleLine in (Get-Content -LiteralPath $modulePath)) {
            $generatedLines.Add($moduleLine)
        }
        $generatedLines.Add("// END MODULE " + $moduleName)
    }
    else {
        $generatedLines.Add($line)
    }
}
$generatedLines | Set-Content -LiteralPath $generatedEntry -Encoding ASCII

& $GscToolPath -m comp -g t6 -s pc -w (Join-Path $root "source") $generatedEntry
if ($LASTEXITCODE -ne 0) {
    throw "GSC Tool compilation failed."
}

Remove-Item -Recurse -Force $releaseRoot -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force (Join-Path $root "release\mods\zdirector") -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force $modRoot -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force $iwdRoot -ErrorAction SilentlyContinue

$iwdScriptTarget = Join-Path $iwdRoot "scripts\zm"
New-Item -ItemType Directory -Force -Path $iwdScriptTarget | Out-Null

$mapScriptFolders = @(
    "zm_transit",
    "zm_highrise",
    "zm_prison",
    "zm_buried",
    "zm_tomb",
    "zm_nuked"
)
foreach ($mapScriptFolder in $mapScriptFolders) {
    $mapScriptTarget = Join-Path $iwdScriptTarget $mapScriptFolder
    New-Item -ItemType Directory -Force -Path $mapScriptTarget | Out-Null
    Copy-Item -Force $compiledEntry $mapScriptTarget
}

New-Item -ItemType Directory -Force -Path $modRoot | Out-Null
$modJson = [ordered]@{
    name = "^1Zombies ^3Director"
    author = "PingusWasHere"
    description = "Roguelite Zombies director with adaptive contracts and random challenges."
    version = "1.0.0"
}
$modJson |
    ConvertTo-Json -Depth 3 |
    Set-Content -LiteralPath (Join-Path $modRoot "mod.json") -Encoding ASCII

$iwdPath = Join-Path $modRoot "$modFolderName.iwd"
$temporaryIwdZip = Join-Path $modRoot "$modFolderName.zip"
Remove-Item -Force $iwdPath -ErrorAction SilentlyContinue
Remove-Item -Force $temporaryIwdZip -ErrorAction SilentlyContinue
Compress-Archive -Path (Join-Path $iwdRoot "*") -DestinationPath $temporaryIwdZip
Move-Item -Force -LiteralPath $temporaryIwdZip -Destination $iwdPath

New-Item -ItemType Directory -Force -Path $releaseRoot | Out-Null
Copy-Item -Force (Join-Path $root "install.bat") $releaseRoot
$runtimeTarget = Join-Path $releaseRoot "runtime"
New-Item -ItemType Directory -Force -Path $runtimeTarget | Out-Null
Copy-Item -Force $compiledEntry $runtimeTarget
Copy-Item -Recurse -Force $modRoot (Join-Path $releaseRoot $modFolderName)

$manifestFiles = Get-ChildItem -LiteralPath $releaseRoot -Recurse -File |
    Where-Object { $_.Name -ne "release_manifest.json" } |
    Sort-Object FullName |
    ForEach-Object {
        $relativePath = $_.FullName.Substring($releaseRoot.Length).TrimStart("\")
        [ordered]@{
            path = $relativePath.Replace("\", "/")
            sha256 = Get-NativeSha256 -LiteralPath $_.FullName
            size = $_.Length
        }
    }

$manifest = [ordered]@{
    project = "zdirector"
    version = "1.0.0"
    creator = "PingusWasHere"
    files = @($manifestFiles)
}

$manifest |
    ConvertTo-Json -Depth 5 |
    Set-Content -LiteralPath (Join-Path $releaseRoot "release_manifest.json") -Encoding UTF8
Write-Host "Manifest generated: $($manifestFiles.Count) files"

if ($Install) {
    if ([string]::IsNullOrWhiteSpace($PlutoniumStorage)) {
        $PlutoniumStorage = Join-Path $env:LOCALAPPDATA "Plutonium\storage\t6"
    }
    $resolvedStorage = [System.IO.Path]::GetFullPath($PlutoniumStorage)
    $modsTarget = Join-Path $resolvedStorage "mods\$modFolderName"
    New-Item -ItemType Directory -Force -Path (Split-Path $modsTarget) | Out-Null
    Remove-Item -Recurse -Force (Join-Path $resolvedStorage "mods\zdirector") -ErrorAction SilentlyContinue
    Remove-Item -Recurse -Force $modsTarget -ErrorAction SilentlyContinue
    Copy-Item -Recurse -Force $modRoot $modsTarget
    $rawScriptTarget = Join-Path $resolvedStorage "raw\scripts\zm"
    New-Item -ItemType Directory -Force -Path $rawScriptTarget | Out-Null
    Copy-Item -Force $compiledEntry $rawScriptTarget
    Write-Host "Installation complete: $resolvedStorage"
}

if ($BuildType -eq "Release") {
    Remove-Item -Recurse -Force $generatedRoot -ErrorAction SilentlyContinue
    Remove-Item -Recurse -Force $iwdRoot -ErrorAction SilentlyContinue
}

Write-Host "Build $BuildType complete: $releaseRoot"
Write-Host "Mods menu package complete: $modRoot"
