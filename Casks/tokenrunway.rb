cask "tokenrunway" do
  version "0.6.0"
  sha256 "ceff95e861bc4a190e9abb4a9574e0e71290e887995e5a5549191c28362336e9"

  url "https://github.com/slastrina/tokenrunway/releases/download/v#{version}/Tokenrunway_#{version}_universal.dmg"
  name "Tokenrunway"
  desc "See every AI subscription's allowance, resets and spend from the menu bar"
  homepage "https://github.com/slastrina/tokenrunway"

  depends_on :macos

  app "Tokenrunway.app"
  binary "#{appdir}/Tokenrunway.app/Contents/MacOS/tokenrunway"
  # Short names; not "tr", which is the Unix tool.
  binary "#{appdir}/Tokenrunway.app/Contents/MacOS/tokenrunway", target: "runway"
  binary "#{appdir}/Tokenrunway.app/Contents/MacOS/tokenrunway", target: "trw"

  uninstall quit: "io.github.slastrina.tokenrunway"

  zap trash: [
    "~/Library/Application Support/io.github.slastrina.tokenrunway",
    "~/Library/Caches/io.github.slastrina.tokenrunway",
    "~/Library/LaunchAgents/Tokenrunway.plist",
    "~/Library/WebKit/io.github.slastrina.tokenrunway",
  ]
end
