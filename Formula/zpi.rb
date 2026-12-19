class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.8/zpi-0.5.8-macos-arm64.tar.gz"
      sha256 "007541ead4b09d36bb328c689d99dbf657453021716222ffd0433e95ce76956e"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.8/zpi-0.5.8-macos-x64.tar.gz"
      sha256 "49132f389359e914e83f8da972f80105cc6465b68f5d9dfcf471ff740a21bc60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.8/zpi-0.5.8-linux-arm64-gnu.tar.gz"
      sha256 "56d8b49d912b54715dbe37a1b795fe7beaa39bb46dadee67b2e880ce56d8e5b9"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.5.8/zpi-0.5.8-linux-x64-gnu.tar.gz"
      sha256 "a5a7f3405f8b1af5d04a0a8b8c3c491a2af2fa3021081a7b55839d9a08599479"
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
