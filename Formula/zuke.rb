class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.3/zuke-2.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "0cd98c1b25f7738962b4f1e458926d0f4a58d27dc6cac4996bc3fcc4ff691efe"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.3/zuke-2.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "671b888d982dc7af8c1bfa48d898896575e8bb78d331c631c2651dd1cbc9c2c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.3/zuke-2.14.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8750f57fd14a4489ddacd0df3fadd7ae1e64259adafaaa67ad1b8bd4bcde8537"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.3/zuke-2.14.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a5673923e01373a69f3bd9c9867c989eadfcb6c01bf38c965739935d9585f50"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
