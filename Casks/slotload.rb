cask "slotload" do
  version "0.1.0"
  sha256 "58fd82cbb2c73e30838fb9006e59a7a7a92357976ec451b686f75f920eb12db6"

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
