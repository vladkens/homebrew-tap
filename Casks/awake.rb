cask "awake" do
  version "0.3.1"

  on_arm do
    url "https://github.com/vladkens/awake/releases/download/v0.3.1/Awake-v0.3.1-macos-aarch64.dmg"
    sha256 "4148643d858f39de975f106c490a04b44ae138966e25fcb56cc70cdbc1ad3de0"
  end
  on_intel do
    url "https://github.com/vladkens/awake/releases/download/v0.3.1/Awake-v0.3.1-macos-x86_64.dmg"
    sha256 "ce83aa8b135fe62179773327b63d6e343bcba09d71198647d39ab45c354e212c"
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
