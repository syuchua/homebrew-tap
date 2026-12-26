class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpiagent.com"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.4/zpi-0.6.4-macos-arm64.tar.gz"
      sha256 "7964807d56ac597e337ff8a620af30e98cb20e156ece44745bb984f471054445"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.4/zpi-0.6.4-macos-x64.tar.gz"
      sha256 "03e27e31b1fa21fbd0ad4d7b99627a13761936f2bf4f8dd2ca055a608f355deb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.4/zpi-0.6.4-linux-arm64-gnu.tar.gz"
      sha256 "95ba903c28a8012c367ef13d7dd2b54e1bd9188bd96dacf3d25b7a187e778d64"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.4/zpi-0.6.4-linux-x64-gnu.tar.gz"
      sha256 "a9e0d2e5f1909c48a4561d90e7f59afae1cbe1a78aa0fd72880fe8e668d45576"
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
