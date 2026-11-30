class Lodka < Formula
  desc "Small, fast Docker VM for Apple silicon Macs"
  homepage "https://github.com/vladkens/lodka"
  version "0.1.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  url "https://github.com/vladkens/lodka/releases/download/v0.1.0/lodka-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "2d9eb1e23b4b5d0b095f93d31d944705479308c2289414529849bbb194c1e283"

  def install
    bin.install "lodka"
    (share/"lodka").install "Image", "rootfs.img"
  end

  test do
    system "#{bin}/lodka", "version"
  end
end
