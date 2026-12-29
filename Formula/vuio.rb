class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.55"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.55/vuio-macos-arm64.tar.gz"
      sha256 "deac3d6d18fde2632ec2d8713fbcda59f15e13eee7fcad9c8d622f8903fb0f2f"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.55/vuio-macos-x86_64.tar.gz"
      sha256 "5d801878ac1f4fdb1713f4a241ade8ebef17bc47037b41d52b80e199b1214329"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.55/vuio-linux-arm64.tar.gz"
      sha256 "a4676fca1701ecfd808405f54cd5b006f2a9bc44bc9f35b725af54eb57ed0bd5"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.55/vuio-linux-armv7.tar.gz"
      sha256 "ae99d789138e95d60d08b41909eba980bdcf20b1375db8d19c86eca4fa1068df"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.55/vuio-linux-x86_64.tar.gz"
      sha256 "42436bc6ec57b885c0d645c0856c8172007c4cee1ddbc33023c2bb6c3feb4153"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end