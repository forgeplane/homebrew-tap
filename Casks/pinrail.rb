cask "pinrail" do
  version "0.7.0"
  sha256 "bc0e5daacb16e011c574ebd24e9f8f464d3013b71ac4a5512d1c2161e3b48730"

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
