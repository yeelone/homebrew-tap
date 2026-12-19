cask "flickpill" do
  version "0.9.6"
  sha256 "7cd389e4bcde9ce56db838b1d2ca6a0bc6002728d35dbf6d5a49d904a83d1ec8"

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
