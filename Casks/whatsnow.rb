cask "whatsnow" do
  version "1.0.0"
  sha256 "d6695233359da0dd0e60e95fe3c149d5ee63ece22125f9e5428b3eb8a323e538"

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
