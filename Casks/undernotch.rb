cask "undernotch" do
  version "1.0.0"
  sha256 "ef4ec553dc6041ccd28faad22894525b176b6119fb243abea8f1540910293938"

  url "https://github.com/slastrina/undernotch/releases/download/v#{version}/Undernotch_#{version}_universal.dmg"
  name "Undernotch"
  desc "Reach and hide the menu bar icons behind a MacBook's notch"
  homepage "https://github.com/slastrina/undernotch"

  depends_on macos: :golden_gate

  app "Undernotch.app"

  uninstall quit: "com.iokig.undernotch"

  zap trash: "~/Library/Preferences/com.iokig.undernotch.plist"
end
