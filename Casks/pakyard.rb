cask "pakyard" do
  version "0.4.24"
  sha256 "b880db0564521534056816f303afc901e4fee8971a560bf7f579620fb2fa4c07"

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
