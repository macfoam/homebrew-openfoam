cask "gpusimplefoam" do
  version "0.14.2"
  sha256 "93cd6c78cc66023344c2b646ae9d08af7c56c4bc8028ada8d314efcfca4ee7e2"

  url "https://github.com/macfoam/gpuSimpleFoam/releases/download/v#{version}/gpuSimpleFoam-mac.zip"
  name "gpuSimpleFoam"
  desc "Steady and transient flow solvers for OpenFOAM 14 that run on the GPU"
  homepage "https://github.com/macfoam/gpuSimpleFoam"

  depends_on arch: :arm64
  depends_on cask: "macfoam/openfoam/openfoam@14"
  depends_on macos: :sequoia

  binary "bin/gpuPimpleFoam"
  binary "bin/gpuSimpleFoam"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{staged_path}}"]
  end

  # No zap: ~/OpenFOAM holds the user's own cases and solvers

  caveats <<~EOS
    Run it in a case folder, in place of foamRun:
      openfoam14 gpuSimpleFoam   # steady
      openfoam14 gpuPimpleFoam   # transient
  EOS
end
