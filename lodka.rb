class Lodka < Formula
  desc "Small, fast Docker VM for Apple silicon Macs"
  homepage "https://github.com/vladkens/lodka"
  version "0.2.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  url "https://github.com/vladkens/lodka/releases/download/v0.2.0/lodka-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "81e530eaf6fd41f136b235181eecddd781f4a0898dd9d6c4d48bcd2d7e2e772b"

  def install
    bin.install "lodka"
    (share/"lodka").install "Image", "rootfs.img"
  end

  test do
    system "#{bin}/lodka", "version"
  end
end
