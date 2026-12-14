cask "flickpill" do
  version "0.9.2"
  sha256 "4f55b2055ec07f0d62d3e57eea61c183078a99e9457f81b4d7fe742de257de51"

  url "https://github.com/yeelone/FlickPill/releases/download/#{version}/FlickPill-#{version}.dmg",
      verified: "github.com/yeelone/FlickPill/"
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
