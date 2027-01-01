class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.57"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.57/vuio-macos-arm64.tar.gz"
      sha256 "940ff5d9f864763f86fd837fb87afff394d83311a3c3a1da462d793240a68215"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.57/vuio-macos-x86_64.tar.gz"
      sha256 "f76f01164a64f2698f23878148bf0ac48f13b37148e4ef6c935ef9570dc31bcc"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.57/vuio-linux-arm64.tar.gz"
      sha256 "500ab5d28b580cbd4fec3509ccdbca746cda1442c071103aec564cc387d0a0c4"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.57/vuio-linux-armv7.tar.gz"
      sha256 "c4b4b1332978497ac87a5afe314066413c9aefed12e5f2ffa03d082161d7ac86"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.57/vuio-linux-x86_64.tar.gz"
      sha256 "114c427059f638bdcac0057d7ef9b6bb423bfb3709ff858ae89624e193989373"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end