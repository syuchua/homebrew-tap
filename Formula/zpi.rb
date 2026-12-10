class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.3/zpi-0.4.3-macos-arm64.tar.gz"
      sha256 "e23406ce21f5243c258dd3f626e825b92759a8c50182f4e9ba3349937686a7e9"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.3/zpi-0.4.3-macos-x64.tar.gz"
      sha256 "d2c78cf5eb569b15751bce88ff1b6a2d074597252b0c0c4f123a9ac4c4e3e607"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.3/zpi-0.4.3-linux-arm64-gnu.tar.gz"
      sha256 "42cbdd61e990acdaf221b1b60feeb258b431700c20de03ad224d6b8146754311"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.4.3/zpi-0.4.3-linux-x64-gnu.tar.gz"
      sha256 "e971aee1bb88fe18b324ba30e2cd420242bbe33b0d415b8ac9876f327798f258"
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
