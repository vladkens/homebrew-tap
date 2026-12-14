class Dudl < Formula
  desc "Disk usage, deep look: find what takes space and delete it, in a terminal UI"
  homepage "https://github.com/vladkens/dudl"
  version "0.1.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/dudl/releases/download/v0.1.0/dudl-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "86f0c71ebbb2aa67c822ec36d7a8744644290ae0b975ddeea0ce7bdc5b326ce5"

  def install
    bin.install "dudl"
  end

  test do
    assert_match "dudl #{version}", shell_output("#{bin}/dudl --version")
  end
end
