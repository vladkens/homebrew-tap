class Ecloop < Formula
  desc "High-performance tool for computing secp256k1 public keys with advanced search features"
  homepage "https://github.com/vladkens/ecloop"
  version "0.6.0"
  license "MIT"

  url "https://github.com/vladkens/ecloop/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "77cf1bdc947a800bae8755c86af41c52e9be58d741ea630949e64519e2bc9522"

  def install
    system "make"
    bin.install "ecloop"
  end

  test do
    system "#{bin}/ecloop", "-v"
  end
end
