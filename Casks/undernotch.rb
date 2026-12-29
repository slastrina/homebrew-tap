cask "undernotch" do
  version "1.2.0"
  sha256 "813e828952175d66b33cfef0894676dbddc93e4951e4117387b74fbdf80006fd"

  url "https://github.com/slastrina/undernotch/releases/download/v#{version}/Undernotch_#{version}_universal.dmg"
  name "Undernotch"
  desc "Reach and hide the menu bar icons behind a MacBook's notch"
  homepage "https://github.com/slastrina/undernotch"

  depends_on macos: :golden_gate

  app "Undernotch.app"

  uninstall quit: "com.iokig.undernotch"

  zap trash: "~/Library/Preferences/com.iokig.undernotch.plist"
end
