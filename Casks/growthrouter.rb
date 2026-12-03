cask "growthrouter" do
  version "1.3.1"
  sha256 "9ef38df5f8efd0e53f46c204eda08746d845403024866733e0ac1b9c3f6ec062"

  url "https://pub-75e5162275714e4a88377fa407da3bc9.r2.dev/mac/GrowthRouter-#{version}.dmg",
      verified: "pub-75e5162275714e4a88377fa407da3bc9.r2.dev/mac/"
  name "GrowthRouter"
  desc "Posts the replies you approve from your own browser"
  homepage "https://growthrouter.dev/"

  livecheck do
    url "https://growthrouter.dev/mac/latest.json"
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
