cask "glypt" do
  version "2.4.34"
  sha256 "ee7fa30f9b8bf7343336cb8200749b69a7e7cd00221d1a934c347018ce00959b"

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
