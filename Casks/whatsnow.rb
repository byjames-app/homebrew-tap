cask "whatsnow" do
  version "1.0.0"
  sha256 "2970e2afaa7221fa9aa2c093a40d5ca458ac479285631dbfbb3299c233f35cc1"

  url "https://byjames.app/downloads/WhatsNow-#{version}-arm64.dmg"
  name "What's Now"
  desc "Notch command center for CLI agents, builds, and local dev servers"
  homepage "https://byjames.app/whatsnow/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "WhatsNow.app"

  zap trash: [
    "~/Library/Application Support/WhatsNow",
    "~/Library/Caches/app.byjames.whatsnow",
    "~/Library/Preferences/app.byjames.whatsnow.plist",
  ]
end
