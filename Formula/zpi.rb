class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.2/zpi-0.5.2-macos-arm64.tar.gz"
      sha256 "9a844c4c022f8311c24ce212eda79ad74b0ad510b790bdf5eac3701919c536f0"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.2/zpi-0.5.2-macos-x64.tar.gz"
      sha256 "f3d58efe449fca19426b62efa1a63d0129ae5fc71ece2663e934d0f74ea9be5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.2/zpi-0.5.2-linux-arm64-gnu.tar.gz"
      sha256 "06626e6113dcd3abfe66120e3f3e953fd7c09d8f2e2463664e078238460ffabd"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.2/zpi-0.5.2-linux-x64-gnu.tar.gz"
      sha256 "792469915b74f06b908d1cd7cfe060939772490898b1c505c33ffbe907a5e2de"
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
