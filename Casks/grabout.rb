cask "grabout" do
  version "1.0.0"
  sha256 "1689c17d285505a1f76d5d1ce8a073e2ba0c22b69f3e472800f3392d8a9775c0"

  url "https://byjames.app/downloads/GrabOut-#{version}-arm64.dmg"
  name "GrabOut"
  desc "Free native macOS capture, pinning, scrolling screenshot, and offline OCR"
  homepage "https://byjames.app/grabout/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "GrabOut.app"

  zap trash: [
    "~/Library/Application Support/GrabOut",
    "~/Library/Application Support/SnapOCR",
    "~/Library/Caches/app.byjames.grabout",
    "~/Library/Preferences/app.byjames.grabout.plist",
  ]
end
