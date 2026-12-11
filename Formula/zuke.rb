class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.1/zuke-2.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "6ebe1c7559eacdca5ef2512461d94a43cd8d2032dee3695c2ab3941a6f5cb21d"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.1/zuke-2.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "49d6f57282fee100b79d98d98f48f431c8f2ad514dcce3e5727b7ec10a0d8a0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.1/zuke-2.16.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39a7313ff1e5daf463d4b2b092372e1623f78d890d233f3623f56c409c6f39ba"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.1/zuke-2.16.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a97de03414db1483d767d0c5e52a03d71eb24d8a46e406e90706dbe7db120b24"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
