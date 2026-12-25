cask "exia" do
  version "1.9.1"
  sha256 "6557119d8e567571f60d0d4e152498f7c5d53f51fb11d643149dec1b80a18cc0"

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
