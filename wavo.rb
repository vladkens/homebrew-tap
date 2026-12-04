class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.7.1/wavo-v0.7.1-aarch64-apple-darwin.tar.gz"
  sha256 "256c8bb68cda9284ecdf1c7477d94bf3c86e1b3c73467289564a80fc207055b2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.7.1/wavo-v0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89fa13ebef918f63be71e897eebc0db693a836ca2d3a8b167f0c31f8f9fefedb"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.7.1/wavo-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39e0ed3077a0b7934c331b76ccd4236a8a5ef5d28e74fdebc1c0ac40ae4509a1"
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
