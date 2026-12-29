class Unjar < Formula
  desc "Export your browser's cookies for curl, yt-dlp and scripts"
  homepage "https://github.com/vladkens/unjar"
  version "0.4.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/unjar/releases/download/v0.4.0/unjar-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "2f757621e1d9a27c7cc11a7f4ca6724c18ce5cfeea5a7c3179f20ee4325395fd"

  def install
    bin.install "unjar"
  end

  test do
    assert_match "unjar #{version}", shell_output("#{bin}/unjar --version")
  end
end
