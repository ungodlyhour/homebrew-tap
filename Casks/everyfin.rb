cask "everyfin" do
  version "0.9.0"
  sha256 "1bacfe2641197f0c6bb31678dc771d04c0c0964497098ba23fc008fcd050dcb0"

  url "https://github.com/zackpollard/everyfin/releases/download/v#{version}/everyfin-#{version}.dmg",
      verified: "github.com/zackpollard/everyfin/"
  name "Everyfin"
  desc "Jellyfin client for films, series, live TV and music"
  homepage "https://everyfin.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Everyfin.app"

  zap trash: [
    "~/Library/Application Support/org.everyfin",
    "~/Library/Caches/org.everyfin",
    "~/Library/HTTPStorages/org.everyfin",
    "~/Library/Preferences/org.everyfin.plist",
    "~/Library/Saved Application State/org.everyfin.savedState",
  ]
end
