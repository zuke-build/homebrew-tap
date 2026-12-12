class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.0/zuke-2.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c92f8e2664c7bef11b75d4d141e44f8e39d04423c2acdd8abac6615e16b1b14"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.0/zuke-2.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "89922500e867722bb4fa4b706427e3ab4b837ca63a9e2aeaaa5deef9ce2a0b98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.0/zuke-2.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9ad977008108b530559496cedda7acccc9f5754bf051853d3badc653906ac14"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.18.0/zuke-2.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "515f3dc2197b271f6481c36d77f72d3ad4e9d6cb6572e6667b420220f02fa7ff"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
