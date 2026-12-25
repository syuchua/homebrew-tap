class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpiagent.com"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.3/zpi-0.6.3-macos-arm64.tar.gz"
      sha256 "0745bd42511bbb24efb8723e0661c128f54e2d773d5f98d7e8ac7bb1eff4f0c2"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.3/zpi-0.6.3-macos-x64.tar.gz"
      sha256 "c2656f7e8042a2a792f01e1f6c3ecbd085c3db41cfe4dfd1fe8906f0c460db29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.3/zpi-0.6.3-linux-arm64-gnu.tar.gz"
      sha256 "a877878d77e4dfb84d3766ad28211f89e0fac93deb829364556da1d42c40ab2e"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.3/zpi-0.6.3-linux-x64-gnu.tar.gz"
      sha256 "defa725f598d588455954a97c6a9085de2ae96d0acce459353fcdb575b1f3d4d"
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
