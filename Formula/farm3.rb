class Farm3 < Formula
  desc "Farm3 CLI (provider/consumer node runner)"
  homepage "https://github.com/farm3network/packages"
  version "0.24.0"

  on_macos do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.24.0/farm3-darwin-arm64.tar.gz"
      sha256 "4fff01fb7e4e930f1ec158138eed598fac05dff5578bdc526969fa8c74dc1cf4"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.24.0/farm3-darwin-amd64.tar.gz"
      sha256 "fdeb4c3c4a802ac74cbd1455bfb4eb57aff71212ba3a95d4ed92bfbd8add1b1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.24.0/farm3-linux-arm64.tar.gz"
      sha256 "d55e251328424be823824a06285e5252d23136834725fe7b1d4f55f0e26b4ad7"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.24.0/farm3-linux-amd64.tar.gz"
      sha256 "f4a6637842f3889b066fec22326932a18e2b590c000db212380fea3dddb6e8fa"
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
