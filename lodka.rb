class Lodka < Formula
  desc "Small, fast Docker VM for Apple silicon Macs"
  homepage "https://github.com/vladkens/lodka"
  version "0.1.1"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  url "https://github.com/vladkens/lodka/releases/download/v0.1.1/lodka-v0.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "1e1772e905c62770cc3a2205ec701849c3d351eedd8e33f07c0bc759c6862773"

  def install
    bin.install "lodka"
    (share/"lodka").install "Image", "rootfs.img"
  end

  test do
    system "#{bin}/lodka", "version"
  end
end
