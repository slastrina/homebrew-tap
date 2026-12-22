cask "pakyard" do
  version "0.4.17"
  sha256 "4c0131babfa477ea6debb4452b0d66353068c772da9473499a6993c9fe2aebff"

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
