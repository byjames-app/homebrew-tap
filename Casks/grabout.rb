cask "grabout" do
  version "1.0.0"
  sha256 "07ed181bae0b7174ba0341dc7453b359a6ed0aebeccb16138f727689e21df483"

  url "https://byjames.app/downloads/GrabOut-#{version}-arm64.dmg"
  name "GrabOut"
  desc "Free native macOS capture, pinning, scrolling screenshot, and offline OCR"
  homepage "https://byjames.app/grabout/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "GrabOut.app"

  zap trash: [
    "~/Library/Application Support/GrabOut",
    "~/Library/Application Support/SnapOCR",
    "~/Library/Caches/app.byjames.grabout",
    "~/Library/Preferences/app.byjames.grabout.plist",
  ]
end
