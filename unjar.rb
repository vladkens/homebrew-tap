class Unjar < Formula
  desc "Export your browser's cookies for curl, yt-dlp and scripts"
  homepage "https://github.com/vladkens/unjar"
  version "0.4.1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/unjar/releases/download/v0.4.1/unjar-v0.4.1-aarch64-apple-darwin.tar.gz"
  sha256 "106f54a7fab899e9c12c2b63fc79e51f54bfb82313c1ed0a2222aba204d4cfe1"

  def install
    bin.install "unjar"
  end

  test do
    assert_match "unjar #{version}", shell_output("#{bin}/unjar --version")
  end
end
