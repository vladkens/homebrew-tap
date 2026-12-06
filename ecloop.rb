class Ecloop < Formula
  desc "High-performance tool for computing secp256k1 public keys with advanced search features"
  homepage "https://github.com/vladkens/ecloop"
  version "0.5.0"
  license "MIT"

  url "https://github.com/vladkens/ecloop/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "045dcc8f59b327382d0421d9a93c709970c7ee2bd9848720552cee4f43a25ea6"

  def install
    system "make"
    bin.install "ecloop"
  end

  test do
    system "#{bin}/ecloop", "-v"
  end
end
