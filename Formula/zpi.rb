class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpiagent.com"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.5/zpi-0.6.5-macos-arm64.tar.gz"
      sha256 "fa6b83dfa50233efe58b99b4a2a5912463d8513763d2133e70132a46f88e3821"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.5/zpi-0.6.5-macos-x64.tar.gz"
      sha256 "0390570b74f3323a6bbf8d3458190ea459d9b482836e064b6a1db68513faf267"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.5/zpi-0.6.5-linux-arm64-gnu.tar.gz"
      sha256 "e987d437a0cd521e8c91e7aa6a375afa468689fdf1848cedaf339312a7fa486e"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.5/zpi-0.6.5-linux-x64-gnu.tar.gz"
      sha256 "36e9294d27847888c5db6fb78c111ca601274e653d932eff2db3124641343c23"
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
