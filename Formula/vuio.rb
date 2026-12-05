class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.54"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.54/vuio-macos-arm64.tar.gz"
      sha256 "cda1feebebec8d3ed53aa7b085f247bea0208ad1965023725860762bac842579"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.54/vuio-macos-x86_64.tar.gz"
      sha256 "69ac26375b131c8a8f1af144264c6ab121c8938acbedb27c72fe33857cab66c4"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.54/vuio-linux-arm64.tar.gz"
      sha256 "14ac2c0813fee4ba455c917572cc43e387ae3f263a10ad94144ac55e83a80137"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.54/vuio-linux-armv7.tar.gz"
      sha256 "fa69f49cf694cade96dea735d2aebf477fb905bb1b6678b923f77dcb55ea80c3"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.54/vuio-linux-x86_64.tar.gz"
      sha256 "79606e5e2ae4a14b3f2cef8bbeb92250c2222b4a9801e13c848b32809d1cf31c"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end