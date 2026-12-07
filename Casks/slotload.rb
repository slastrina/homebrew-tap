cask "slotload" do
  version "0.1.2"
  sha256 "eed2fcd69e2c87403536a3264a6615445bb2b0c0204ce80f7cb069433525840b"

  url "https://github.com/slastrina/slotload/releases/download/v#{version}/Slotload_#{version}_universal.dmg"
  name "Slotload"
  desc "Animates the drives, cards and discs you plug in, with their labels"
  homepage "https://github.com/slastrina/slotload"

  depends_on :macos

  app "Slotload.app"

  uninstall quit: "io.github.slastrina.slotload"

  zap trash: [
    "~/Library/Application Support/io.github.slastrina.slotload",
    "~/Library/Caches/io.github.slastrina.slotload",
    "~/Library/WebKit/io.github.slastrina.slotload",
  ]
end
