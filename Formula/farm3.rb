class Farm3 < Formula
  desc "Farm3 CLI (provider/consumer node runner)"
  homepage "https://github.com/farm3network/packages"
  version "0.27.0"

  on_macos do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.27.0/farm3-darwin-arm64.tar.gz"
      sha256 "1f581f4d6205ddff76b4c3bf5a00091afe226cf9f5864f90878f4c2a2b363cd7"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.27.0/farm3-darwin-amd64.tar.gz"
      sha256 "19b88cae5ed5646356fd3507c542523edda9c17dfce514a41e1fca747d38a796"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.27.0/farm3-linux-arm64.tar.gz"
      sha256 "594748bb12eae380af36c1ff68ca3eefaf494d93816c96e568acb8f087edff74"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.27.0/farm3-linux-amd64.tar.gz"
      sha256 "98c043bd4f587aa4d6290f34b964a6a2cffa88ae5a388b41bdebbb925fabc831"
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
