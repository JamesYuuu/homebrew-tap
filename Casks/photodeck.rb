cask "photodeck" do
  version "2.3.3"
  sha256 "c9488f79b89353db4585d5b190fe9e81de895338085d578243e2e95618a5fa24"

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
