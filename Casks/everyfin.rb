cask "everyfin" do
  version "0.11.0"
  sha256 "3de7ab5194789bbb299f5ef9de873711b787f726a315f5fd46edad9491f39816"

  url "https://github.com/ungodlyhour/everyfin/releases/download/v#{version}/everyfin-#{version}.dmg",
      verified: "github.com/ungodlyhour/everyfin/"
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
