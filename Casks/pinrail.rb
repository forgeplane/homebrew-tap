cask "pinrail" do
  version "0.9.0"
  sha256 "7d477a12ec9c6a8e7b6245865f1ce0d058d323b0c7d1a0e6bd7b7c1666ae0865"

  url "https://github.com/forgeplane/pinrail/releases/download/v#{version}/pinrail-app-universal.dmg"
  name "Pinrail"
  desc "Desktop app for running coding agents and reviewing their work"
  homepage "https://pinrail.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pinrail.app"
  binary "#{appdir}/Pinrail.app/Contents/MacOS/pinrail-cli", target: "pinrail"

  uninstall quit: "dev.pinrail.desktop"

  zap trash: [
    "~/.local/bin/pinrail",
    "~/.local/share/pinrail",
    "~/Library/Application Support/dev.pinrail.desktop",
    "~/Library/Caches/dev.pinrail.desktop",
    "~/Library/Preferences/dev.pinrail.desktop.plist",
    "~/Library/WebKit/dev.pinrail.desktop",
  ]
end
