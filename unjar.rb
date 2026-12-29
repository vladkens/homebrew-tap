class Unjar < Formula
  desc "Export your browser's cookies for curl, yt-dlp and scripts"
  homepage "https://github.com/vladkens/unjar"
  version "0.3.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/unjar/releases/download/v0.3.0/unjar-v0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "afe50db026bace0138092296bb8b3e06ad3bfbd8dff93fdd2933d0e87893664b"

  def install
    bin.install "unjar"
  end

  test do
    assert_match "unjar #{version}", shell_output("#{bin}/unjar --version")
  end
end
