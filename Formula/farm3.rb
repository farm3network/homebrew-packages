class Farm3 < Formula
  desc "Farm3 CLI (provider/consumer node runner)"
  homepage "https://github.com/farm3network/packages"
  version "0.26.0"

  on_macos do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.26.0/farm3-darwin-arm64.tar.gz"
      sha256 "92a23b02c845ba294a6ba72e7f0dc5015c0cfabada8a4071c95cffd9a879ba82"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.26.0/farm3-darwin-amd64.tar.gz"
      sha256 "6901168c80a62f7e49da49ff0dc411364c252d4a46ae913e39a283748eda622a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.26.0/farm3-linux-arm64.tar.gz"
      sha256 "3099a014d3a5f6aecacf650803dfcf35c3c43d6762a092ffc9e40eef710d8232"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.26.0/farm3-linux-amd64.tar.gz"
      sha256 "082a96a7bb04e45d1e95e743b125d4fe20e7792979bcd2f0ce8cf0ef3bf68c15"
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
