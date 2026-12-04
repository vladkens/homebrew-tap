class Kc < Formula
  desc "Secrets in the macOS Keychain per project folder, run into commands as env vars"
  homepage "https://github.com/vladkens/kc"
  version "0.0.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/kc/releases/download/v0.0.0/kc-v0.0.0-aarch64-apple-darwin.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  def install
    bin.install "kc"
  end

  test do
    assert_match "kc #{version}", shell_output("#{bin}/kc --version")
  end
end
