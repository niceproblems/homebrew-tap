cask "glypt" do
  version "2.4.36"
  sha256 "57d77cd142ae36f8fb175e650db0fa65d19aa5cadb004369fda0da02a9ebbe96"

  url "https://dl.glypt.app/mac/Glypt-#{version}.dmg"
  name "Glypt"
  desc "Browser for teams who review sites together"
  homepage "https://glypt.app/"

  livecheck do
    url "https://dl.glypt.app/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Glypt.app"

  zap trash: [
    "~/Library/Application Support/Glypt",
    "~/Library/Caches/app.glypt.mac",
    "~/Library/HTTPStorages/app.glypt.mac",
    "~/Library/HTTPStorages/app.glypt.mac.binarycookies",
    "~/Library/Preferences/app.glypt.mac.plist",
    "~/Library/Saved Application State/app.glypt.mac.savedState",
    "~/Library/WebKit/app.glypt.mac",
  ]
end
