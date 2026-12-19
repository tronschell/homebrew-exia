cask "exia" do
  version "1.8.3"
  sha256 "f300d0e0ca8be32fdda36bfcfbb9c8f66f8f68dd979a6d9d4b3640f21b6cc511"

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
