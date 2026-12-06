class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.5/zpi-0.3.5-macos-arm64.tar.gz"
      sha256 "89ad4d88aac093b02fb5affe97c55b964330d8c17c77db453bd43a2375efd67f"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.5/zpi-0.3.5-macos-x64.tar.gz"
      sha256 "9f38dd41b64d8249052545191a35ac1ea102f589cc186d80a237d7286e0b1e8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.5/zpi-0.3.5-linux-arm64-gnu.tar.gz"
      sha256 "eea77badb62a256ccfbf195e6c6416059e4337701ace0d8c99709aa5e71dcb9f"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.3.5/zpi-0.3.5-linux-x64-gnu.tar.gz"
      sha256 "0e6e6fcc9a9b710acb9f353a1c37818f9395d6a376894fe72e74e1551552ec59"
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
