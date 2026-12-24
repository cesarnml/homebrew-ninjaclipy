cask "ninjaclipy" do
  version "0.9.5"
  sha256 "e91ec96edaccfa6fdf349a4ccd04570436f0081fdfc8301f337c3e9fb9667da0"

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
