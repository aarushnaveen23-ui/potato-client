$ErrorActionPreference = "Stop"
$repoRoot = $PSScriptRoot
$source = Join-Path $repoRoot "upstream\CubicLauncher"
$destination = Join-Path $repoRoot "launcher-source"

if (Test-Path (Join-Path $destination "package.json")) {
  Write-Host "Full launcher source is already vendored; leaving it in place." -ForegroundColor Green
  exit 0
}
if (-not (Test-Path (Join-Path $source "package.json"))) {
  throw "Pinned CubicLauncher source submodule is missing. Check out the repository with submodules enabled."
}

New-Item -ItemType Directory -Force -Path $destination | Out-Null
Get-ChildItem -LiteralPath $source -Force | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
  Copy-Item -LiteralPath $_.FullName -Destination $destination -Recurse -Force
}

if (-not (Test-Path (Join-Path $destination "src-tauri\Cargo.toml"))) {
  throw "Source copy is incomplete: src-tauri/Cargo.toml was not found."
}
if (-not (Test-Path (Join-Path $destination "src\routes"))) {
  throw "Source copy is incomplete: Svelte routes were not found."
}

Write-Host "Vendored full launcher source into launcher-source/." -ForegroundColor Green
