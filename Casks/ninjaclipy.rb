cask "ninjaclipy" do
  version "0.9.4"
  sha256 "d8d47fe7bda4784916702ad2c7981126591bc80a41d4a3f16ad8e74af0e85f14"

  url "https://github.com/cesarnml/ninjaclipy/releases/download/v#{version}/NinjaClipy.dmg",
      verified: "github.com/cesarnml/ninjaclipy/"
  name "NinjaClipy"
  desc "Collects copied screenshots and pastes them all at once"
  homepage "https://ninjaclipy.vercel.app/"

  auto_updates true
  depends_on macos: :ventura

  app "NinjaClipy.app"

  uninstall quit: "com.cesar.NinjaClipy"

  zap trash: [
    "~/Library/Application Support/NinjaClipy",
    "~/Library/Caches/com.cesar.NinjaClipy",
    "~/Library/Preferences/com.cesar.NinjaClipy.plist",
  ]
end
