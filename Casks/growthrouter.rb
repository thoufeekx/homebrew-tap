cask "growthrouter" do
  version "1.2.8"
  sha256 "437f8fa2bd739e8eab87a18a9491b5ac4072894d2c870febe48466dcd03d2811"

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
