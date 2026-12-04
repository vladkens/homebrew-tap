class Kc < Formula
  desc "Secrets in the macOS Keychain per project folder, run into commands as env vars"
  homepage "https://github.com/vladkens/kc"
  version "0.1.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/kc/releases/download/v0.1.0/kc-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "c32704b38dd9a6e65a53cfc11a44e697b5bbead14091f5369ac754871d174d3a"

  def install
    bin.install "kc"
  end

  test do
    assert_match "kc #{version}", shell_output("#{bin}/kc --version")
  end
end
