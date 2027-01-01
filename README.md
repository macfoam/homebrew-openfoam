<div align="center">
<img src="https://raw.githubusercontent.com/macfoam/macfoam/main/images/logo.svg" width="120" alt="">

# macfoam Homebrew tap

**Native OpenFOAM from [openfoam.org](https://openfoam.org) for Apple silicon Macs.** See [macfoam](https://github.com/macfoam/macfoam) for what it is and how to use it.

[![Homebrew install test](https://img.shields.io/github/actions/workflow/status/macfoam/homebrew-openfoam/test.yml?branch=main&label=homebrew%20install)](https://github.com/macfoam/homebrew-openfoam/actions/workflows/test.yml)
[![Release](https://img.shields.io/github/v/release/macfoam/macfoam?include_prereleases&label=release)](https://github.com/macfoam/macfoam/releases)
[![Downloads](https://img.shields.io/github/downloads/macfoam/macfoam/total)](https://github.com/macfoam/macfoam/releases)
</div>

## Available casks

- `openfoam@14`: **OpenFOAM-14.app** (experimental), macOS 15 Sequoia or later

    ```sh
    brew install macfoam/openfoam/openfoam@14
    ```

- `gpusimplefoam`: **[gpuSimpleFoam](https://github.com/macfoam/gpuSimpleFoam)** (experimental), steady and transient flow solvers for OpenFOAM 14 that run on the Mac's GPU

    ```sh
    brew install macfoam/openfoam/openfoam@14 macfoam/openfoam/gpusimplefoam
    ```

## Questions

<details><summary><b>How do I update or uninstall it?</b></summary>

- Update: `brew update && brew upgrade --cask openfoam@14`
- Uninstall: `brew uninstall --cask openfoam@14`
</details>

<details><summary><b>Homebrew says "Not upgrading openfoam@14, the latest version is already installed"</b></summary>

You are up to date. There is nothing left to do.
</details>

<details><summary><b>Homebrew says "The following taps are not trusted"</b></summary>

Homebrew ignores third-party taps until you approve them. Installing with the full name above needs no extra step for this one. If the warning lists other taps, you added them earlier, and it does not affect OpenFOAM:

- Still in use: run the `brew trust` command that Homebrew prints, or its packages get no updates.
- No longer needed: uninstall its packages, then run `brew untap <user>/<tap>`.
</details>

<details><summary><b>Can I install it next to OpenFOAM.app?</b></summary>

Yes. [OpenFOAM.app](https://github.com/gerlero/openfoam-app) provides the separate openfoam.com versions and uses the command `openfoam`; this one uses `openfoam14`. This tap follows the design of [its tap](https://github.com/gerlero/homebrew-openfoam).
</details>
