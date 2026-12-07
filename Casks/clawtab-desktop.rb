# typed: false
# frozen_string_literal: true

cask "clawtab-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.3"
  sha256 arm:   "d6189caf01d9c22c68c8db190e28e6c21c934107ea970333ecbede2e6fa7c2ee",
         intel: "a783297c1177c60c5746d58aebaf4b4af087462a6ed23814368f9c75b3d83473"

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
