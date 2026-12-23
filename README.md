<img src="https://raw.githubusercontent.com/macfoam/macfoam/main/images/logo.svg" width="120" alt="">

# macfoam Homebrew tap

[![Homebrew install test](https://img.shields.io/github/actions/workflow/status/macfoam/homebrew-openfoam/test.yml?branch=main&label=homebrew%20install)](https://github.com/macfoam/homebrew-openfoam/actions/workflows/test.yml)
[![Release](https://img.shields.io/github/v/release/macfoam/macfoam?include_prereleases&label=release)](https://github.com/macfoam/macfoam/releases)
[![Downloads](https://img.shields.io/github/downloads/macfoam/macfoam/total)](https://github.com/macfoam/macfoam/releases)

Installs [OpenFOAM 14](https://openfoam.org) from the OpenFOAM Foundation as a native macOS app. Built from [macfoam/macfoam](https://github.com/macfoam/macfoam), which is **experimental**: read its status and limitations first.

You need an Apple silicon Mac with macOS 15 Sequoia or later.

```sh
brew install macfoam/openfoam/openfoam@14
```

Open the **OpenFOAM-14** app or type `openfoam14` to start a session, or run a single command with `openfoam14 blockMesh`.

- Update: `brew update && brew upgrade --cask openfoam@14`
- Remove: `brew uninstall --cask openfoam@14`

## Homebrew messages

**"Not upgrading openfoam@14, the latest version is already installed"**: you are up to date, and there is nothing left to do.

**"The following taps are not trusted"**: Homebrew ignores third-party taps until you approve them. Installing with the full name above needs no extra step for this one. If the warning lists other taps, they are ones you added earlier, and it does not affect OpenFOAM. For each of them:

- Still in use: run the `brew trust` command that Homebrew prints, or its packages get no updates.
- No longer needed: uninstall its packages, then run `brew untap <user>/<tap>`.

## Other OpenFOAM versions

It installs next to [OpenFOAM.app](https://github.com/gerlero/openfoam-app), which provides the separate openfoam.com versions and the `openfoam` command. This tap follows the design of [its tap](https://github.com/gerlero/homebrew-openfoam).
