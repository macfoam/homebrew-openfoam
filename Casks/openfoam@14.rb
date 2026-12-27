cask "openfoam@14" do
  version "0.14.2"
  sha256 "f97790b786fce23da2004dcbcd39b5a4169b593fe596293a0ca3dd05e4c64a8d"

  url "https://github.com/macfoam/macfoam/releases/download/v#{version}/openfoam14-app.zip"
  name "OpenFOAM 14"
  desc "Computational fluid dynamics toolbox from the OpenFOAM Foundation"
  homepage "https://github.com/macfoam/macfoam"

  depends_on arch: :arm64
  depends_on formula: "open-mpi"
  depends_on macos: :sequoia

  app "OpenFOAM-14.app"
  binary "#{appdir}/OpenFOAM-14.app/Contents/Resources/openfoam", target: "openfoam14"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{appdir}}/OpenFOAM-14.app"]
  end

  uninstall script: {
    executable:   "#{appdir}/OpenFOAM-14.app/Contents/Resources/volume",
    args:         ["eject"],
    must_succeed: false,
  }

  # No zap: ~/OpenFOAM holds the user's own cases and solvers
end
