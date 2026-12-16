class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.5/zpi-0.5.5-macos-arm64.tar.gz"
      sha256 "b63acfcb062376b492615068b8df143d2f388a646306b2d963fce931e9c9323a"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.5/zpi-0.5.5-macos-x64.tar.gz"
      sha256 "e453da37af33f8437007a22ba44db010a0089dd6b42ffd97e3f46443dbcdc641"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.5/zpi-0.5.5-linux-arm64-gnu.tar.gz"
      sha256 "8e9e67f2e072ab640c03ff0505b7d1f7d60e621a94c544b6e39c51de631c0c9a"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.5/zpi-0.5.5-linux-x64-gnu.tar.gz"
      sha256 "3940560054775b3fd17a88f78aa92d7743c65ff06375b295e79153da30fc8f15"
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
