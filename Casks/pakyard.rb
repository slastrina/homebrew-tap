cask "pakyard" do
  version "0.5.4"
  sha256 "981b6b467dd74e3ca5cac8739442ec6100e0f191e0491c8338a0f06c4468d2d5"

  url "https://github.com/slastrina/pakyard/releases/download/v#{version}/Pakyard_#{version}_universal.dmg"
  name "Pakyard"
  desc "Keeps apps from GitHub releases and every package manager up to date"
  homepage "https://github.com/slastrina/pakyard"

  depends_on :macos

  app "Pakyard.app"

  uninstall quit: "com.iokig.pakyard"

  zap trash: [
    "~/Library/Application Support/com.iokig.pakyard",
    "~/Library/Caches/com.iokig.pakyard",
    "~/Library/WebKit/com.iokig.pakyard",
  ]
end
