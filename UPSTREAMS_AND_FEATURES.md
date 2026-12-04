# Upstreams, features, and redistribution notes

## Launcher engine included

The launcher source is based on **CubicLauncher v36.0.1**:

- Upstream: https://github.com/CubicLauncherDevs/CubicLauncher
- Release: https://github.com/CubicLauncherDevs/CubicLauncher/releases/tag/v36.0.1
- Pinned commit: `bc7acffa0bff03bf8f1d9a65fc13d60ec1cdb999`
- License: GNU GPL-3.0-only

The full source files are vendored under `launcher-source/` by the repository's GitHub Actions workflow. The upstream license and notices are preserved there.

## Potato Client changes

- Potato Client Minecraft product name and Tauri application identifier.
- Gold/amber on charcoal theme.
- Potato Client SVG brand mark.
- Windows NSIS build helper and GitHub Actions build.

The chosen engine documents Microsoft and offline profiles, isolated instances, vanilla and major mod-loader support, mods/resource packs/shaders, modpack import, Java management, worlds and per-instance server lists. Actual availability depends on the pinned engine version and environment.

## Other launchers reviewed

Fast Client, Lunar Client, SKlauncher, Arctic Launcher and Dawn Launcher were considered for feature inspiration only. This repository does not include proprietary source code or artwork from them. The previously supplied Dawn archive did not contain a redistribution license, so none of its code or assets are copied here.

## License

The upstream launcher is GPL-3.0-only. Retain the original `LICENSE`, copyright notices, and attribution when modifying or redistributing its source.
