class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.2/zuke-2.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "fe66ffe6dc71d601f3390d2231aa168c68a15cbc0d633b30e26382f3832c31fd"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.2/zuke-2.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "65de4147307360ab45d7b3abbb58b85c0df0b6a4615003e42163877f66615913"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.2/zuke-2.14.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "674628e5f3bedf466a0f5e0831a5a293c58f60e5096a02c7dfc3d49ea4fdf3e1"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.14.2/zuke-2.14.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "237375874eee6550778445f9a318f8f23a72ad362c56007dccd90f999f30b371"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
