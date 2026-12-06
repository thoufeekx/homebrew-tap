cask "growthrouter" do
  version "1.3.10"
  sha256 "0ad83276d0a2e5554d72cfe3eddc79ac5c9b979be2bef7a6c1758310569908e2"

  url "https://pub-75e5162275714e4a88377fa407da3bc9.r2.dev/mac/GrowthRouter-#{version}.dmg"
  name "GrowthRouter"
  desc "Posts the replies you approve from your own browser"
  homepage "https://growthrouter.dev/"

  livecheck do
    url "https://growthrouter.dev/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "GrowthRouter.app"

  uninstall quit: "com.thoufeekxlabs.growthrouter"

  zap trash: [
    "~/Library/Application Support/GrowthRouter",
    "~/Library/Caches/com.thoufeekxlabs.growthrouter",
    "~/Library/Preferences/com.thoufeekxlabs.growthrouter.plist",
  ]
end
