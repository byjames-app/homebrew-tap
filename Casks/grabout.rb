cask "grabout" do
  version "1.0.0"
  sha256 "cc6c96b6303fea90fa9c871e2a6998e7f433a54d6c69f3db24d540d2b2f45fa1"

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
