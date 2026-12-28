cask "ninjaclipy" do
  version "1.4.1"
  sha256 "6feb0702d781ee11c399c7a1880838f2fb3120ba2245b6cb817554154eaa49f9"

  url "https://github.com/cesarnml/ninjaclipy/releases/download/v#{version}/NinjaClipy.dmg"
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
