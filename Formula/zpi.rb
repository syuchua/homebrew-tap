class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.0/zpi-0.6.0-macos-arm64.tar.gz"
      sha256 "81bdb342561615188c40edddd64c548b24f1751201d26c2326d32e9da46140a5"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.0/zpi-0.6.0-macos-x64.tar.gz"
      sha256 "59fec2085b437d4e8bd7040f77138261587bdc202c2b2a8cf15de63668642a07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.0/zpi-0.6.0-linux-arm64-gnu.tar.gz"
      sha256 "697871f9beb72d0b1d724ed1ec08e24bed4a2cc8dc1fe9c3e3e13fe25e80fa5f"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.0/zpi-0.6.0-linux-x64-gnu.tar.gz"
      sha256 "df98b591b292092f8e1465011a017a81e30b1fcc59bb26dd019859b2ff41fd8f"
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
