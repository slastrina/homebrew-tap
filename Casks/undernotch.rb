cask "undernotch" do
  version "1.1.0"
  sha256 "842fec099bafca3c28bd90b378c468ee7edaa755550a0666585af0afaf40391f"

  url "https://github.com/slastrina/undernotch/releases/download/v#{version}/Undernotch_#{version}_universal.dmg"
  name "Undernotch"
  desc "Reach and hide the menu bar icons behind a MacBook's notch"
  homepage "https://github.com/slastrina/undernotch"

  depends_on macos: :golden_gate

  app "Undernotch.app"

  uninstall quit: "com.iokig.undernotch"

  zap trash: "~/Library/Preferences/com.iokig.undernotch.plist"
end
