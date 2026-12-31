cask "photodeck" do
  version "2.6.0"
  sha256 "978b9352aebc97e08eaf7c991d3c049c80ff87216a5cd9222db54e43142bc523"

  url "https://github.com/JamesYuuu/PhotoDeck-Release/releases/download/v#{version}/PhotoDeck.dmg"
  name "PhotoDeck"
  desc "Native photo viewer"
  homepage "https://github.com/JamesYuuu/PhotoDeck-Release"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "PhotoDeck.app"

  zap trash: [
    "~/Library/Caches/com.jamesyu.PhotoDeck/Thumbnails-v1",
    "~/Library/Caches/PhotoDeck/Thumbnails-v1",
    "~/Library/Preferences/com.jamesyu.PhotoDeck.plist",
    "~/Library/Saved Application State/com.jamesyu.PhotoDeck.savedState",
  ]
end
