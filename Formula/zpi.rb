class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.0/zpi-0.5.0-macos-arm64.tar.gz"
      sha256 "e5661d7fa545bb67056277c3f80d8204791f17dd5881ae676e34dd52f0eb839c"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.0/zpi-0.5.0-macos-x64.tar.gz"
      sha256 "d2861968ed350ae25a7d4ab07ae24ded0d3ae4407a449ef8bd4264b83017d94a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.0/zpi-0.5.0-linux-arm64-gnu.tar.gz"
      sha256 "47e9824a87d5bfeb1c11c66d7d7dc1c7fa9ec55e95985a066bc5ae73bfcdd886"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.0/zpi-0.5.0-linux-x64-gnu.tar.gz"
      sha256 "2311169904e5b88b6e3adb38986802ddda512d762ee52ea39f132fe7f1c2c3bb"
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
