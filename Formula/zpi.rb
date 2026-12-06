class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.0/zpi-0.4.0-macos-arm64.tar.gz"
      sha256 "5d482d846308676aadabb195938d92864ab1dc27bdc875bf8647844d3b72f1b9"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.0/zpi-0.4.0-macos-x64.tar.gz"
      sha256 "9fe5b2aa225831f73b4bc03a427d929eff9beda0bb6c87955b2c2d71052ea77e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.0/zpi-0.4.0-linux-arm64-gnu.tar.gz"
      sha256 "d8467ad97b519116c3739b33e6d9b1c55f73ec419f2568dcb0aa5d9d4cb8b96a"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.0/zpi-0.4.0-linux-x64-gnu.tar.gz"
      sha256 "c371942ea4d2bb972c1d2e22b81ed74f5d81ef0e28d023142a104fcee7b43726"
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
