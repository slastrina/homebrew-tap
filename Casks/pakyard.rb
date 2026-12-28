cask "pakyard" do
  version "0.5.2"
  sha256 "6511440f31e852fbe1c4df5634c653cad3c7e3f6c68d94f4cc390df50c0cbbb3"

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
