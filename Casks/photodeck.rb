cask "photodeck" do
  version "2.5.0"
  sha256 "aa37c12480ce6574931f340d39f2cc6998d27bd16ee96b36f9750ddc683cb4d5"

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
