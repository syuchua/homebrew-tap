class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-macos-arm64.tar.gz"
      sha256 "27d6b1896e34347799ce227b36d696bc7827f37c05a967dad1dcbb7a590e4c0c"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-macos-x64.tar.gz"
      sha256 "52ccc128ee6abe3586856c59e5c1d77436e4750e8a78637aa6986747904eb2cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-linux-arm64-gnu.tar.gz"
      sha256 "0ef6c7293531a08e31bd8bb4994b2934500510ec45081395851b4e4628daa2ae"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.7/zpi-0.5.7-linux-x64-gnu.tar.gz"
      sha256 "0a7cca50c39b51f4c758da6c36b8d95b7698570c6ccbc1ea6d13dc7695f00116"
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
