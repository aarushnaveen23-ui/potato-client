@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Potato Client Minecraft - Windows Build

set "ENGINE=%~dp0launcher-source"

echo ==========================================================
echo       POTATO CLIENT MINECRAFT - WINDOWS BUILD
echo ==========================================================
echo.

if not exist "%ENGINE%\package.json" (
  echo [ERROR] Full launcher source is not here yet.
  echo Open GitHub Actions and wait for "Vendor Full Launcher Source" to finish.
  echo Then download or clone the repository again.
  pause
  exit /b 1
)

where bun >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Bun is missing. Install it from https://bun.sh/ and reopen this window.
  pause
  exit /b 1
)
where cargo >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Rust/Cargo is missing. Install Rust stable with MSVC from https://rustup.rs/
  pause
  exit /b 1
)
where rustc >nul 2>nul
if errorlevel 1 (
  echo [ERROR] rustc is missing. Reopen the terminal after Rust installation.
  pause
  exit /b 1
)

echo [1/5] Applying Potato Client Golden theme...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0APPLY_POTATO_THEME.ps1"
if errorlevel 1 goto failed

pushd "%ENGINE%"
if errorlevel 1 goto failed

echo.
echo [2/5] Installing frontend dependencies...
call bun install --frozen-lockfile
if errorlevel 1 goto failed_engine

echo.
echo [3/5] Checking Svelte and TypeScript...
call bun run check
if errorlevel 1 goto failed_engine

echo.
echo [4/5] Building frontend...
call bun run build
if errorlevel 1 goto failed_engine

echo.
echo [5/5] Creating Windows NSIS installer...
call bun run tauri build --bundles nsis
if errorlevel 1 goto failed_engine

popd
echo.
echo BUILD SUCCESSFUL.
echo Installer folder:
echo %ENGINE%\src-tauri\target\release\bundle\nsis
pause
exit /b 0

:failed_engine
popd
:failed
echo.
echo BUILD FAILED. Copy the full error and share it for troubleshooting.
pause
exit /b 1
