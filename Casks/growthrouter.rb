cask "growthrouter" do
  version "1.2.1"
  sha256 "f22845575439807f056a0ec25fea4cb7c0a5251ed5de86d30e1d750dd0733763"

  url "https://pub-75e5162275714e4a88377fa407da3bc9.r2.dev/mac/GrowthRouter-#{version}.dmg",
      verified: "pub-75e5162275714e4a88377fa407da3bc9.r2.dev/mac/"
  name "GrowthRouter"
  desc "Posts the replies you approve from your own browser"
  homepage "https://growthrouter.dev/"

  livecheck do
    url "https://pub-75e5162275714e4a88377fa407da3bc9.r2.dev/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "GrowthRouter.app"

  uninstall quit: "com.thoufeekxlabs.growthrouter"

  zap trash: [
    "~/Library/Application Support/GrowthRouter",
    "~/Library/Caches/com.thoufeekxlabs.growthrouter",
    "~/Library/Preferences/com.thoufeekxlabs.growthrouter.plist",
  ]
end
