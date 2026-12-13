class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.1/zpi-0.5.1-macos-arm64.tar.gz"
      sha256 "ad67883fa078b7cad2edce475c60928a54b18728e6c53f7f511e3c5a97155932"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.1/zpi-0.5.1-macos-x64.tar.gz"
      sha256 "ce11fac81292acb4cd8eb6cc19231bf420f9a54b6b092e9125cf4c288d514612"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.1/zpi-0.5.1-linux-arm64-gnu.tar.gz"
      sha256 "73c5d38590af681a315c118209c4200681dbe79273691e4a1c9feef3f90a5ad1"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.1/zpi-0.5.1-linux-x64-gnu.tar.gz"
      sha256 "4f65df5cda26808898d1c1ec9e6278557eb1c3753e4257933ca1433dc8409019"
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
