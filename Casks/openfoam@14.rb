cask "openfoam@14" do
  version "0.14.0"
  sha256 "2e971712b46f1f4f2643149b422bd0d0559119bfae88caad9dadc61a5affc93b"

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
