cask "everyfin" do
  version "0.16.0"
  sha256 "e29d5563a43b58547e688026982831f521e0f96c9a95fca17af0cac9685c0627"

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
