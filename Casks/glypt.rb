cask "glypt" do
  version "2.4.37"
  sha256 "b04f1115f187046ea0087bf7065e127c6ccab915f2e7e941c1082d36ac76acb4"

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
