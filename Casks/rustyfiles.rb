cask "rustyfiles" do
  version "1.2.0"
  sha256 "5b74b262c9725da305967991900ce6da62046b849bd29681ea2ecae69d7656db"

  url "https://github.com/gelenmedya/rustyfiles/releases/download/v#{version}/rustyfiles-mac.dmg"
  name "rustyfiles"
  desc "Fast file manager that never freezes"
  homepage "https://github.com/gelenmedya/rustyfiles"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "rustyfiles.app"

  zap trash: [
    "~/Library/Application Support/rustyfiles",
    "~/Library/Caches/com.rustyfiles.mac",
    "~/Library/HTTPStorages/com.rustyfiles.mac",
    "~/Library/Logs/rustyfiles",
    "~/Library/Preferences/com.rustyfiles.mac.plist",
    "~/Library/Saved Application State/com.rustyfiles.mac.savedState",
  ]
end
