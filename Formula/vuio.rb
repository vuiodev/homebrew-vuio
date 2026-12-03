class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.53"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.53/vuio-macos-arm64.tar.gz"
      sha256 "129fb58c5d55b07c47d4d6941588b4e1034b396ca3629f90409c7c4141745bd5"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.53/vuio-macos-x86_64.tar.gz"
      sha256 "13b39ed3a6a3d35b33a99a2ac80b93589a41b3ba3549a95d6679dfcc6bf85933"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.53/vuio-linux-arm64.tar.gz"
      sha256 "100923bf563092bbdcc2cbae673425e8eb6eb734c2cd089d0b6f61fe5912495c"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.53/vuio-linux-armv7.tar.gz"
      sha256 "65f0190e6cd984ca65d5df5a5c6178544a1dc86a157a1e6f97b20dbcf2adf2d1"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.53/vuio-linux-x86_64.tar.gz"
      sha256 "5d45977675b24fde1b8e20d9dff39cf7a1eb1222dcde42872dd6fb67f048e7b9"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end