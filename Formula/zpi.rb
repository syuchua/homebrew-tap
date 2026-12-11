class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.4/zpi-0.4.4-macos-arm64.tar.gz"
      sha256 "27460653be726079b564cad890de886d7ffbe9d290f3fb8f7e20d7f191c4d8ce"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.4/zpi-0.4.4-macos-x64.tar.gz"
      sha256 "84d1de70920e6e2d86cc7375800ac91471da7b4f031d9220898b50f341c4c6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.4/zpi-0.4.4-linux-arm64-gnu.tar.gz"
      sha256 "33a0d01f07f1bccc5f69bb53fa8c585da92dd8b6354b9ba66211eabb94df5412"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.4/zpi-0.4.4-linux-x64-gnu.tar.gz"
      sha256 "05d0dfee8914cbdebfb4281e2d44cdc05b140715b31d0c2d5c497d0d3ddd61f6"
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
