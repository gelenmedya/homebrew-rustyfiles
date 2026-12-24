cask "rustyfiles" do
  version "1.3.4"
  sha256 "53723c429843a433a4ba940f0282abd8b95d4b453569b8284f48bd0bbb96d9d1"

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
