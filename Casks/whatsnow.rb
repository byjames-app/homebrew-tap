cask "whatsnow" do
  version "1.0.0"
  sha256 "23cf8768c29d9014ca56bbf40c123340cca568dbe09ad0447620aa6133055ee4"

  url "https://byjames.app/downloads/WhatsNow-#{version}-arm64.dmg"
  name "What's Now"
  desc "Native macOS notch command center for CLI agents, builds, and local dev servers"
  homepage "https://byjames.app/whatsnow/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "WhatsNow.app"

  zap trash: [
    "~/Library/Application Support/WhatsNow",
    "~/Library/Caches/app.byjames.whatsnow",
    "~/Library/Preferences/app.byjames.whatsnow.plist",
  ]
end
