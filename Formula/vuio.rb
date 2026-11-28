class Vuio < Formula
  desc "A cross-platform, DLNA/UPnP media server in Rust"
  homepage "https://github.com/vuiodev/vuio"
  version "0.0.51"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.51/vuio-macos-arm64.tar.gz"
      sha256 "eeae57a5349a504c49940aec69debd583873be08397207497a54b34952bc921d"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.51/vuio-macos-x86_64.tar.gz"
      sha256 "04385f6ba8b2f5fb3e18d7be6a76755bd2323ac3ac9ccc002bf2aee18096abd5"
    end

  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.51/vuio-linux-arm64.tar.gz"
      sha256 "65795882c6fb4769d3bfcb35ebcf71c28c7b9e88bb3881b4e27b01f3ab65d469"
    elsif Hardware::CPU.arm?
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.51/vuio-linux-armv7.tar.gz"
      sha256 "cb97336e22437738db48bcb5293515dfd00c876a7cbc61504ad0bb24c81d10c4"
    else
      url "https://github.com/vuiodev/vuio/releases/download/v0.0.51/vuio-linux-x86_64.tar.gz"
      sha256 "51026b4bf5055f608d76e8b2e6dad59783e9f746f5ae28173e73e867d1294dd0"
    end
  end

  def install
    bin.install "vuio"
  end

  test do
    system "#{bin}/vuio", "--version"
  end
end