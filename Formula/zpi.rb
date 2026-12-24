class Zpi < Formula
  desc "Native Zig terminal coding agent"
  homepage "https://zpi.yuchu.me"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.2/zpi-0.6.2-macos-arm64.tar.gz"
      sha256 "b3a45ee2162d00ee7f961863b2157e89f1c70579c1477a3910b1d38a606136d2"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.2/zpi-0.6.2-macos-x64.tar.gz"
      sha256 "9fcd5f4af0c77a2e05eaaa3ddb8ff4d0b9cc9081775e599bff838a3de41967ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.2/zpi-0.6.2-linux-arm64-gnu.tar.gz"
      sha256 "51ba353c598ee763d3d0082952d8c0580b945d2742043628d8b68736e0eda523"
    end
    on_intel do
      url "https://github.com/syuchua/zpi/releases/download/v0.6.2/zpi-0.6.2-linux-x64-gnu.tar.gz"
      sha256 "dde590614d63b86c20fdf5fc1abef07ae466463f442337d12f01468a17ff3942"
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
