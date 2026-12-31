cask "everyfin" do
  version "0.14.0"
  sha256 "0556d498f17a7339b7111ad126b7d1b0cb479e2bfb2b8e2d4e502f727d26383d"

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
