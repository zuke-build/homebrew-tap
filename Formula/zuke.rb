class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.1/zuke-2.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "b4f82a3ccb69deb0ef74f0285415430ee5fcf5d9b0a032083a0f0069826d5048"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.1/zuke-2.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "d46899fc4e5a7fc111e72c72dde96b43fcf48c4e55ba55b863677ca7f14da745"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.1/zuke-2.17.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c827b39d6dcc95f0dcba55929f05d785d29eba09573b33555fa88bad6b54cee"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.1/zuke-2.17.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10b63572c82250dc5c9029b3f417034a308b8476794e244abdddf90db778696c"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
