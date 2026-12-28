class Wavo < Formula
  desc "Speech-to-text on the GPU: Parakeet, GigaAM, Whisper and Moonshine"
  homepage "https://github.com/vladkens/wavo"
  url "https://github.com/vladkens/wavo/releases/download/v0.11.1/wavo-v0.11.1-aarch64-apple-darwin.tar.gz"
  sha256 "1ec2f246dbe99274f3d4df5536f2e3780d2b95ca82fc3130352bb16a134a6335"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/vladkens/wavo/releases/download/v0.11.1/wavo-v0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0781c0b8e6cd93f36d9724f28b4c4d4826f1ca3b4fc542519760a81b1f4a273"
    end
    on_intel do
      url "https://github.com/vladkens/wavo/releases/download/v0.11.1/wavo-v0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "221c48c01a200aafd80c707d0b00e48fc41e59c7f7bceae64a7513d54309c570"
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
