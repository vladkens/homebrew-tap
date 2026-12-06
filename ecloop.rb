class Ecloop < Formula
  desc "High-performance tool for computing secp256k1 public keys with advanced search features"
  homepage "https://github.com/vladkens/ecloop"
  version "0.6.1"
  license "MIT"

  url "https://github.com/vladkens/ecloop/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "1f004744887a0ac957557893b9729d026293531088f9921f0f4a38a47170f3b7"

  def install
    system "make"
    bin.install "ecloop"
  end

  test do
    system "#{bin}/ecloop", "-v"
  end
end
