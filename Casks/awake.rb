cask "awake" do
  version "0.2.1"

  on_arm do
    url "https://github.com/vladkens/awake/releases/download/v0.2.1/Awake-v0.2.1-macos-aarch64.dmg"
    sha256 "a9774aea129fd75b3ed9debdbd872b7b8520fa17b0d5f341a76e19232b6edca6"
  end
  on_intel do
    url "https://github.com/vladkens/awake/releases/download/v0.2.1/Awake-v0.2.1-macos-x86_64.dmg"
    sha256 "73e788d12aec962b8f935d3cc679a88f01f026a8b8ea7c285f4ec02a021f2fee"
  end

  name "Awake"
  desc "Keeps the computer awake from the menu bar"
  homepage "https://github.com/vladkens/awake"

  auto_updates true
  depends_on macos: :ventura

  app "Awake.app"
  binary "#{appdir}/Awake.app/Contents/MacOS/awake"

  uninstall quit: "me.vladkens.awake"

  zap trash: [
    "~/Library/Application Support/me.vladkens.awake",
    "~/Library/HTTPStorages/me.vladkens.awake",
    "~/Library/Preferences/me.vladkens.awake.plist",
  ]
end
