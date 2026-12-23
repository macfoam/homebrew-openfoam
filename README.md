<img src="https://raw.githubusercontent.com/macfoam/macfoam/main/images/logo.svg" width="120" alt="">

# macfoam Homebrew tap

Installs [OpenFOAM 14](https://openfoam.org) from the OpenFOAM Foundation as a native macOS app. Built from [macfoam/macfoam](https://github.com/macfoam/macfoam), which is **experimental**: read its status and limitations first.

You need an Apple silicon Mac with macOS 15 Sequoia or later.

```sh
brew install macfoam/openfoam/openfoam@14
```

Start a session with `openfoam14`, or run a single command with `openfoam14 blockMesh`.

It installs next to [OpenFOAM.app](https://github.com/gerlero/openfoam-app), which provides the separate openfoam.com versions and the `openfoam` command. This tap follows the design of [its tap](https://github.com/gerlero/homebrew-openfoam).
