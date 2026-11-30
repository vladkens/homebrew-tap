class Macmon < Formula
  desc "Sudoless performance monitoring CLI tool for Apple Silicon processors"
  homepage "https://github.com/vladkens/macmon"
  version "0.12.2"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/vladkens/macmon/releases/download/v0.12.2/macmon-v0.12.2-aarch64-apple-darwin.tar.gz"
  sha256 "e54ba1424a36f1128d7a2c7aa2ca156768bef456b920902b5b4fc7f8e82ab711"

  def install
    bin.install "macmon"
  end

  test do
    system "#{bin}/macmon", "-V"
  end
end
