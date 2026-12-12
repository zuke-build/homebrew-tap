class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.1/zuke-2.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "438ee301d59662bea3e9bb61c8d39bd05e5bd7b6d4fb65ffcbca9a85385dc5d0"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.1/zuke-2.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "2fe0fa2ea356ac42620d7ca4ccfc12a802df8fea48fab92dc06a0b44f86bcba6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.1/zuke-2.18.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cf23cdc02912cf60460d6b8b7e6a75fe76e452ed120be7f8c3593c72e2c613a"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.1/zuke-2.18.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2033911a445c70968077c1de38f421637cbc343e5fb404f587d7232443e01e19"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
