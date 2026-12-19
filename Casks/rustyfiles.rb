cask "rustyfiles" do
  version "1.3.1"
  sha256 "d4344486219caa9f8539788d8e0dd2de269556cc8a4f2c8368192896899b6c48"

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
