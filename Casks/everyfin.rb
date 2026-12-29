cask "everyfin" do
  version "0.7.0"
  sha256 "6bad94a9706d4eb869ec165d2220eb99b3aa7ce3a6a45d1b88e89c9de3e10b26"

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
