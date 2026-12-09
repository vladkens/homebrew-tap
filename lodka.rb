class Lodka < Formula
  desc "Small, fast Docker VM for Apple silicon Macs"
  homepage "https://github.com/vladkens/lodka"
  version "0.3.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  url "https://github.com/vladkens/lodka/releases/download/v0.3.0/lodka-v0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "f49bf182729932cfc280733e4629164117b504ec0a0193252ae6561cf1a4cae4"

  def install
    bin.install "lodka"
    (share/"lodka").install "Image", "rootfs.img"
  end

  test do
    system "#{bin}/lodka", "version"
  end
end
