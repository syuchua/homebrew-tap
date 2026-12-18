class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-macos-arm64.tar.gz"
      sha256 "8744064f85580bacf76b28f9969f60ac4810ad373e09a9b090998bccd0594bce"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-macos-x64.tar.gz"
      sha256 "5d4cf41b84dd11998e89715663e6b39c49e99a9f3baec51993f0c2c4bd4cbc44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-linux-arm64-gnu.tar.gz"
      sha256 "18f91b4c4afd4723285dbc9fbf9a960c77c5399f3b4ecdee300dc7126de348e5"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-linux-x64-gnu.tar.gz"
      sha256 "21995108bb9ff29d6af8cf5679eaf58ebf747c10f0e793588866a440da97d03b"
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
