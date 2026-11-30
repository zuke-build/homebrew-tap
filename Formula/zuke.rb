class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.12.0/zuke-2.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "3f3c00c9dea669d9422135e1f7928c1c55c3b4b2298da9ad608101c0a9ef8020"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.12.0/zuke-2.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "86b5ae492429e20d17ad81ed55b2c7a2cc021d0d24bf6921d5d4afb12c0ed845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.12.0/zuke-2.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fdbaf4ef65671bfd752181fbd9777632142a1870075f735f85481f3b517ad78"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.12.0/zuke-2.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "543dcfb034a2e8a68688a1063dbad956e392088451b7b1720698f98a2174bb14"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
