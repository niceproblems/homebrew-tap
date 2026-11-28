cask "glypt" do
  version "2.4.11"
  sha256 "4522db45ae3847e66fbfc3b7c93bfc4e76567d1ae353c6f83029bb952688a650"

  url "https://dl.glypt.app/mac/Glypt-#{version}.dmg"
  name "Glypt"
  desc "Browser where people and their agents work on a live site together"
  homepage "https://glypt.app/"

  livecheck do
    url "https://dl.glypt.app/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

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
