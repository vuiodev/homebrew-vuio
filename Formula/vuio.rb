class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.56"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.56/vuio-macos-arm64.tar.gz"
      sha256 "b3d0fac23c256f3c2f9fde7e6fab07185e15fca3daea16ac398537143374f3e7"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.56/vuio-macos-x86_64.tar.gz"
      sha256 "e1104e71576022204719b052fb90060f6bf71bcacc6e2520a41f4d2fcef52609"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.56/vuio-linux-arm64.tar.gz"
      sha256 "67b6151035d293933e99f9cb9ae9f545aa8bf3adf29318db197d89f454381758"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.56/vuio-linux-armv7.tar.gz"
      sha256 "83800526b3d8a85bf9cc8404577e1622cf8a9bc8cd11e8b321598f1b324a1349"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.56/vuio-linux-x86_64.tar.gz"
      sha256 "d7722bd9d0987ebc0009fe9cdd3724366bf070ceae0450bda758a681aed2b83f"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end