class Farm3 < Formula
  desc "Farm3 CLI (provider/consumer node runner)"
  homepage "https://github.com/farm3network/packages"
  version "0.25.0"

  on_macos do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.25.0/farm3-darwin-arm64.tar.gz"
      sha256 "f5ae23a1b784750240249f9006999033aa6da59c4e29db85d6a6606a362dbaed"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.25.0/farm3-darwin-amd64.tar.gz"
      sha256 "79906d4707ead8016abf7feabc46ebe258e3fb6669dd00e5e750ef4f43a581b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/farm3network/packages/releases/download/v0.25.0/farm3-linux-arm64.tar.gz"
      sha256 "19def67cfc9fefb96e6ded9be173e4a0f0c9999878f19fba127e3e9656439472"
    end
    on_intel do
      url "https://github.com/farm3network/packages/releases/download/v0.25.0/farm3-linux-amd64.tar.gz"
      sha256 "015246ef3ba4dc2b42a5d92aaebdb91ea2fbb78cb195ee6c079ab9a1b3b97b71"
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
