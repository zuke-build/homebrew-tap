class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.1/zuke-2.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "7f8f66b80cbc18e42c108a4f49fb3250a05dff482c1b70e38237ac69c8eee44b"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.1/zuke-2.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "ffe5e717e7e1f56dfc5c8c5a911881a137d54830777fac95eba5e985f43196fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.1/zuke-2.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e88f6546e072571a76a823946bdfb1073f6e420cd62f452e6209c8e1c1379e5"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.1/zuke-2.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad0988f45b384994c30a5aeb40be02d64f6aea20ca65052d2c22fdbaad5e1ec3"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
