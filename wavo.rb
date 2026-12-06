class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.7.2/wavo-v0.7.2-aarch64-apple-darwin.tar.gz"
  sha256 "7f1e9861c3655e8f3e4fe7e13ee08b51350fe499a4866c1d266a8726d66752fa"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.7.2/wavo-v0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51289b810d582c147d6cb54804ead4fa95e885c12bb75c087b30a5973c2957bb"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.7.2/wavo-v0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d95b5fd37453af153e4b3ad02af365d746de8784e2308d01c4c0a0aefd42203"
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
