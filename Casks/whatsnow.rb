cask "whatsnow" do
  version "1.0.0"
  sha256 "7a4038c25912c91afdd2bac7f8652b3b33ef657728f9651426c4151af472b188"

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
