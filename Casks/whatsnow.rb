cask "whatsnow" do
  version "1.0.0"
  sha256 "48fa7c7708b204a2ec6d6bfa307cf19fda06937d811bc60777f7394116d92b8f"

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
