# typed: false
# frozen_string_literal: true

cask "ovim" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "ddbaa404a7b43cc5a2d6cfdcf9c731087315b9993cee1ff652e4b7f2de3b722f",
         intel: "a8c0f137aaa0ed5ee4cce2a98e02e9d9d90ad7bee42a812b2708220596408cd0"

  url "https://github.com/tonisives/ovim/releases/download/v#{version}/ovim_#{arch}.dmg"
  name "ovim"
  desc "System-wide Vim mode"
  homepage "https://github.com/tonisives/ovim"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ovim.app"

  zap trash: [
    "~/Library/Application Support/com.tonis.ovim",
    "~/Library/Preferences/com.tonis.ovim.plist",
  ]
end
