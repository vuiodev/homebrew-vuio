class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.58"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.58/vuio-macos-arm64.tar.gz"
      sha256 "7db1d5397ae7a6cf120b24eb9d30c4ded370058f1de1338858e5db2e1fca195b"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.58/vuio-macos-x86_64.tar.gz"
      sha256 "8d0371b312e91048e380a62ebbbc6c72e0524a2a369951dc6f82333fbcb4e9eb"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.58/vuio-linux-arm64.tar.gz"
      sha256 "7990a19fd75cb1fc4ea565120c43d04fcf7905ecb0513ef3f7c3a9fb60d87645"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.58/vuio-linux-armv7.tar.gz"
      sha256 "561f2ee26de9388cd5a5b063c0f3cc36e66804929459e112e985ccbfec28b1b5"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.58/vuio-linux-x86_64.tar.gz"
      sha256 "e02e76b5dc75bc1b212dbe9eb8a52ecd653c4d379a3a58190365625e4b00d792"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end