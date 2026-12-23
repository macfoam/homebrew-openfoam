cask "openfoam@14" do
  version "0.14.1"
  sha256 "aa717c84f0ed8d08cee2df3964a6880d78eb2abc5a06a08999023d4e709fc7e5"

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
