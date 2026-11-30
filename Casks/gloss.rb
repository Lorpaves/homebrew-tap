cask "gloss" do
  version "1.0.3"
  sha256 "2a684f80c25d65cf2cfc18f55f1c8f6fbb650234a76f5384bd8a043f0ef4ca94"

  url "https://github.com/lorpaves/gloss/releases/download/v#{version}/Gloss-#{version}.dmg"
  name "Gloss"
  desc "On-device selection translation in the menu bar"
  homepage "https://gloss.lorpaves.com/"

  livecheck do
    url "https://gloss.lorpaves.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Gloss.app"

  zap trash: [
    "~/Library/Application Support/Gloss",
    "~/Library/Caches/com.lorpaves.Gloss",
    "~/Library/HTTPStorages/com.lorpaves.Gloss",
    "~/Library/Preferences/com.lorpaves.Gloss.plist",
  ]
end
