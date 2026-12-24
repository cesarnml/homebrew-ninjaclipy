cask "ninjaclipy" do
  version "0.9.2"
  sha256 "66419aa5ce0fb7e2f741ee9e5c0f7cd2a582f0f1d9ae6134082226c3eba34b95"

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
