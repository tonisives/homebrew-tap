# typed: false
# frozen_string_literal: true

cask "clawtab" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.5"
  sha256 arm:   "cb0bbee41f2c443d3ed19bbaf36d065cb1552e5c6a02f889260f6a77f4ee3395",
         intel: "9f5a15e20fae7504e7c7d0f1ea4743a88426bb0a80a331ede9c7b898b69315ba"

  url "https://github.com/tonisives/clawtab/releases/download/v#{version}/clawtab-macos-#{arch}.tar.gz"
  name "ClawTab"
  desc "Headless agent daemon and terminal tools"
  homepage "https://clawtab.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ClawTab Daemon.app"
  binary "#{appdir}/ClawTab Daemon.app/Contents/MacOS/ClawTab Daemon", target: "clawtab-daemon"
  binary "#{appdir}/ClawTab Daemon.app/Contents/MacOS/clawtab-hook"
  binary "cwt"
  zsh_completion "_cwt"

  zap trash: [
    "~/.config/clawtab",
    "~/Library/Application Support/com.tgs.clawtab",
    "~/Library/Preferences/com.tgs.clawtab.plist",
  ]
end
