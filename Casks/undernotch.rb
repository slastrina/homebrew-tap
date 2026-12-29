cask "undernotch" do
  version "1.0.1"
  sha256 "0456449a69416427e917a568027706fda3b27e385331f9615da76f3958c29875"

  url "https://github.com/slastrina/undernotch/releases/download/v#{version}/Undernotch_#{version}_universal.dmg"
  name "Undernotch"
  desc "Reach and hide the menu bar icons behind a MacBook's notch"
  homepage "https://github.com/slastrina/undernotch"

  depends_on macos: :golden_gate

  app "Undernotch.app"

  uninstall quit: "com.iokig.undernotch"

  zap trash: "~/Library/Preferences/com.iokig.undernotch.plist"
end
