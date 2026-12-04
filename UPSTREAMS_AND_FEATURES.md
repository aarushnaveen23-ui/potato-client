# Upstreams, features, and redistribution notes

## Launcher engine

This repository uses **CubicLauncher v36.0.1**, pinned as a Git submodule at:

- Repository: https://github.com/CubicLauncherDevs/CubicLauncher
- Release: https://github.com/CubicLauncherDevs/CubicLauncher/releases/tag/v36.0.1
- Commit: `bc7acffa0bff03bf8f1d9a65fc13d60ec1cdb999`
- License: GNU GPL-3.0

The source is not copied into this repository as a second independent codebase; the exact upstream revision is linked at `upstream/CubicLauncher`. Clone with `--recurse-submodules` to check it out.

## Potato Client overlay

- Gold/amber on charcoal palette.
- Potato Client branded theme variables and focus/hover styling.
- Original Potato Client SVG mark.
- Windows build helper and GitHub Actions workflow.

## Other launchers reviewed

Fast Client, Lunar Client, SKlauncher, Arctic Launcher, and Dawn Launcher were considered only for feature inspiration. This repo does not copy proprietary code or artwork. The previously supplied Dawn archive did not include a redistribution license, so its code is deliberately not included in this public repository.

## Feature expectations

The selected CubicLauncher engine documents support for Microsoft and offline profiles, isolated instances, vanilla and major mod-loader installation, mods/resource packs/shaders, modpack import, Java management, worlds and server lists. Actual compatibility depends on the upstream version and local environment; this repository does not claim that every account, version, server, or mod flow has been tested here.
