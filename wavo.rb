class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.11.0/wavo-v0.11.0-aarch64-apple-darwin.tar.gz"
  sha256 "1471dbba7c3179290007167cbc0225f74dd8bbfee966bb50b3043d1878f849aa"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.11.0/wavo-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "839f7307e25154cb2a23dca8d1828759fd0199099c0806b0c3dad21dc9440f24"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.11.0/wavo-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88968f4a3264c80c86ed53d4c94eab1da61749b14d4f856400aaabb0feb6d49e"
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
