cask "xoc" do
  version "0.2.4"
  sha256 "cf68efde0b145657bf8b84d96f8923892a5901dcedaab25c8de0564569b8d834"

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
