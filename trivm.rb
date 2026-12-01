class Trivm < Formula
  desc "Test desktop apps on macOS, Linux and Windows VMs, driven by coding agents"
  homepage "https://github.com/vladkens/trivm"
  version "0.0.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  url "https://github.com/vladkens/trivm/releases/download/v0.0.0/trivm-v0.0.0-aarch64-apple-darwin.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  def install
    bin.install "trivm"
  end

  def caveats
    <<~EOS
      Windows 11 guests also need QEMU, swtpm and wimlib:
        brew install qemu swtpm wimlib
    EOS
  end

  test do
    assert_match "trivm #{version}", shell_output("#{bin}/trivm --version")
  end
end
