class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.9/zpi-0.5.9-macos-arm64.tar.gz"
      sha256 "0f673cedd43cb28a8a454babec1e0d1553299d31f63d14cc849338d414e5a915"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.9/zpi-0.5.9-macos-x64.tar.gz"
      sha256 "09575b877afcce8094d9bf4a34dbc3734982d0fb789c67cd4c8091be7c5a5674"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.9/zpi-0.5.9-linux-arm64-gnu.tar.gz"
      sha256 "74dfe9bd881e2a472a4356b9622af69426ece28cad5710ad999da7246c4e0dc5"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.9/zpi-0.5.9-linux-x64-gnu.tar.gz"
      sha256 "40b5aaf140281d2a0774113daf4184297ca2bae7104708569cc137bb4f7c4037"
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
