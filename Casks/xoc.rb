cask "xoc" do
  version "0.2.1"
  sha256 "de6da2e9216bfef1558d16e8aa7b7f8bd13b4754a5cbb36ad452b838e50d2fc5"

  url "https://github.com/lorpaves/xoc/releases/download/v#{version}/Xoc-#{version}.dmg"
  name "Xoc"
  desc "Developer documentation and WWDC video reader"
  homepage "https://github.com/lorpaves/xoc"

  livecheck do
    url "https://github.com/lorpaves/xoc/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Xoc.app"

  zap trash: [
    "~/Library/Application Support/DocCStore",
    "~/Library/Application Support/Xoc",
    "~/Library/Caches/com.lorpaves.xoc",
    "~/Library/Caches/DocCStore",
    "~/Library/HTTPStorages/com.lorpaves.xoc",
    "~/Library/Preferences/com.lorpaves.xoc.plist",
    "~/Library/Saved Application State/com.lorpaves.xoc.savedState",
  ]
end
