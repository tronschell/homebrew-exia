cask "exia" do
  version "1.8.2.3"
  sha256 "086b9adc72351f2791685f638b525bbaa311aba0b5e1cfea35474728dc37ee5a"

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
