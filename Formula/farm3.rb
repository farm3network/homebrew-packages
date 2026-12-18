class Farm3 < Formula
  desc "Farm3 CLI (provider/consumer node runner)"
  homepage "https://github.com/farm3network/packages"
  version "0.24.1"

  on_macos do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.24.1/farm3-darwin-arm64.tar.gz"
      sha256 "7b5bb5c7b0de9a58bc605a6fc37ba3407310d02a471d48ac21e2f21be8ad1e9a"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.24.1/farm3-darwin-amd64.tar.gz"
      sha256 "5e36256134bbbab4f56c650a3ad632850fed37358d97ccd0d1aaeb81168f44cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.24.1/farm3-linux-arm64.tar.gz"
      sha256 "9e1a9dedb24fa57240b36614c7fcf06b70cf5de00b7cc1c8de7becbf78d90da4"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.24.1/farm3-linux-amd64.tar.gz"
      sha256 "9eeeeafa5137a46d5c68b95f0f617f5e38e4a5107baf03f7090e8947d7714dd2"
    end
  end

  def install
    bin.install "farm3"
    bin.install "farm3-provider"
    bin.install "farm3-consumer"
  end

  def caveats
    <<~EOS
      Check what this machine and each device need before sharing:
        farm3 doctor

      Android devices need Android platform tools (adb):
        brew install android-platform-tools      # macOS
        sudo apt install android-tools-adb       # Debian/Ubuntu
      iPhones and iPads need go-ios:
        brew install danielpaulus/go-ios/go-ios

      Every check: https://github.com/farm3network/adapter/blob/main/docs/HOST_PRECHECK.md
    EOS
  end

  test do
    system "#{bin}/farm3", "run", "provider", "-h"
  end
end
