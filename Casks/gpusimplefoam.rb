cask "gpusimplefoam" do
  version "0.14.1"
  sha256 "9361548b22518f1312b2a5cfd8f1aefcbdae2011f2e243b5bc91ac67f7c75124"

  url "https://github.com/macfoam/gpuSimpleFoam/releases/download/v#{version}/gpuSimpleFoam-mac.zip"
  name "gpuSimpleFoam"
  desc "Steady flow solver for OpenFOAM 14 that runs on the GPU"
  homepage "https://github.com/macfoam/gpuSimpleFoam"

  depends_on arch: :arm64
  depends_on cask: "macfoam/openfoam/openfoam@14"
  depends_on macos: :sequoia

  binary "bin/gpuSimpleFoam"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{staged_path}}"]
  end

  # No zap: ~/OpenFOAM holds the user's own cases and solvers

  caveats <<~EOS
    Run it in a case folder, in place of foamRun:
      openfoam14 gpuSimpleFoam
  EOS
end
