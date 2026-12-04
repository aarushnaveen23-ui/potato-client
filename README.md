# Potato Client Minecraft — Golden Edition

This repository contains the full Potato Client Minecraft Java launcher source.

## Full source code

The complete launcher engine is stored directly in **`launcher-source/`** (SvelteKit UI, Rust/Tauri backend, crates, tests, assets, configuration, and licences). It is no longer intended to be a submodule-only project.

The source is based on CubicLauncher v36.0.1 and retains its GPL-3.0 notices. The first source-vendoring workflow checks out the pinned upstream revision, copies every tracked project file into `launcher-source/`, removes the submodule pointer, and commits the full source tree back to this repository.

## Clone

```powershell
git clone https://github.com/aarushnaveen23-ui/potato-client.git
cd potato-client
```

## Build the Windows installer

Requirements:
- Bun 1.4.4 or compatible
- Rust stable with the MSVC toolchain
- Visual Studio Build Tools with **Desktop development with C++** and a Windows SDK

After `launcher-source/` appears in the repository, double-click `BUILD_WINDOWS.bat`.

The installer is produced under:

`launcher-source\src-tauri\target\release\bundle\nsis\`

Or run the following from the repository root:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\APPLY_POTATO_THEME.ps1
cd launcher-source
bun install --frozen-lockfile
bun run check
bun run build
bun run tauri build --bundles nsis
```

## Current status

- Full launcher source is being copied into this repository by GitHub Actions.
- The Potato Golden theme and Potato Client logo are included in the repository and applied to the launcher source during build.
- The GitHub Actions workflow checks the source, builds the frontend, and attempts a Windows NSIS installer.
- A successful source upload or frontend check does not by itself prove Microsoft sign-in, Minecraft entitlement, every game version, or every mod-loader flow. Those require testing on Windows with a valid Microsoft/Minecraft account.

## License and attribution

CubicLauncher source is licensed under GNU GPL-3.0. Keep its `LICENSE` file, copyright notices, and source attribution when modifying or redistributing it. The Potato theme and brand overlay are also provided under GPL-3.0-or-later. See `UPSTREAMS_AND_FEATURES.md`.
