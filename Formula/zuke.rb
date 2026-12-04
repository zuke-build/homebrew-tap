class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.0/zuke-2.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "18be8e4ab54a0c6a525e0d976e99b98da8e93453f17edcc66464873fdbf411b2"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.0/zuke-2.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "02469243b779d9273b8e0f88a2af369d2faa70943b3342969842363d96b3e180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.0/zuke-2.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ad43b0668f0cabdab781bb1a49daf6e397a0818ae8c733ee27b2bb0cdf1fd54"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.0/zuke-2.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5f9bedf3da17f20262b124074faed228d4b3b8bf3ba170efeb73e9cfef9aa65"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
