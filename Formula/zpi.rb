class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpiagent.com"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.6/zpi-0.6.6-macos-arm64.tar.gz"
      sha256 "3902d6e90924b4eb64a7afcbdcb13d8d62ca23dadb155cb62b83eb37af214f67"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.6/zpi-0.6.6-macos-x64.tar.gz"
      sha256 "7368f7bcdd6c9f68dfaa05c2d1c3ce29ae9b628c45dda9f5647d86678bfec0ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.6/zpi-0.6.6-linux-arm64-gnu.tar.gz"
      sha256 "a2268aa0664b35a4cadedab271f868062e57e95709368938f1ea9aa55ffd58ae"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.6/zpi-0.6.6-linux-x64-gnu.tar.gz"
      sha256 "b9605fbbef38a0f4482c252e9616bd40fa433d9bcb366162b9f07378d49f449b"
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
