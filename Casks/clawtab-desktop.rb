# typed: false
# frozen_string_literal: true

cask "clawtab-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.5"
  sha256 arm:   "30a065236174ae3bcb300cafeb3bc1349822038ef1af18c7bd0f383f9e663155",
         intel: "9119b3945557cce0f54c635f70cea0d70ed6d70992610ad2eec56c7a7725636c"

  url "https://github.com/tonisives/clawtab/releases/download/v#{version}/clawtab_#{arch}.dmg"
  name "ClawTab Desktop"
  desc "Desktop workspace for coding agents"
  homepage "https://clawtab.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ClawTab.app"

  zap trash: [
    "~/Library/Application Support/com.tgs.clawtab",
    "~/Library/Preferences/com.tgs.clawtab.plist",
  ]
end
