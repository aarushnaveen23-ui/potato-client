param(
  [string]$RepositoryRoot = $PSScriptRoot
)

$ErrorActionPreference = "Stop"
$engine = Join-Path $RepositoryRoot "launcher-source"
$themeSource = Join-Path $RepositoryRoot "themes\potato-golden.json"
$logoSource = Join-Path $RepositoryRoot "assets\potato-client-mark.svg"

if (-not (Test-Path (Join-Path $engine "package.json"))) {
  throw "The full launcher source folder is missing. Wait for the GitHub source-vendoring workflow to complete."
}
if (-not (Test-Path $themeSource)) { throw "Missing Potato Golden theme file: $themeSource" }
if (-not (Test-Path $logoSource)) { throw "Missing Potato Client logo: $logoSource" }

$themeDir = Join-Path $engine "static\themes\dark"
$imagesDir = Join-Path $engine "static\images"
New-Item -ItemType Directory -Force -Path $themeDir | Out-Null
New-Item -ItemType Directory -Force -Path $imagesDir | Out-Null

$theme = Get-Content -LiteralPath $themeSource -Raw | ConvertFrom-Json
$theme.bg_image = "/themes/dark/dark.webp"
$theme.name = "Potato Client Golden"
$theme.author = "Potato Client"
$theme | ConvertTo-Json -Depth 50 | Set-Content -LiteralPath (Join-Path $themeDir "dark.json") -Encoding utf8
Copy-Item -LiteralPath $logoSource -Destination (Join-Path $imagesDir "potato-client-mark.svg") -Force

$managerPath = Join-Path $engine "src\lib\api\themeManager.ts"
if (Test-Path $managerPath) {
  $manager = Get-Content -LiteralPath $managerPath -Raw
  $manager = $manager -replace 'name:\s*"Dark"', 'name: "Potato Client Golden"'
  Set-Content -LiteralPath $managerPath -Value $manager -Encoding utf8
}

$configPath = Join-Path $engine "src-tauri\tauri.conf.json"
if (Test-Path $configPath) {
  $config = Get-Content -LiteralPath $configPath -Raw
  $config = $config -replace '"productName"\s*:\s*"[^"]+"', '"productName": "Potato Client Minecraft"'
  $config = $config -replace '"identifier"\s*:\s*"[^"]+"', '"identifier": "com.potatoclient.minecraft"'
  Set-Content -LiteralPath $configPath -Value $config -Encoding utf8
}

Write-Host "Potato Client Golden theme and logo applied." -ForegroundColor Green
