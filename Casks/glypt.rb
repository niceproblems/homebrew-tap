cask "glypt" do
  version "2.4.18"
  sha256 "16628c75653bbb6e41d8944fc2a9d6b48bed8ac1378bc3402d342c5454734c98"

  url "https://dl.glypt.app/mac/Glypt-#{version}.dmg"
  name "Glypt"
  desc "Browser you share with people (and agents)"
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
