class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.2/zpi-0.4.2-macos-arm64.tar.gz"
      sha256 "0b037a38f424364dc9bf0d67231ff936f08c327a024674cfe5c3380f963894a4"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.2/zpi-0.4.2-macos-x64.tar.gz"
      sha256 "993aef680286114de5a4242d1cdfe2e3049c8dbbde65b4a2e0b139403e8c2144"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.2/zpi-0.4.2-linux-arm64-gnu.tar.gz"
      sha256 "391bb672ebbf75242aba8c2cfaf727133c3e4a852ba61da9598c6c9add5a5371"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.2/zpi-0.4.2-linux-x64-gnu.tar.gz"
      sha256 "0fcbf2b943f3727f91a79ea1bcaa84fb3312dd079fd6ce25b31b53cdae77e2e5"
    end
  end

  def install
    bin.install "bin/zpi"
    include.install Dir["include/*"] if Dir.exist?("include")
    pkgshare.install Dir["share/zpi/*"] if Dir.exist?("share/zpi")
    generate_completions_from_executable(bin/"zpi", "completion")
  end

  test do
    assert_match "zpi #{version}", shell_output("#{bin}/zpi --version")
  end
end
