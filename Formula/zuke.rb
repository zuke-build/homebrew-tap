class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.0/zuke-2.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "4e4a5ef049755e8c5ad2a6489a0721489f3b0af37e3a6c3652bd53bb96cc0e13"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.0/zuke-2.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "be646e7871314cf1d7d6159494e4ea0f801b412c8ce319cfdd6af842db9b6bcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.0/zuke-2.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e70b7bc7187b2921f1e5a9b17983a9860efe644ea530bd9f7d1e990d8bdf705d"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.0/zuke-2.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "846b46ab87b749d9626ba4ec75ee26263787981012697466c33338080ea03299"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
