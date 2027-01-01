cask "everyfin" do
  version "0.15.0"
  sha256 "2ac03d2e4ddc25c86b7356521ef1b2cde881ada7f43cc43b763f9bb6216ce7d8"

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
