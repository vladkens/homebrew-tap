class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.8.0/wavo-v0.8.0-aarch64-apple-darwin.tar.gz"
  sha256 "9b985aa7605798f0a816f74ee7739077483c3dd401d1a255a6b63cdabc446d91"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.8.0/wavo-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8418c56a62ee15a9737634569e718167b9ae4f6be777b0656b8d6ad19a275eaa"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.8.0/wavo-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cbf23ac0dc5a9c057ef3d8fe9c9d5d34ee1fc6d4767ae50f0c3910b218be437f"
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
