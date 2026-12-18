cask "flickpill" do
  version "0.9.5"
  sha256 "9592fff3a58a18a76f34c32081787cd0fdaee70b47b70c1e1bed9771cb4036a9"

  url "https://github.com/yeelone/FlickPill/releases/download/#{version}/FlickPill-#{version}.dmg"
  name "FlickPill"
  desc "Floating window switcher with window wall, shortcuts, and clipboard history"
  homepage "https://flickpill.infyniclick.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "FlickPill.app"

  zap trash: [
    "~/Library/Application Support/FlickPill",
    "~/Library/Caches/com.infyniclick.flickpill",
    "~/Library/HTTPStorages/com.infyniclick.flickpill",
    "~/Library/Logs/FlickPill",
    "~/Library/Preferences/com.infyniclick.flickpill.plist",
  ]
end
