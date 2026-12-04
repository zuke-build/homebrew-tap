class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.1/zuke-2.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "58d02569ec3e7a13c60206b4d5c0332b793f2e9b1279c64e61bd9419dd307fbb"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.1/zuke-2.13.1-x86_64-apple-darwin.tar.gz"
      sha256 "355b8b0fca1b1bcbfab34b8fd5662234d7ca07731647ec85beaf5b416cde27f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.1/zuke-2.13.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb060234ba9fe57986d694a450609917ad2b7a772854496ad4c8a3f6ca2d9b41"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.1/zuke-2.13.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc834abc5c3e78cb3da937cbc99a48ddde81447990da695f4ae0e0274f4a04b6"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
