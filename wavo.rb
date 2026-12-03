class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.7.0/wavo-v0.7.0-aarch64-apple-darwin.tar.gz"
  sha256 "5f647147d871bbcd7195cbb6bde72e5acb1d617fd7901241fca2f79635bbfd77"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.7.0/wavo-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4dc2a9a65a52d36eeb726df441fe6dc57cf4a8177d5932fd60a3ff20f31c3043"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.7.0/wavo-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7578f6c71df7561131e87083b062a34069bc0f173559ba8d0d40422b9d0af749"
    end
  end

  def install
    bin.install "wavo"
  end

  def caveats
    on_linux do
      <<~EOS
        wavo runs through Vulkan: it finds the system's loader and driver, not Homebrew's.
        It needs a Vulkan driver and access to the GPU. On Debian or Ubuntu:
          sudo apt install mesa-vulkan-drivers
          sudo usermod -aG render $USER    # then log out and back in
      EOS
    end
  end

  test do
    assert_match "wavo #{version}", shell_output("#{bin}/wavo --version")
  end
end
