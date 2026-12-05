cask "slotload" do
  version "0.1.1"
  sha256 "b97429cb9c0a640fe0711c222d879538ce06c9c98f00e4c9fe04dc91ab7be9d1"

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
