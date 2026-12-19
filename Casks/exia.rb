cask "exia" do
  version "1.8.2.1"
  sha256 "83df14d2a7fb55e05e9080a9e64bfdddb76becdae8ac2b1bb444ec5fc3040eb9"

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
