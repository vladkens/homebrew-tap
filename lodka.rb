class Lodka < Formula
  desc "Small, fast Docker VM for Apple silicon Macs"
  homepage "https://github.com/vladkens/lodka"
  version "0.5.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  url "https://github.com/vladkens/lodka/releases/download/v0.5.0/lodka-v0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "d3842b33ba262c4bc7684236013f28a701ee8892f651bb3808f0943d08c21c5e"

  def install
    bin.install "lodka"
    (share/"lodka").install "Image", "rootfs.img"
  end

  test do
    system "#{bin}/lodka", "version"
  end
end
