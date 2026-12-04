param(
  [string]$RepositoryRoot = $PSScriptRoot
)

$ErrorActionPreference = "Stop"
$engine = Join-Path $RepositoryRoot "upstream\CubicLauncher"
$themeDir = Join-Path $engine "static\themes\potato-golden"
$sourceBackground = Join-Path $engine "static\themes\dark\dark.webp"
$sourceTheme = Join-Path $RepositoryRoot "themes\potato-golden.json"
$sourceLogo = Join-Path $RepositoryRoot "assets\potato-client-mark.svg"

if (-not (Test-Path (Join-Path $engine "package.json"))) {
  throw "CubicLauncher submodule is missing. Run: git submodule update --init --recursive"
}
if (-not (Test-Path $sourceTheme)) { throw "Missing theme file: $sourceTheme" }
if (-not (Test-Path $sourceLogo)) { throw "Missing Potato Client logo: $sourceLogo" }
if (-not (Test-Path $sourceBackground)) { throw "Upstream dark theme background was not found: $sourceBackground" }

New-Item -ItemType Directory -Force -Path $themeDir | Out-Null
Copy-Item -Force $sourceTheme (Join-Path $themeDir "potato-golden.json")
Copy-Item -Force $sourceBackground (Join-Path $themeDir "dark.webp")

$logoDir = Join-Path $engine "static\images"
New-Item -ItemType Directory -Force -Path $logoDir | Out-Null
Copy-Item -Force $sourceLogo (Join-Path $logoDir "potato-client-mark.svg")

Write-Host "Potato Golden theme installed into the CubicLauncher submodule." -ForegroundColor Green
Write-Host "Open the launcher theme selector and choose 'Potato Client Golden'."
