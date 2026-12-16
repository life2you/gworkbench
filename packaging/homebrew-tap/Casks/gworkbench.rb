cask "gworkbench" do
  version "0.3.3"

  on_arm do
    sha256 "cb83c0ac8634ec3ffd5ff4528e66e0886531c3c2c76e8e17206d45733e9caf20"
    url "https://github.com/life2you/gworkbench/releases/download/v#{version}/GWorkbench-macos-arm64-v#{version}.zip"
  end

  on_intel do
    sha256 "b6c5c9e889136ef75d6e51d6915afb3a1692bc041bb4433b44b729aa2209085c"
    url "https://github.com/life2you/gworkbench/releases/download/v#{version}/GWorkbench-macos-x86_64-v#{version}.zip"
  end

  name "GWorkbench"
  desc "Native macOS desktop app for Git worktrees and GitLab merge workflows"
  homepage "https://github.com/life2you/gworkbench"

  depends_on macos: :sonoma

  app "GWorkbench.app"

  zap trash: [
    "~/.config/gworkbench",
  ]
end
