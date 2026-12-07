cask "slotload" do
  version "0.1.3"
  sha256 "212604c1961831f0736d023aa99d30f3ab19f7c66be75a84b6ba8f2897a32138"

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
