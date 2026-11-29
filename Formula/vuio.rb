class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.52"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.52/vuio-macos-arm64.tar.gz"
      sha256 "63d965a3c00bf74ef442991494f053169679391b69872cf38371a369e33dc695"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.52/vuio-macos-x86_64.tar.gz"
      sha256 "7c18cb301045afb5709a2afd9a7603aa4efc864668e383da3d0b5694d1e6975c"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.52/vuio-linux-arm64.tar.gz"
      sha256 "36edadc44fe47bb9f8ecbb825fc9fd5d1b5614d230f80c8030d3d6d1e4e084f6"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.52/vuio-linux-armv7.tar.gz"
      sha256 "17b3b83f84f4822d228fb9758cf91015ff8f9896064df2e120fc4b3ce41270ca"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.52/vuio-linux-x86_64.tar.gz"
      sha256 "503104607cfd50fc2c80f20091c77aa1eff74f8bd58c1ce2471acdae634151f0"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end