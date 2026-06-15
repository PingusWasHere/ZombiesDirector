$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$errors = [System.Collections.Generic.List[string]]::new()
$gscFiles = @(Get-ChildItem -LiteralPath (Join-Path $root "source\scripts") -Recurse -Filter "*.gsc" -File)

if ($gscFiles.Count -eq 0) {
    $errors.Add("No GSC files found.")
}

$forbiddenParts = @(
    @("TO", "DO"),
    @("FIX", "ME"),
    @("ST", "UB"),
    @("MO", "CK"),
    @("NOT_", "IMPLEMENTED"),
    @("your_", "path_here"),
    @("C:", "\", "Users", "\")
)
$forbidden = @($forbiddenParts | ForEach-Object { $_ -join "" })

foreach ($file in $gscFiles) {
    $text = Get-Content -Raw -LiteralPath $file.FullName
    $openBraces = ([regex]::Matches($text, "\{")).Count
    $closeBraces = ([regex]::Matches($text, "\}")).Count
    if ($openBraces -ne $closeBraces) {
        $errors.Add("$($file.FullName): unbalanced braces.")
    }

    foreach ($token in $forbidden) {
        if ($text.IndexOf($token, [StringComparison]::OrdinalIgnoreCase) -ge 0) {
            $errors.Add("$($file.FullName): forbidden marker $token.")
        }
    }
}

$requiredConfigKeys = @(
    "zd_enabled",
    "zd_force_enabled",
    "zd_debug",
    "zd_seed",
    "zd_difficulty",
    "zd_director_enabled",
    "zd_contracts_enabled",
    "zd_mutations_enabled",
    "zd_upgrades_enabled",
    "zd_vote_duration",
    "zd_language",
    "zd_safe_mode"
)
$configText = Get-ChildItem -LiteralPath (Join-Path $root "config") -Filter "*.cfg" -File |
    ForEach-Object { Get-Content -Raw -LiteralPath $_.FullName }
$configText = $configText -join "`n"
foreach ($key in $requiredConfigKeys) {
    if ($configText -notmatch "(?m)^\s*set\s+$([regex]::Escape($key))\s+") {
        $errors.Add("Missing configuration key: $key.")
    }
}

$englishPath = Join-Path $root "source\ui\localization\english.json"
$englishKeys = @()
if (-not (Test-Path -LiteralPath $englishPath)) {
    $errors.Add("The english.json localization catalog is required.")
}
else {
    $english = Get-Content -Raw -LiteralPath $englishPath | ConvertFrom-Json
    $englishKeys = @($english.PSObject.Properties.Name | Sort-Object)
    if ($englishKeys.Count -eq 0) {
        $errors.Add("The english.json localization catalog is empty.")
    }
}

$assetManifest = Join-Path $root "assets\ASSET_MANIFEST.md"
if (-not (Test-Path -LiteralPath $assetManifest) -or
    [string]::IsNullOrWhiteSpace((Get-Content -Raw -LiteralPath $assetManifest))) {
    $errors.Add("The asset manifest is missing or empty.")
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "GSC valid: $($gscFiles.Count) files"
Write-Host "Configuration valid: $($requiredConfigKeys.Count) required keys"
Write-Host "Localization valid: $($englishKeys.Count) keys"
Write-Host "Asset manifest valid"
Write-Host "Native static validation passed."
exit 0
