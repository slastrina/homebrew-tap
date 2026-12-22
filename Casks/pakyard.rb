cask "pakyard" do
  version "0.4.18"
  sha256 "1a0df7594486218f29c0a54e5ad2d5ef719879dab9848d4a429a093350c00624"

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
