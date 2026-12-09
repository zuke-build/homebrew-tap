class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.1/zuke-2.15.1-aarch64-apple-darwin.tar.gz"
      sha256 "2a3c4723b2a38c00cd20227d08558be5fda9999cd34dc2db973caf0cb1238550"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.1/zuke-2.15.1-x86_64-apple-darwin.tar.gz"
      sha256 "dfb071d80d23c76833ffba4031e8799eaaab70deb5ae8925774341b1e1745034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.1/zuke-2.15.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d6de6e3579fa864a39a5e806c4a62cc75f099960c3525c6090431dc22ee004d"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.1/zuke-2.15.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64b96221e0bb78c054df449b18515a88e022676751f9dce3b6308e156018877b"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
