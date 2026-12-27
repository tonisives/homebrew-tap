# typed: false
# frozen_string_literal: true

cask "clawtab" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.6"
  sha256 arm:   "e95cf6f993ba47a41f410df2029ba4ae0f89d3860a718ba506b3241ef6454a39",
         intel: "387a8b23101ceb7389a20aee93f95aaef5d3fece9976742e2db1dea2d0cec0b5"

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
