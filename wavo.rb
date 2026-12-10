class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.9.0/wavo-v0.9.0-aarch64-apple-darwin.tar.gz"
  sha256 "6001a930254db79cf8f634c3238996915c9a17f01135d6d42c8dc1e29f5e150d"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.9.0/wavo-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1ca1636fc13979ef6f1f9bfe8f88cc44d76a537439998830b1bb65aaaa7f623"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.9.0/wavo-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddcca8267f1458218c167f92f461a40e1e39e46dc29c5f40673366736352fd4e"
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
