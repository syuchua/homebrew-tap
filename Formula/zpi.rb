class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.6/zpi-0.3.6-macos-arm64.tar.gz"
      sha256 "4b8de7a77348fbb0f2b4298669193796b6026ff18abe2b6ecb3403ee55aaee2c"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.6/zpi-0.3.6-macos-x64.tar.gz"
      sha256 "500fd3e69913090dbac9e6d33daae6d6d97c8c1efe4d631764d889aa03ba8223"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.6/zpi-0.3.6-linux-arm64-gnu.tar.gz"
      sha256 "882b4278857abaf3e84abd11ff03994be3a2047b5b55c1270a5dcd59153b95f8"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.6/zpi-0.3.6-linux-x64-gnu.tar.gz"
      sha256 "11a054965651f93d9490b8fc34f66fabf244bfc779bc497e1d8cbff7e88e3a31"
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
