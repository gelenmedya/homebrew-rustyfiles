cask "rustyfiles" do
  version "1.2.1"
  sha256 "1e6376d550f6653cd0e4c9f9c1cf465d832090f3c6fe5d865a51ebfacee33278"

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
