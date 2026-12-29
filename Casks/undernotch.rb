cask "undernotch" do
  version "1.1.1"
  sha256 "1234eefa16eb6f18d912266cb1aac5c05e823eeee056575a94a7af20fa1b7079"

  url "https://github.com/slastrina/undernotch/releases/download/v#{version}/Undernotch_#{version}_universal.dmg"
  name "Undernotch"
  desc "Reach and hide the menu bar icons behind a MacBook's notch"
  homepage "https://github.com/slastrina/undernotch"

  depends_on macos: :golden_gate

  app "Undernotch.app"

  uninstall quit: "com.iokig.undernotch"

  zap trash: "~/Library/Preferences/com.iokig.undernotch.plist"
end
