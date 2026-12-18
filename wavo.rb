class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.10.0/wavo-v0.10.0-aarch64-apple-darwin.tar.gz"
  sha256 "f96aaba99edb2091c272e8f1413ba28fab498899c7a24995fbf7efa8a8b655c9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.10.0/wavo-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4eafc9a26c146ec54ad43f61acc42a3c945ebb092717bbbb7eed5752d8572cb4"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.10.0/wavo-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "299dc51a0edda68dd123ae6b189b0acd14540cde0b8dd0a28f48f8936141b4a1"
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
