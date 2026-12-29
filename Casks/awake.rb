cask "awake" do
  version "0.3.0"

  on_arm do
    url "https://github.com/vladkens/awake/releases/download/v0.3.0/Awake-v0.3.0-macos-aarch64.dmg"
    sha256 "ac8be0d7e2a4409c96f1d4060436ce5cbec9e91d07b36a563642803f710faa74"
  end
  on_intel do
    url "https://github.com/vladkens/awake/releases/download/v0.3.0/Awake-v0.3.0-macos-x86_64.dmg"
    sha256 "9721cfdea4a5b67de139b7fee63a4d813222f3b0b59168f3c4bef2ef3472e8c7"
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
