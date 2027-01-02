cask "everyfin" do
  version "0.17.0"
  sha256 "a9a94bb4a589b0576e3dc88ff11269ae5f645b7b51c89e0a21dddc3a5b282594"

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
