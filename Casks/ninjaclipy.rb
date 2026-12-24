cask "ninjaclipy" do
  version "1.0.0"
  sha256 "756db46e692cd348450cb9b2cbf07cdf03e2933f2430c416984665fd9a44fb1e"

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
