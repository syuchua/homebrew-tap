class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.7/zpi-0.3.7-macos-arm64.tar.gz"
      sha256 "a79595b2664d6e95a7070928e4fa69c90beb31b0671ed0d6066f68c92ad79dd5"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.7/zpi-0.3.7-macos-x64.tar.gz"
      sha256 "d13a1ea27ba492168850ea025e74d39cd76e6611db07df085c1fd42e00c4366b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.7/zpi-0.3.7-linux-arm64-gnu.tar.gz"
      sha256 "296d8d3b125b1fe1ec1d76455da73658abe25351b535167f60641d0da47d6baf"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.7/zpi-0.3.7-linux-x64-gnu.tar.gz"
      sha256 "36f610c61e1de63ac4f7626635e32b3a360268a551ff3f224fa349ea54fa9f6f"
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
