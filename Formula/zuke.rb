class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.0/zuke-2.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "a56cb37520c822332d7a8619e97a2c0f8b3fa5a6da83dc67f935cc3dfb0f8b1d"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.0/zuke-2.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "1cfcef0c21cc4b14d188c6003ee2a34c1f5d06d1b98d3659b8ebbbe227c9ba42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.0/zuke-2.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "725a6b1281be0ccd7e2e4fb8d2e6f269a5a9d15b04c6a99a67c45eba6a984d77"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.17.0/zuke-2.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "089fb797f9560c8b9785a7c371630e15dc6708a69a230245cf17b7b69b104d59"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
