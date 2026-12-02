class Trivm < Formula
  desc "Test desktop apps on macOS, Linux and Windows VMs, driven by coding agents"
  homepage "https://github.com/vladkens/trivm"
  version "0.2.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  url "https://github.com/vladkens/trivm/releases/download/v0.2.0/trivm-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "b49386557fc6311a2aa46d48a6746c6ffd08ba5c2fbc5eab3f3bee112adc886e"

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
