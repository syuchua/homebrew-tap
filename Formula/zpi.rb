class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.1/zpi-0.4.1-macos-arm64.tar.gz"
      sha256 "1d63a9feea001b9fa4e99404f2005fc502ed7ffe42eaede49b250e59d3837fb7"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.1/zpi-0.4.1-macos-x64.tar.gz"
      sha256 "42f9c3136c99157a8f94787ffa3155fc0792b7dc7cba78226e7af5fceef5a52c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.1/zpi-0.4.1-linux-arm64-gnu.tar.gz"
      sha256 "41fac25ebdfa533d22ca457f91949b6512a7776b68a28afceec0b080944741d4"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.1/zpi-0.4.1-linux-x64-gnu.tar.gz"
      sha256 "4fcaecca199d32afab1b20a0047a4e22cf3061292a539ff9785a817a41a7b873"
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
