cask "orchestratinator" do
  version "0.17.12"
  sha256 "87def229dc69dcc8416076e213591b45cdb7c1c60b1ba6dc744d78a1dd5d54f8"

  url "https://appideas-mcp-orchestratinator-release.sfo3.cdn.digitaloceanspaces.com/desktop-app/darwin/arm64/Orchestratinator-#{version}-arm64.dmg"
  name "Orchestratinator"
  desc "APP(ideas) MCP Orchestratinator: the board, its host and the floor as one app"
  homepage "https://appideas.com/orchestratinator/"

  livecheck do
    url "https://appideas-mcp-orchestratinator-release.sfo3.cdn.digitaloceanspaces.com/desktop-app/darwin/arm64/RELEASES.json"
    strategy :json do |json|
      json["currentRelease"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Orchestratinator.app"

  zap trash: [
    "~/Library/Application Support/Orchestratinator",
    "~/Library/Caches/com.appideas.orchestratinator",
    "~/Library/Caches/com.appideas.orchestratinator.ShipIt",
    "~/Library/HTTPStorages/com.appideas.orchestratinator",
    "~/Library/Preferences/com.appideas.orchestratinator.plist",
    "~/Library/Saved Application State/com.appideas.orchestratinator.savedState",
  ]
end
