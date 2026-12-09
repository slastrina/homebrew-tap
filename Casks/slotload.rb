cask "slotload" do
  version "0.1.4"
  sha256 "c79840f99b2a56bd8c227f9fa57a979f79a089b9e6c7020abf2f372d334c650c"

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
