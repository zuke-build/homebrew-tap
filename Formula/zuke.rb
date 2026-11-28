class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.10.0/zuke-2.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd166ae8f1c8fc40a460115cc1db99a581d3ab45076db5fc218edf93d3febc50"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.10.0/zuke-2.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "950eba638d60e705927fc4d0901a962bd17733e562278a95a796772aaa709bef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.10.0/zuke-2.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e69e54df6a3f680951a519097cc8ca0cdfd0540e8105942122b3fe31cfbc1d85"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.10.0/zuke-2.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f23e3ca3da7fdb523d673c6ff0717909d2860003add72c2c32168ce28cebeea5"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
