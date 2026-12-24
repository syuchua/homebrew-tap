class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.1/zpi-0.6.1-macos-arm64.tar.gz"
      sha256 "11656cdccbaa0528510db0d99757e1364bceebb1a7e2fd58b4b96ff181010bb2"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.1/zpi-0.6.1-macos-x64.tar.gz"
      sha256 "2e55d6aacbf474157a9e74b7e4cc08926501b04c671785887d6ef070f658e23a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.1/zpi-0.6.1-linux-arm64-gnu.tar.gz"
      sha256 "1ffe1875146dbc0bf5572df4b38aa8a9f4b55bfdcef0db4567282b441c78baf2"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.1/zpi-0.6.1-linux-x64-gnu.tar.gz"
      sha256 "13813724c931518332ba047c49389374c772b768e0ba3fbac61ec11b3757e7a7"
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
