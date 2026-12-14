class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.19.0/zuke-2.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "a92e61ff637beec42b746f0f1127893e536e482d12fef931645e5a9df4d57b6f"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.19.0/zuke-2.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "a8778e096853bb7aa1b334f4cc2ce684ddbb1e598632cdefa34057faeb471168"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.19.0/zuke-2.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d2e6d000589365a7177b659e24fc5575be68654f6f9c772d9809b3b1712d58f"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.19.0/zuke-2.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d43ed71dbe8780d06c67ab55b20cea6b3f6220b9cb01e09d7ee39dcbcb8b7a00"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
