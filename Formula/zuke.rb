class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.20.0/zuke-2.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "eb805e66ea99a46dbdb121859c2f70154b0f19a848d04051ccb916fa6812b8af"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.20.0/zuke-2.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "f5a35b89f8b499d4c03915d9b41bcee1d547e7020c39232b1920466cddf464ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.20.0/zuke-2.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1acb8e3a1e0eb490785fba7ed2312c8d800f81fc950a96908ab8f71ae30b1a78"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.20.0/zuke-2.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "457842982e5626070a600f900a575182028c55d57c63e2c84cd6f33f2887487a"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
