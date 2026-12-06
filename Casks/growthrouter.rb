cask "growthrouter" do
  version "1.3.14"
  sha256 "123886a4fd0fc1cf92ce879e8fe79ae8cf424885714486cb22151d1f66061f78"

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
