# Potato Client Minecraft — Golden Edition

A public Potato-themed Minecraft Java launcher source workspace.

## Source layout

- `upstream/CubicLauncher` is a Git submodule pinned to **CubicLauncher v36.0.1** (commit `bc7acffa0bff03bf8f1d9a65fc13d60ec1cdb999`).
- `themes/potato-golden.json` contains the Potato Golden theme overlay.
- `assets/potato-client-mark.svg` is the original Potato Client mark used by the theme.
- `APPLY_POTATO_THEME.ps1` installs the theme overlay into the checked-out engine.
- `BUILD_WINDOWS.bat` applies the theme, verifies tools, and builds the Windows NSIS installer.
- `.github/workflows/build-windows.yml` runs a Windows installer build in GitHub Actions.

## Clone correctly

The launcher engine is a submodule. Use:

```powershell
git clone --recurse-submodules https://github.com/aarushnaveen23-ui/potato-client.git
cd potato-client
```

If you already cloned without submodules:

```powershell
git submodule update --init --recursive
```

## Build on Windows 10/11

Install:
1. [Bun](https://bun.sh/)
2. [Rust stable with the MSVC toolchain](https://rustup.rs/)
3. Visual Studio Build Tools with **Desktop development with C++** and a Windows SDK.

Then double-click `BUILD_WINDOWS.bat`, or run it from the repo root. The installer is produced by Tauri under:

`upstream\CubicLauncher\src-tauri\target\release\bundle\nsis\`

## Important status

- This repository currently links the GPL-licensed launcher engine as a pinned Git submodule; the full upstream source is browsable in that submodule and checked out when cloning recursively.
- The Potato Golden theme is an overlay, not a separate Minecraft game engine.
- A successful source checkout or static check does not prove Microsoft authentication, Minecraft ownership checks, every mod loader, or every game version. Test those features on Windows before relying on them.
- No prebuilt `.exe` is included in this repository yet.

## License and attribution

CubicLauncher is licensed under **GNU GPL-3.0**. Its source and notices remain in the linked upstream repository. See [CubicLauncher v36.0.1](https://github.com/CubicLauncherDevs/CubicLauncher/tree/v36.0.1) and [the GPL-3.0 license](https://www.gnu.org/licenses/gpl-3.0.en.html). The Potato theme overlay in this repository is provided under GPL-3.0-or-later.
