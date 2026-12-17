cask "exia" do
  version "1.8.0"
  sha256 "062017ce61ad8aaacda8d95bd1a0e64e2e71c76f31fb5941b4daf275421d4038"

  url "https://dl.projectexia.com/mac/Exia-#{version}.dmg"
  name "Exia"
  desc "Read manga and books, watch anime, TV and movies"
  homepage "https://projectexia.com/"

  livecheck do
    url "https://dl.projectexia.com/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :tahoe

  app "Exia.app"

  zap trash: [
    "~/Library/Application Scripts/com.projectexia.app",
    "~/Library/Application Scripts/group.com.projectexia.app",
    "~/Library/Caches/com.projectexia.app",
    "~/Library/Containers/com.projectexia.app",
    "~/Library/Group Containers/group.com.projectexia.app",
    "~/Library/HTTPStorages/com.projectexia.app",
    "~/Library/Preferences/com.projectexia.app.plist",
  ]
end
