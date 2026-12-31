cask "grabout" do
  version "1.0.0"
  sha256 "4f6287df35cde22fddae5f995783e3e738f0d5b9bd38376067c634ba7d37da82"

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
