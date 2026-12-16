class Farm3 < Formula
  desc "Farm3 CLI (provider/consumer node runner)"
  homepage "https://github.com/farm3network/packages"
  version "0.23.0"

  on_macos do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.23.0/farm3-darwin-arm64.tar.gz"
      sha256 "6bafbb462fda75dde467e5b2847ad2bee7c11406edc0dbcc095bb2009488e2e4"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.23.0/farm3-darwin-amd64.tar.gz"
      sha256 "735c0c749d8f4dbcd91a468342e0d55bdb664297fbacc533adf5a6c7cbbc89c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.23.0/farm3-linux-arm64.tar.gz"
      sha256 "9a2dc2b389e9711a31023cd33e4bfe336761aa938163448363503eec4774b8ab"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.23.0/farm3-linux-amd64.tar.gz"
      sha256 "beaa0e75c15ab12be5fb1ebee174963fb6a96420c4823d55aec50e5be9f91079"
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
